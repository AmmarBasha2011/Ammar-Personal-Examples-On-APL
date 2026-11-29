# مثال 453710 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter early, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453710-words-early-two-desc.apl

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
    لو w[0] < "m":
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("river eye purple"), ["ey"], "حالة 2")
تأكد_يساوي(ف("code tent garden star winter item"), ["it", "ga", "co"], "حالة 3")
تأكد_يساوي(ف("silver loop orange jumps apple tree"), ["lo", "ju", "ap"], "حالة 4")
تأكد_يساوي(ف("code tree forest cloud item bridge data"), ["it", "fo", "da", "co", "cl", "br"], "حالة 5")
