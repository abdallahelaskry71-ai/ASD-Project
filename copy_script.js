const fs = require('fs');
const path = require('path');

const srcFiles = {
  logo: 'C:\\Users\\HP\\.gemini\\antigravity\\brain\\1058c38c-191e-4850-a5bf-723267e10aaa\\asd_logo_1775822278604.png',
  bot: 'C:\\Users\\HP\\.gemini\\antigravity\\brain\\1058c38c-191e-4850-a5bf-723267e10aaa\\chatbot_icon_3d_1775822293713.png',
  screening: 'C:\\Users\\HP\\.gemini\\antigravity\\brain\\1058c38c-191e-4850-a5bf-723267e10aaa\\autism_early_detection_1775822334181.png'
};

const destDir = 'c:\\Users\\HP\\Desktop\\مشروع تخرج التوحد\\frontend\\public';

try {
  fs.copyFileSync(srcFiles.logo, path.join(destDir, 'logo-asd.png'));
  console.log('Copied logo');
  fs.copyFileSync(srcFiles.bot, path.join(destDir, 'chatbot-icon.png'));
  console.log('Copied bot icon');
  fs.copyFileSync(srcFiles.screening, path.join(destDir, 'autism-screening.png'));
  console.log('Copied screening image');
} catch (e) {
  console.error(e);
}
