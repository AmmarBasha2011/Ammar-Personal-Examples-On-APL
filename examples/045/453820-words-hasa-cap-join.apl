# مثال 453820 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter hasa, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453820-words-hasa-cap-join.apl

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
    لو "a" في w:
      r.أضف(w[0].علوي() + w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market lazy purple"), "Market Lazy", "حالة 2")
تأكد_يساوي(ف("data moon data list lazy silver"), "Data Data Lazy", "حالة 3")
تأكد_يساوي(ف("lazy bridge quick fox pencil river"), "Lazy", "حالة 4")
تأكد_يساوي(ف("bridge lazy purple level level radar yellow"), "Lazy Radar", "حالة 5")
