# مثال 980699 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980699-words-nothe-tail-distinct.apl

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
      r.أضف(w[1:])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("light"), 1, "حالة 2")
تأكد_يساوي(ف("night the level light market level"), 3, "حالة 3")
تأكد_يساوي(ف("tree list radar silver star over cloud winter"), 8, "حالة 4")
تأكد_يساوي(ف("dog item brown fox pencil banana lazy level eye"), 9, "حالة 5")
