# مثال 717409 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717409-words-nothe-first-join.apl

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
تأكد_يساوي(ف("stone"), "s", "حالة 2")
تأكد_يساوي(ف("tree market cloud garden market"), "t m c g m", "حالة 3")
تأكد_يساوي(ف("river dog market orange quick"), "r d m o q", "حالة 4")
تأكد_يساوي(ف("bridge pencil bridge orange pencil garden planet apple"), "b p b o p g p a", "حالة 5")
