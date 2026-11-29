# مثال 454373 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454373-words-nothe-first-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy orange the"), "l o", "حالة 2")
تأكد_يساوي(ف("quick dog loop noon code"), "q d l n c", "حالة 3")
تأكد_يساوي(ف("the winter forest quick pencil garden list"), "w f q p g l", "حالة 4")
تأكد_يساوي(ف("orange pencil market bridge purple star"), "o p m b p s", "حالة 5")
