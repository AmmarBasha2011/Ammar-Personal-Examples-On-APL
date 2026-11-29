# مثال 189997 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter short, map first, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189997-words-short-first-join.apl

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
      r.أضف(w[0])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light forest lazy"), "l", "حالة 2")
تأكد_يساوي(ف("purple data night list jumps list"), "d l l", "حالة 3")
تأكد_يساوي(ف("jumps tent item purple kayak brown data"), "t i d", "حالة 4")
تأكد_يساوي(ف("the ocean winter cloud noon moon stone"), "t n m", "حالة 5")
