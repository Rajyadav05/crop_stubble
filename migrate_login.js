const fs = require('fs');

let content = fs.readFileSync('lib/screens/auth/login_screen.dart', 'utf8');

// Imports
content = content.replace(/import '\.\.\/\.\.\/router\/app_router\.dart';/, "import '../../router/app_router.dart';\nimport '../../core/localization/localization_helper.dart';");

// Errors
content = content.replace(/'Please enter username\/email and password\.'/g, "context.l10n.enterCredentialsError");
content = content.replace(/'Login failed: \$\{e\.toString\(\)\.replaceAll\('Exception: ', ''\)\}'/g, "context.l10n.loginFailed(e.toString().replaceAll('Exception: ', ''))");

// Strings
content = content.replace(/const Text\('Welcome Back'/g, "Text(context.l10n.welcomeBack");
content = content.replace(/'Username or Email'/g, "context.l10n.usernameOrEmail");
content = content.replace(/'Password'/g, "context.l10n.password");
content = content.replace(/const Text\('Login'\)/g, "Text(context.l10n.loginButton)");
content = content.replace(/const Text\('New user\? Register here'/g, "Text(context.l10n.newUserRegister");

fs.writeFileSync('lib/screens/auth/login_screen.dart', content, 'utf8');
