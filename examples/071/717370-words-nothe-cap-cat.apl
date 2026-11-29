# مثال 717370 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717370-words-nothe-cap-cat.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو w != "the":
      r.أضف(w[0].علوي() + w[1:])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden yellow"), "GardenYellow", "حالة 2")
تأكد_يساوي(ف("bridge bridge quick purple window list"), "BridgeBridgeQuickPurpleWindowList", "حالة 3")
تأكد_يساوي(ف("winter window moon data forest light pencil"), "WinterWindowMoonDataForestLightPencil", "حالة 4")
تأكد_يساوي(ف("bridge loop window ocean apple kayak level"), "BridgeLoopWindowOceanAppleKayakLevel", "حالة 5")
