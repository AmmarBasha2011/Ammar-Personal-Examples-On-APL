# مثال 979661 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter pal, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979661-words-pal-two-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("list summer list"), [], "حالة 2")
تأكد_يساوي(ف("rocket eye kayak window fox river"), ["ka", "ey"], "حالة 3")
تأكد_يساوي(ف("star light level fox the item market"), ["le"], "حالة 4")
تأكد_يساوي(ف("list data apple eye over rocket light planet loop"), ["ey"], "حالة 5")
