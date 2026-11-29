# مثال 454411 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454411-words-nothe-two-desc.apl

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
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the moon"), ["mo"], "حالة 2")
تأكد_يساوي(ف("summer rocket kayak over"), ["su", "ro", "ov", "ka"], "حالة 3")
تأكد_يساوي(ف("jumps dog eye list radar radar tent"), ["te", "ra", "ra", "li", "ju", "ey", "do"], "حالة 4")
تأكد_يساوي(ف("dog data night window window star summer night winter"), ["wi", "wi", "wi", "su", "st", "ni", "ni", "do", "da"], "حالة 5")
