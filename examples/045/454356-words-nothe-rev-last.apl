# مثال 454356 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454356-words-nothe-rev-last.apl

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
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("bridge"), "egdirb", "حالة 2")
تأكد_يساوي(ف("banana stone tent stone tent"), "tnet", "حالة 3")
تأكد_يساوي(ف("the banana winter ocean cloud moon tent cloud"), "duolc", "حالة 4")
تأكد_يساوي(ف("yellow garden radar market fox lazy bridge star"), "rats", "حالة 5")
