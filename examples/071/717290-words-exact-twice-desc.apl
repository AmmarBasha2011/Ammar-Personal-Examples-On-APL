# مثال 717290 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter exact, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717290-words-exact-twice-desc.apl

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
    لو طول(w) == 5:
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest purple"), [], "حالة 2")
تأكد_يساوي(ف("forest jumps code brown eye code"), ["jumpsjumps", "brownbrown"], "حالة 3")
تأكد_يساوي(ف("radar garden banana forest ocean"), ["radarradar", "oceanocean"], "حالة 4")
تأكد_يساوي(ف("forest cloud cloud quick brown banana rocket"), ["quickquick", "cloudcloud", "cloudcloud", "brownbrown"], "حالة 5")
