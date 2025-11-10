// function/index.js
const functions = require("firebase-functions");
const admin = require("firebase-admin");
const { sendNotification } = require("./fcm-service");

admin.initializeApp();

exports.sendNewsNotification = functions.https.onCall(async (data, context) => {
  try {
    const payload = data || {};
    const title = payload.title;
    const body = payload.body;
    const extraData = payload.data || {}; // 👈 screen/id/category
    
    let tokens = payload.tokens;

    if (!title || !body) {
      return { success: false, message: "Title or body missing", sent: 0 };
    }

    // If no tokens passed, fetch from Firestore
    if (!Array.isArray(tokens) || tokens.length === 0) {
      const snap = await admin.firestore().collection("users").get();
      tokens = [];
      snap.forEach(doc => {
        const t = doc.data().fcmToken;
        if (t) tokens.push(t);
      });
    }

    if (!tokens.length) {
      return { success: false, message: "No tokens found", sent: 0 };
    }

    console.log("Sending notification to tokens:", tokens);

    const responses = await sendNotification(tokens, title, body, extraData);

    const sentCount = responses.filter(r => r.status === 200).length;
    const failed = responses.length - sentCount;

    return { success: sentCount > 0, sent: sentCount, failed, responses };
  } catch (err) {
    console.error("Error in sendNewsNotification:", err);
    throw new functions.https.HttpsError("internal", err.message || "Unknown error");
  }
});

exports.notifyCommentStatusChange = functions.firestore
  .document("MPs/{mpId}/Comments/{commentId}")
  .onUpdate(async (change, context) => {
    const before = change.before.data();
    const after = change.after.data();

    // Only trigger when status changes
    if (before.status === after.status) return null;

    const userId = after.user_id;
    if (!userId) return null;

    // Get user FCM token
    const userDoc = await admin.firestore().collection("users").doc(userId).get();
    const fcmToken = userDoc.data()?.fcmToken;

    if (!fcmToken) {
      console.log("❌ No FCM token for user", userId);
      return null;
    }

    // Notification content
    let title = "Comment Update";
    let body = "";

    if (after.status === "approved") {
      body = "✅ Your comment has been approved and is now visible.";
    } else if (after.status === "rejected") {
      body = "❌ Your comment was rejected due to toxic/abusive content.";
    } else {
      return null; // ignore other statuses
    }

    const message = {
      token: fcmToken,
      notification: { title, body },
      data: { type: "comment_status", commentId: context.params.commentId }
    };

    try {
      await admin.messaging().send(message);
      console.log(`📩 Notification sent to ${userId}`);
    } catch (err) {
      console.error("Error sending notification:", err);
    }
  });

exports.generateAIQuiz = functions.https.onCall(async (data, context) => {
  const apiKey = functions.config().gemini.key;
  const prompt = data.prompt;
  const res = await fetch(
    `https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=${apiKey}`,
    {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ contents: [{ parts: [{ text: prompt }] }] }),
    }
  );
  const json = await res.json();
  return json.candidates?.[0]?.content?.parts?.[0]?.text || "";
});
