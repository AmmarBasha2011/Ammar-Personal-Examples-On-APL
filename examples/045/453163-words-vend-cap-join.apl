# مثال 453163 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter vend, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453163-words-vend-cap-join.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[0].علوي() + w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list silver market"), "", "حالة 2")
تأكد_يساوي(ف("yellow kayak radar over the"), "The", "حالة 3")
تأكد_يساوي(ف("night river bridge tree purple bridge moon rocket"), "Bridge Tree Purple Bridge", "حالة 4")
تأكد_يساوي(ف("moon the list window the market market item stone"), "The The Stone", "حالة 5")
