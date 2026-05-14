const fs = require('fs');
let content = fs.readFileSync('lib/screens/profile/edit_profile_screen.dart', 'utf8');

content = content.replace(/'New photo selected'/g, "l10n.newPhotoSelected");
content = content.replace(/'Personal Info'/g, "l10n.personalInfo");
content = content.replace(/'Full Name'/g, "l10n.fullName");
content = content.replace(/'Phone Number'/g, "l10n.phoneNumber");
content = content.replace(/'Location'/g, "l10n.location");
content = content.replace(/'State'/g, "l10n.state");
content = content.replace(/'Select State'/g, "l10n.selectState");
content = content.replace(/'District'/g, "l10n.district");
content = content.replace(/'Village \/ Address'/g, "l10n.villageOrAddress");
content = content.replace(/'Farm Details'/g, "l10n.farmDetails");
content = content.replace(/'Total Land Area \(acres\)'/g, "l10n.totalLandAreaAcres");
content = content.replace(/'Preferred Crops'/g, "l10n.preferredCrops");
content = content.replace(/'Save Changes'/g, "l10n.saveChanges");
content = content.replace(/Text\(context\.l10n\.editProfileButton\)/, "Text(l10n.editProfileButton)");

fs.writeFileSync('lib/screens/profile/edit_profile_screen.dart', content, 'utf8');
