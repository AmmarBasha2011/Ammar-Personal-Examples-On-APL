# مثال 191391 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191391-words-nothe-first-distinct.apl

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
      r.أضف(w[0])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("apple loop"), 2, "حالة 2")
تأكد_يساوي(ف("yellow summer night star"), 3, "حالة 3")
تأكد_يساوي(ف("orange forest banana window planet"), 5, "حالة 4")
تأكد_يساوي(ف("cloud moon loop tent window orange river cloud apple"), 8, "حالة 5")
