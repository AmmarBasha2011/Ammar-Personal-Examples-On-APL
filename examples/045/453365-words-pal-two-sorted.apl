# مثال 453365 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرفين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter pal, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453365-words-pal-two-sorted.apl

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
تأكد_يساوي(ف("level winter noon"), ["le", "no"], "حالة 2")
تأكد_يساوي(ف("rocket data tent banana"), [], "حالة 3")
تأكد_يساوي(ف("summer cloud list yellow code ocean level"), ["le"], "حالة 4")
تأكد_يساوي(ف("window list eye star light banana winter"), ["ey"], "حالة 5")
