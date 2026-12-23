# VS Code Extensions One-Click Installer (সব ১৮টি এক্সটেনশন)

আলাদা কম্পিউটারে বা পরীক্ষার হলে VS Code-এর সব এক্সটেনশন **খুঁজে খুঁজে ইনস্টল না করে একবারেই ইনস্টল** করার সহজ প্যাক।

---

## ডাউনলোড ও ইনস্টল করার সবচেয়ে সহজ নিয়ম (মাত্র ৪টি ধাপ)

### ধাপ ১: ZIP ডাউনলোড করুন
এই পেজের উপরে সবুজ রঙের **`<> Code`** বাটনে ক্লিক করুন → তারপর **`Download ZIP`**-এ ক্লিক করুন।

### ধাপ ২: Extract (আনজিপ) করুন
ডাউনলোড হওয়া `.zip` ফাইলটির উপর **Right-Click** করুন → **`Extract All...`** → **`Extract`** বাটনে ক্লিক করুন।

### ধাপ ৩: এক ক্লিকে ইনস্টল করুন
Extract করা ফোল্ডারের ভিতরে ঢুকুন → **`install-vscode-extensions.bat`** ফাইলটির উপর **Double-Click** করুন।
- একটি কালো উইন্ডো খুলবে এবং একে একে **১৮টি এক্সটেনশন** অটোমেটিক ইনস্টল হবে।
- ইন্টারনেট চালু থাকতে হবে। শেষ হতে ২–৩ মিনিট সময় লাগতে পারে।
- সাথে সাথে **`vscode-icons`** আইকন থিম এবং **`Compact Folders: Off`** সেটিংসও অটো সেট হয়ে যাবে।

### ধাপ ৪: VS Code রিস্টার্ট দিন
`Finished!` লেখা দেখালে যেকোনো কী (Enter) চেপে উইন্ডোটি বন্ধ করুন। এরপর VS Code বন্ধ করে আবার খুলুন—**সবকিছু রেডি!**

---

## বিকল্প উপায়: ZIP ডাউনলোড না করেই এক লাইনের কমান্ড

নতুন কম্পিউটারে VS Code খুলে Terminal (`Ctrl + ~`) ওপেন করুন, তারপর নিচের পুরো কমান্ডটি **Copy → Paste → Enter** দিন:

```powershell
"anthropic.claude-code","bradlc.vscode-tailwindcss","christian-kohler.npm-intellisense","christian-kohler.path-intellisense","dbaeumer.vscode-eslint","esbenp.prettier-vscode","formulahendry.auto-close-tag","formulahendry.auto-rename-tag","jeffersonlicet.snipped","nucllear.vscode-extension-auto-import","planbcoding.vscode-react-refactor","postman.postman-for-vscode","rangav.vscode-thunder-client","ritwickdey.liveserver","saoudrizwan.claude-dev","stylelint.vscode-stylelint","vscode-icons-team.vscode-icons","xabikos.reactsnippets" | ForEach-Object { code --install-extension $_ --force }
```

---

## এই প্যাকে যে ১৮টি এক্সটেনশন আছে

1. **vscode-icons** (`vscode-icons-team.vscode-icons`)
2. **Live Server** (`ritwickdey.liveserver`)
3. **Prettier - Code formatter** (`esbenp.prettier-vscode`)
4. **ESLint** (`dbaeumer.vscode-eslint`)
5. **Stylelint** (`stylelint.vscode-stylelint`)
6. **Tailwind CSS IntelliSense** (`bradlc.vscode-tailwindcss`)
7. **Auto Close Tag** (`formulahendry.auto-close-tag`)
8. **Auto Rename Tag** (`formulahendry.auto-rename-tag`)
9. **Auto Import - ES6, TS, JSX, TSX** (`nucllear.vscode-extension-auto-import`)
10. **Path Intellisense** (`christian-kohler.path-intellisense`)
11. **npm Intellisense** (`christian-kohler.npm-intellisense`)
12. **Reactjs code snippets** (`xabikos.reactsnippets`)
13. **VSCode React Refactor** (`planbcoding.vscode-react-refactor`)
14. **Snipped** (`jeffersonlicet.snipped`) — *স্ক্রিনশট নেওয়ার জন্য: কোডে Right-Click → `Snipped > Take code screenshot`*
15. **Postman** (`postman.postman-for-vscode`)
16. **Thunder Client** (`rangav.vscode-thunder-client`)
17. **Claude Code for VS Code** (`anthropic.claude-code`)
18. **Cline** (`saoudrizwan.claude-dev`)

---

## পরীক্ষার জন্য জরুরি টিপস
- ক্লাস টেস্টে যদি **AI এক্সটেনশন** ব্যবহার করা নিষেধ থাকে, তাহলে `install-vscode-extensions.bat` ফাইলে **Right-Click → Edit** (Notepad) করে `anthropic.claude-code` ও `saoudrizwan.claude-dev` লাইন দুটি মুছে Save করে নিন।
- কোনো এক্সটেনশন ইনস্টল হওয়ার পর আইকন বা থিম না বদলালে VS Code-এ **`Ctrl + Shift + P`** চেপে **`Developer: Reload Window`** দিন।
