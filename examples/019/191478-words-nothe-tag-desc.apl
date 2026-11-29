# مثال 191478 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map tag, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191478-words-nothe-tag-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent kayak winter"), ["w6", "t4", "k5"], "حالة 2")
تأكد_يساوي(ف("garden river eye winter market summer"), ["w6", "s6", "r5", "m6", "g6", "e3"], "حالة 3")
تأكد_يساوي(ف("light tent garden eye loop tent market"), ["t4", "t4", "m6", "l5", "l4", "g6", "e3"], "حالة 4")
تأكد_يساوي(ف("data data apple dog yellow pencil jumps"), ["y6", "p6", "j5", "d4", "d4", "d3", "a5"], "حالة 5")
