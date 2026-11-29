# مثال 453325 — جملة: ناخد الكلمات المتماثلة، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter pal, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453325-words-pal-cap-join.apl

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
    لو w == w[::-1]:
      r.أضف(w[0].علوي() + w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("eye"), "Eye", "حالة 2")
تأكد_يساوي(ف("silver summer winter night"), "", "حالة 3")
تأكد_يساوي(ف("banana lazy window rocket yellow moon radar yellow"), "Radar", "حالة 4")
تأكد_يساوي(ف("river item tree purple forest lazy garden banana market"), "", "حالة 5")
