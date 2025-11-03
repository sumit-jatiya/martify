// firebase-messaging-sw.js

importScripts("https://www.gstatic.com/firebasejs/10.8.0/firebase-app-compat.js");
importScripts("https://www.gstatic.com/firebasejs/10.8.0/firebase-messaging-compat.js");

// 🔥 Firebase config (from your firebase_options.dart)
firebase.initializeApp({
  apiKey: "AIzaSyDGAN4ST8n5_yMX9wpo2hDT2PaVaforo68",
  authDomain: "taskora01v.firebaseapp.com",
  projectId: "taskora01v",
  storageBucket: "taskora01v.firebasestorage.app",
  messagingSenderId: "321487112895",
  appId: "1:321487112895:web:1b2efb78be12a311ab140a",
  measurementId: "G-65MPZ6N28X"
});

// ✅ Initialize Firebase Messaging
const messaging = firebase.messaging();

// ✅ Handle background messages
messaging.onBackgroundMessage((payload) => {
  console.log("📩 Received background message: ", payload);

  const notificationTitle = payload.notification?.title || "New Message";
  const notificationOptions = {
    body: payload.notification?.body || "You have a new notification.",
    icon: "/icons/Icon-192.png", // optional — add your icon path if available
  };

  self.registration.showNotification(notificationTitle, notificationOptions);
});
