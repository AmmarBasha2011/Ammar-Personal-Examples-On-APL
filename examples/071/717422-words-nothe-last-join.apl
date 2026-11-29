# مثال 717422 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717422-words-nothe-last-join.apl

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
      r.أضف(w[-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket purple"), "t e", "حالة 2")
تأكد_يساوي(ف("over apple window silver silver"), "r e w r r", "حالة 3")
تأكد_يساوي(ف("window winter level lazy eye stone winter banana"), "w r l y e e r a", "حالة 4")
تأكد_يساوي(ف("silver light level apple stone pencil over radar"), "r t l e e l r r", "حالة 5")
