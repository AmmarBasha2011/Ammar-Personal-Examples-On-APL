# مثال 190721 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق آخر حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map last, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190721-words-early-last-revorder.apl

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
    لو w[0] < "m":
      r.أضف(w[-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("pencil forest"), ["t"], "حالة 2")
تأكد_يساوي(ف("quick river tent the"), [], "حالة 3")
تأكد_يساوي(ف("star banana pencil apple brown summer"), ["n", "e", "a"], "حالة 4")
تأكد_يساوي(ف("item over banana night pencil jumps apple eye light"), ["t", "e", "e", "s", "a", "m"], "حالة 5")
