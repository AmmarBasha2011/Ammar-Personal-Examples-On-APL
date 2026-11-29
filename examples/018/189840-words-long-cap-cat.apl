# مثال 189840 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الحرف الأول كبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter long, map cap, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189840-words-long-cap-cat.apl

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
    لو طول(w) > 3:
      r.أضف(w[0].علوي() + w[1:])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the window level"), "WindowLevel", "حالة 2")
تأكد_يساوي(ف("winter pencil fox bridge"), "WinterPencilBridge", "حالة 3")
تأكد_يساوي(ف("loop jumps cloud moon light kayak"), "LoopJumpsCloudMoonLightKayak", "حالة 4")
تأكد_يساوي(ف("purple banana dog data dog quick"), "PurpleBananaDataQuick", "حالة 5")
