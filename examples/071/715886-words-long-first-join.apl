# مثال 715886 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map first, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715886-words-long-first-join.apl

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
      r.أضف(w[0])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy code cloud"), "c", "حالة 2")
تأكد_يساوي(ف("brown yellow level jumps"), "b y l j", "حالة 3")
تأكد_يساوي(ف("over night rocket item summer winter banana"), "n r s w b", "حالة 4")
تأكد_يساوي(ف("brown brown light jumps summer moon bridge"), "b b l j s b", "حالة 5")
