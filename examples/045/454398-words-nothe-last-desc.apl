# مثال 454398 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454398-words-nothe-last-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent radar code"), ["t", "r", "e"], "حالة 2")
تأكد_يساوي(ف("silver star fox night"), ["x", "t", "r", "r"], "حالة 3")
تأكد_يساوي(ف("loop forest fox cloud winter"), ["x", "t", "r", "p", "d"], "حالة 4")
تأكد_يساوي(ف("star orange kayak planet over yellow river item garden"), ["w", "t", "r", "r", "r", "n", "m", "k", "e"], "حالة 5")
