# مثال 452799 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452799-words-long-cap-join.apl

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
    لو طول(w) > 4:
      r.أضف(w[0].علوي() + w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("jumps"), "Jumps", "حالة 2")
تأكد_يساوي(ف("rocket bridge ocean quick"), "Rocket Bridge Ocean Quick", "حالة 3")
تأكد_يساوي(ف("yellow yellow bridge forest cloud stone market"), "Yellow Yellow Bridge Forest Cloud Stone Market", "حالة 4")
تأكد_يساوي(ف("pencil summer garden eye fox ocean ocean"), "Pencil Summer Garden Ocean Ocean", "حالة 5")
