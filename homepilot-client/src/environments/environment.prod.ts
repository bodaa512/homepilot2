/**
 * بيئة الإنتاج — بتتبدّل مكان environment.ts تلقائيًا وقت
 * `ng build --configuration production`.
 *
 * الافتراضي `/api` عشان يشتغل مباشرة لو الباك إند بيقدّم الفرونت إند
 * أو لو سيرفر الفرونت (`server.mjs`) بيعمل proxy للباك إند على Railway.
 * ولو هتستضيف الفرونت على دومين مستقل بدون proxy، تقدر تحط الرابط الكامل هنا
 * أو تعرّف `window.__HOMEPILOT_API_URL__`.
 */
export const environment = {
  production: true,
  apiUrl: (globalThis as { __HOMEPILOT_API_URL__?: string }).__HOMEPILOT_API_URL__ || '/api',
};
