# مثال 454459 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map tag, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454459-words-nothe-tag-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light brown"), ["b5", "l5"], "حالة 2")
تأكد_يساوي(ف("level jumps window summer jumps"), ["j5", "j5", "l5", "s6", "w6"], "حالة 3")
تأكد_يساوي(ف("level fox stone data summer garden silver light"), ["d4", "f3", "g6", "l5", "l5", "s5", "s6", "s6"], "حالة 4")
تأكد_يساوي(ف("jumps planet bridge fox star purple list loop"), ["b6", "f3", "j5", "l4", "l4", "p6", "p6", "s4"], "حالة 5")
