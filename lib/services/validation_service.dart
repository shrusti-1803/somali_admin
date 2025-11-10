class ValidationService {
  // ✅ Title / Heading
  static String? validateHeading(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Heading is required";
    }
    if (value.trim().length < 5) {
      return "Heading must be at least 5 characters";
    }
    return null;
  }

  // ✅ Description
  static String? validateDescription(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Description is required";
    }
    if (value.trim().length < 10) {
      return "Description is too short";
    }
    return null;
  }

  // ✅ Content
  static String? validateContent(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Content is required";
    }
    if (value.trim().length < 20) {
      return "Content must be at least 20 characters";
    }
    return null;
  }

  // ✅ Category
  static String? validateCategory(dynamic value) {
    if (value == null) {
      return "Please select a category";
    }
    return null;
  }
}
