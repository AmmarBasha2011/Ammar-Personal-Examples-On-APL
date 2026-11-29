# مثال 189846 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189846-words-long-cap-revorder.apl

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
    لو طول(w) > 5:
      r.أضف(w[0].علوي() + w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item"), [], "حالة 2")
تأكد_يساوي(ف("ocean ocean planet rocket cloud"), ["Rocket", "Planet"], "حالة 3")
تأكد_يساوي(ف("star fox quick summer ocean bridge item"), ["Bridge", "Summer"], "حالة 4")
تأكد_يساوي(ف("brown fox summer window rocket stone loop stone"), ["Rocket", "Window", "Summer"], "حالة 5")
