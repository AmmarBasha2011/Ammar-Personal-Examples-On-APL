# مثال 717784 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717784-words-late-twice-desc.apl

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
    لو w[0] >= "m":
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("winter data"), ["winterwinter"], "حالة 2")
تأكد_يساوي(ف("lazy planet quick the level"), ["thethe", "quickquick", "planetplanet"], "حالة 3")
تأكد_يساوي(ف("stone ocean eye tree garden moon lazy"), ["treetree", "stonestone", "oceanocean", "moonmoon"], "حالة 4")
تأكد_يساوي(ف("stone apple kayak kayak orange quick stone"), ["stonestone", "stonestone", "quickquick", "orangeorange"], "حالة 5")
