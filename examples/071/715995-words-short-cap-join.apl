# مثال 715995 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter short, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715995-words-short-cap-join.apl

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
    لو طول(w) < 5:
      r.أضف(w[0].علوي() + w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow rocket code"), "Code", "حالة 2")
تأكد_يساوي(ف("the eye item bridge purple"), "The Eye Item", "حالة 3")
تأكد_يساوي(ف("pencil lazy list banana market quick banana banana"), "Lazy List", "حالة 4")
تأكد_يساوي(ف("radar list brown planet list lazy light code"), "List List Lazy Code", "حالة 5")
