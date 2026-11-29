# مثال 454454 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map tag, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454454-words-nothe-tag-join.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tree light code"), "t4 l5 c4", "حالة 2")
تأكد_يساوي(ف("ocean pencil night list jumps"), "o5 p6 n5 l4 j5", "حالة 3")
تأكد_يساوي(ف("eye fox radar summer banana loop level"), "e3 f3 r5 s6 b6 l4 l5", "حالة 4")
تأكد_يساوي(ف("level light market lazy list forest purple"), "l5 l5 m6 l4 l4 f6 p6", "حالة 5")
