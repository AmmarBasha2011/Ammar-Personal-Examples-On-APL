# مثال 453402 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter pal, map tag, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453402-words-pal-tag-desc.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden star"), [], "حالة 2")
تأكد_يساوي(ف("jumps data moon dog star"), [], "حالة 3")
تأكد_يساوي(ف("orange fox jumps orange garden noon purple"), ["n4"], "حالة 4")
تأكد_يساوي(ف("summer market loop bridge jumps radar cloud tent market"), ["r5"], "حالة 5")
