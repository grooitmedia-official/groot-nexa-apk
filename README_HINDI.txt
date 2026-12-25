GROOT NEXA — ANDROID APK PROJECT
================================

आपकी मौजूदा HTML ऐप और लोगो को www/ में रखा गया है।
मौजूदा स्क्रीन/UI और JavaScript logic को जानबूझकर redesign नहीं किया गया।

जरूरी:
- यह Android wrapper project है; APK इस ZIP में पहले से बना हुआ नहीं है।
- APK बनाने के लिए Windows PC पर Node.js (LTS), Android Studio और Android SDK/JDK चाहिए।
- ऐप में Firebase/अन्य ऑनलाइन endpoints और Google Fonts इस्तेमाल होते हैं; इन सुविधाओं के लिए इंटरनेट जरूरी रहेगा।
- ब्राउज़र की कुछ सुविधाएँ (Speech Recognition, Notifications, Contacts picker आदि) Android WebView/device के हिसाब से अलग व्यवहार कर सकती हैं।
- आपके HTML में client-side login check मौजूद है। Client-side HTML/JS में रखा कोई भी secret सुरक्षित नहीं माना जा सकता। असली सुरक्षा server/Firebase rules पर enforce करें और credentials बदलें।

BUILD STEPS (Windows):
1. ZIP extract करें.
2. GrootNexa_Android folder में जाएँ.
3. उस folder में address bar में cmd लिखकर Enter करें.
4. ये commands एक-एक करके चलाएँ:

   npm install
   npx cap add android
   npx cap sync android
   npx cap open android

5. Android Studio खुलेगा. Gradle sync पूरा होने दें.
6. Android Studio में Build > Build Bundle(s) / APK(s) > Build APK(s) चुनें.
7. APK आमतौर पर यहाँ मिलेगा:
   android/app/build/outputs/apk/debug/app-debug.apk

अगर "android platform already exists" आए तो npx cap add android दोबारा न चलाएँ; सिर्फ:
   npx cap sync android
   npx cap open android

नोट:
- Android Studio पहली बार SDK/Gradle components डाउनलोड कर सकता है.
- ऐप का package id: in.grootmedia.nexa
- ऐप का नाम: Groot Nexa
