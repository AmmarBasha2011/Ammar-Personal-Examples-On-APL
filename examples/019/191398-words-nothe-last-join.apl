# مثال 191398 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191398-words-nothe-last-join.apl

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
تأكد_يساوي(ف("planet light"), "t t", "حالة 2")
تأكد_يساوي(ف("fox cloud over the fox data"), "x d r x a", "حالة 3")
تأكد_يساوي(ف("tent stone moon lazy pencil moon"), "t e n y l n", "حالة 4")
تأكد_يساوي(ف("tree market star star over winter cloud"), "e t r r r r d", "حالة 5")
