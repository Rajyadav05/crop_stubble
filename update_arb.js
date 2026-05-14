const fs = require('fs');

const arbFiles = [
    'lib/l10n/app_en.arb',
    'lib/l10n/app_hi.arb',
    'lib/l10n/app_mr.arb'
];

const newTranslations = {
    myProfileTitle: {
        en: "My Profile",
        hi: "मेरी प्रोफाइल",
        mr: "माझे प्रोफाइल"
    },
    error: {
        en: "Error: {error}",
        hi: "त्रुटि: {error}",
        mr: "त्रुटी: {error}"
    },
    noProfileFound: {
        en: "No profile found.",
        hi: "कोई प्रोफाइल नहीं मिली।",
        mr: "कोणतीही प्रोफाइल आढळली नाही."
    },
    personalInfo: {
        en: "Personal Info",
        hi: "व्यक्तिगत जानकारी",
        mr: "वैयक्तिक माहिती"
    },
    phone: {
        en: "Phone",
        hi: "फ़ोन",
        mr: "फोन"
    },
    location: {
        en: "Location",
        hi: "स्थान",
        mr: "स्थान"
    },
    state: {
        en: "State",
        hi: "राज्य",
        mr: "राज्य"
    },
    selectState: {
        en: "Select State",
        hi: "राज्य चुनें",
        mr: "राज्य निवडा"
    },
    district: {
        en: "District",
        hi: "ज़िला",
        mr: "जिल्हा"
    },
    village: {
        en: "Village",
        hi: "गाँव",
        mr: "गाव"
    },
    villageOrAddress: {
        en: "Village / Address",
        hi: "गाँव / पता",
        mr: "गाव / पत्ता"
    },
    farmDetails: {
        en: "Farm Details",
        hi: "खेत का विवरण",
        mr: "शेतीचे तपशील"
    },
    preferredCrops: {
        en: "Preferred Crops",
        hi: "पसंदीदा फसलें",
        mr: "पसंतीची पिके"
    },
    totalLand: {
        en: "Total Land",
        hi: "कुल भूमि",
        mr: "एकूण जमीन"
    },
    totalLandAreaAcres: {
        en: "Total Land Area (acres)",
        hi: "कुल भूमि क्षेत्र (एकड़)",
        mr: "एकूण जमिनीचे क्षेत्र (एकर)"
    },
    acresConfigured: {
        en: "{value} acres",
        hi: "{value} एकड़",
        mr: "{value} एकर"
    },
    notSet: {
        en: "Not set",
        hi: "सेट नहीं है",
        mr: "सेट केलेले नाही"
    },
    editProfileButton: {
        en: "Edit Profile",
        hi: "प्रोफाइल संपादित करें",
        mr: "प्रोफाइल संपादित करा"
    },
    languageSettings: {
        en: "Language Settings",
        hi: "भाषा सेटिंग्स",
        mr: "भाषा सेटिंग्ज"
    },
    logout: {
        en: "Logout",
        hi: "लॉग आउट",
        mr: "लॉगआउट"
    },
    profileUpdated: {
        en: "Profile updated!",
        hi: "प्रोफाइल अपडेट हो गई!",
        mr: "प्रोफाइल अपडेट झाली!"
    },
    failedToUpdateProfile: {
        en: "Failed to update profile.",
        hi: "प्रोफाइल अपडेट करने में विफल।",
        mr: "प्रोफाइल अपडेट करण्यात अयशस्वी."
    },
    newPhotoSelected: {
        en: "New photo selected",
        hi: "नई फोटो चुनी गई",
        mr: "नवीन फोटो निवडला"
    },
    fullName: {
        en: "Full Name",
        hi: "पूरा नाम",
        mr: "पूर्ण नाव"
    },
    phoneNumber: {
        en: "Phone Number",
        hi: "फ़ोन नंबर",
        mr: "फोन नंबर"
    },
    saveChanges: {
        en: "Save Changes",
        hi: "परिवर्तन सहेजें",
        mr: "बदल जतन करा"
    },
    enterCredentialsError: {
        en: "Please enter username/email and password.",
        hi: "कृपया उपयोगकर्ता नाम/ईमेल और पासवर्ड दर्ज करें।",
        mr: "कृपया वापरकर्तानाव/ईमेल आणि संकेतशब्द प्रविष्ट करा."
    },
    loginFailed: {
        en: "Login failed: {error}",
        hi: "लॉगिन विफल: {error}",
        mr: "लॉगिन अयशस्वी: {error}"
    },
    welcomeBack: {
        en: "Welcome Back",
        hi: "वापसी पर स्वागत है",
        mr: "परत आल्याबद्दल स्वागत आहे"
    },
    usernameOrEmail: {
        en: "Username or Email",
        hi: "उपयोगकर्ता नाम या ईमेल",
        mr: "वापरकर्तानाव किंवा ईमेल"
    },
    password: {
        en: "Password",
        hi: "पासवर्ड",
        mr: "पासवर्ड"
    },
    loginButton: {
        en: "Login",
        hi: "लॉगिन",
        mr: "लॉगिन"
    },
    newUserRegister: {
        en: "New user? Register here",
        hi: "नए उपयोगकर्ता? यहाँ पंजीकरण करें",
        mr: "नवीन वापरकर्ता? येथे नोंदणी करा"
    },
    fillAllFieldsError: {
        en: "Please fill in all fields.",
        hi: "कृपया सभी फ़ील्ड भरें।",
        mr: "कृपया सर्व फील्ड भरा."
    },
    passwordsDoNotMatchError: {
        en: "Passwords do not match.",
        hi: "पासवर्ड मेल नहीं खाते।",
        mr: "पासवर्ड जुळत नाहीत."
    },
    passwordTooShortError: {
        en: "Password must be at least 6 characters.",
        hi: "पासवर्ड कम से कम 6 अक्षरों का होना चाहिए।",
        mr: "पासवर्ड किमान 6 वर्णांचा असावा."
    },
    registrationFailed: {
        en: "Registration failed: {error}",
        hi: "पंजीकरण विफल: {error}",
        mr: "नोंदणी अयशस्वी: {error}"
    },
    createAccount: {
        en: "Create Account",
        hi: "खाता बनाएँ",
        mr: "खाते तयार करा"
    },
    username: {
        en: "Username",
        hi: "उपयोगकर्ता नाम",
        mr: "वापरकर्तानाव"
    },
    emailAddress: {
        en: "Email Address",
        hi: "ईमेल पता",
        mr: "ईमेल पत्ता"
    },
    confirmPassword: {
        en: "Confirm Password",
        hi: "पासवर्ड की पुष्टि करें",
        mr: "पासवर्डची पुष्टी करा"
    },
    alreadyHaveAccountLogin: {
        en: "Already have an account? Login",
        hi: "क्या आपके पास पहले से खाता है? लॉगिन करें",
        mr: "तुमच्याकडे आधीच खाते आहे का? लॉगिन करा"
    }
};

const jsonc = require('fs');

for (const arbFile of arbFiles) {
    const lang = arbFile.split('_')[1].split('.')[0];
    let arbData;
    
    // We will parse using regex to be safe or JSON.parse
    let rawText = fs.readFileSync(arbFile, 'utf8').trim();
    rawText = rawText.replace(/^\uFEFF/, '');
    
    try {
        arbData = JSON.parse(rawText);
    } catch(e) {
        console.error("Failed parsing", arbFile);
        continue;
    }
    
    for (const [key, translations] of Object.entries(newTranslations)) {
        arbData[key] = translations[lang];
        if (lang === 'en' && ['error', 'loginFailed', 'registrationFailed', 'acresConfigured'].includes(key)) {
            const param = key === 'acresConfigured' ? 'value' : 'error';
            arbData[`@${key}`] = {
                placeholders: {
                    [param]: { type: "String" }
                }
            };
        }
    }

    fs.writeFileSync(arbFile, JSON.stringify(arbData, null, 2), 'utf8');
}
