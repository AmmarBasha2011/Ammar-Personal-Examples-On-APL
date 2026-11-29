# مثال 191344 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191344-words-nothe-cap-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon cloud"), "Moon Cloud", "حالة 2")
تأكد_يساوي(ف("garden yellow cloud rocket"), "Garden Yellow Cloud Rocket", "حالة 3")
تأكد_يساوي(ف("winter market radar apple data river"), "Winter Market Radar Apple Data River", "حالة 4")
تأكد_يساوي(ف("summer dog market dog over ocean"), "Summer Dog Market Dog Over Ocean", "حالة 5")
