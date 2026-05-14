const fs = require('fs');

const arbFiles = [
    'lib/l10n/app_en.arb',
    'lib/l10n/app_hi.arb',
    'lib/l10n/app_mr.arb'
];

const newTranslations = {
    editListing: { en: 'Edit Listing', hi: 'खेत संपादन करें', mr: 'सूची संपादित करा' },
    pauseListing: { en: 'Pause Listing', hi: 'सूची रोकें', mr: 'सूची थांबवा' },
    resumeListing: { en: 'Resume Listing', hi: 'सूची फिर से शुरू करें', mr: 'सूची पुन्हा सुरू करा' },
    failedToSubmit: { en: 'Failed to submit', hi: 'जमा करने में विफल', mr: 'सबमिट करण्यात अयशस्वी' },
    confirmAndPublishListing: { en: 'Confirm & Publish Listing', hi: 'पुष्टि करें और सूची प्रकाशित करें', mr: 'पुष्टी करा आणि सूची प्रकाशित करा' },
    listingSummary: { en: 'Listing Summary', hi: 'सूची सारांश', mr: 'सूची सारांश' },
    totalResidue: { en: 'Total Residue', hi: 'कुल अवशेष', mr: 'एकूण अवशेष' }
};

for (const arbFile of arbFiles) {
    const lang = arbFile.split('_')[1].split('.')[0];
    let arbText = fs.readFileSync(arbFile, 'utf8').trim();
    arbText = arbText.replace(/^\uFEFF/, '');
    
    let arbData = JSON.parse(arbText);

    for (const [key, translations] of Object.entries(newTranslations)) {
        if(!arbData[key]) {
            arbData[key] = translations[lang];
        }
    }

    fs.writeFileSync(arbFile, JSON.stringify(arbData, null, 2), 'utf8');
}
