# مثال 715859 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715859-words-long-cap-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak quick star"), ["Quick", "Kayak"], "حالة 2")
تأكد_يساوي(ف("stone brown the winter"), ["Winter", "Brown", "Stone"], "حالة 3")
تأكد_يساوي(ف("over item river moon fox cloud"), ["Cloud", "River"], "حالة 4")
تأكد_يساوي(ف("yellow cloud tent river lazy purple dog tent"), ["Purple", "River", "Cloud", "Yellow"], "حالة 5")
