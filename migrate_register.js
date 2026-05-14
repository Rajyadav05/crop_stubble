const fs = require('fs');
let content = fs.readFileSync('lib/screens/auth/register_screen.dart', 'utf8');

// Imports
content = content.replace(/import '\.\.\/\.\.\/providers\/farmer_profile_provider\.dart';/, "import '../../providers/farmer_profile_provider.dart';\nimport '../../core/localization/localization_helper.dart';");

content = content.replace(/'Please fill in all fields\.'/g, "context.l10n.fillAllFieldsError");
content = content.replace(/'Passwords do not match\.'/g, "context.l10n.passwordsDoNotMatchError");
content = content.replace(/'Password must be at least 6 characters\.'/g, "context.l10n.passwordTooShortError");
content = content.replace(/'Registration failed: \$e'/g, "context.l10n.registrationFailed(e.toString())");

content = content.replace(/const Text\('Create Account'/g, "Text(context.l10n.createAccount");
content = content.replace(/'Full Name'/g, "context.l10n.fullName");
content = content.replace(/'Username'/g, "context.l10n.username");
content = content.replace(/'Email Address'/g, "context.l10n.emailAddress");
content = content.replace(/'Password'/g, "context.l10n.password");
content = content.replace(/'Confirm Password'/g, "context.l10n.confirmPassword");
content = content.replace(/const Text\('Already have an account\? Login'/g, "Text(context.l10n.alreadyHaveAccountLogin");

fs.writeFileSync('lib/screens/auth/register_screen.dart', content, 'utf8');
