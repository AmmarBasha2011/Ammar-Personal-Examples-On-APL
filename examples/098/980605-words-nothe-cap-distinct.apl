# مثال 980605 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980605-words-nothe-cap-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("garden cloud planet"), 3, "حالة 2")
تأكد_يساوي(ف("yellow lazy yellow tent the"), 3, "حالة 3")
تأكد_يساوي(ف("tent bridge noon data rocket"), 5, "حالة 4")
تأكد_يساوي(ف("pencil jumps brown cloud star over cloud apple"), 7, "حالة 5")
