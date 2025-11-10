const { GoogleAuth } = require("google-auth-library");
const fetch = (...args) => import("node-fetch").then(({default: fetch}) => fetch(...args));

// Get OAuth2 access token to call FCM HTTP v1
async function getAccessToken() {
  const auth = new GoogleAuth({
    scopes: ["https://www.googleapis.com/auth/firebase.messaging"],
  });
  const client = await auth.getClient();
  const tokenObj = await client.getAccessToken();
  return tokenObj && tokenObj.token ? tokenObj.token : tokenObj;
}

// Send notification to multiple tokens
async function sendNotification(tokens, title, body, extraData = {}) {
  if (!Array.isArray(tokens) || tokens.length === 0) return [];

  const accessToken = await getAccessToken();

  // IMPORTANT: get project ID dynamically from default credentials
  const projectId = await (await new GoogleAuth().getProjectId());
  const url = `https://fcm.googleapis.com/v1/projects/${projectId}/messages:send`;

  const results = [];

  for (const token of tokens) {
    const message = {
      message: {
        token,
        notification: { title, body },
        data: extraData, // 👈 e.g. screen, id, category
      },
    };

    const res = await fetch(url, {
      method: "POST",
      headers: {
        Authorization: `Bearer ${accessToken}`,
        "Content-Type": "application/json",
      },
      body: JSON.stringify(message),
    });

    let data;
    try {
      data = await res.json();
    } catch (e) {
      data = { parseError: true, text: await res.text() };
    }

    results.push({ token, status: res.status, data });
  }

  console.log("FCM batch results:", JSON.stringify(results, null, 2));
  return results;
}

module.exports = { sendNotification };
