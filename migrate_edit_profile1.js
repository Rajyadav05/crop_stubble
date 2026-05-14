const fs = require('fs');

let content = fs.readFileSync('lib/screens/profile/edit_profile_screen.dart', 'utf8');

// Imports
content = content.replace(/import '\.\.\/\.\.\/widgets\/profile_avatar\.dart';/, "import '../../widgets/profile_avatar.dart';\nimport '../../core/localization/localization_helper.dart';");

// Widget build
content = content.replace(/Widget build\(BuildContext context\) \{/, "Widget build(BuildContext context) {\n    final l10n = context.l10n;");

// Update snackbars
content = content.replace(/const SnackBar\(\s*content: Text\('Profile updated!'\)/g, "SnackBar(content: Text(context.l10n.profileUpdated)");
content = content.replace(/'Failed to update profile\.'/g, "context.l10n.failedToUpdateProfile");
content = content.replace(/'Error: \$e'/g, "context.l10n.error(e.toString())");

// Replace static string literals in build()
// We'll perform generic string replacements using regular expressions 
// as well as targeted ones.
content = content.replace(/const Text\('Edit Profile'\)/g, "Text(context.l10n.editProfileButton)");

// Read rest of file
fs.writeFileSync('lib/screens/profile/edit_profile_screen.dart', content, 'utf8');
