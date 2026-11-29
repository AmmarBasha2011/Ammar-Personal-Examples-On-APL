# مثال 190400 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرفين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter pal, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190400-words-pal-two-sorted.apl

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
    لو w == w[::-1]:
      r.أضف(w[:2])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar planet"), ["ra"], "حالة 2")
تأكد_يساوي(ف("purple purple purple star ocean radar"), ["ra"], "حالة 3")
تأكد_يساوي(ف("ocean radar eye pencil moon quick silver list"), ["ey", "ra"], "حالة 4")
تأكد_يساوي(ف("river winter night market kayak banana tree radar"), ["ka", "ra"], "حالة 5")
