# مثال 979650 — جملة: ناخد الكلمات المتماثلة، نطبّق آخر حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter pal, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979650-words-pal-last-sorted.apl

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
      r.أضف(w[-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest banana yellow"), [], "حالة 2")
تأكد_يساوي(ف("jumps over apple level"), ["l"], "حالة 3")
تأكد_يساوي(ف("window level bridge pencil tree level item stone"), ["l", "l"], "حالة 4")
تأكد_يساوي(ف("lazy orange item pencil dog apple eye ocean"), ["e"], "حالة 5")
