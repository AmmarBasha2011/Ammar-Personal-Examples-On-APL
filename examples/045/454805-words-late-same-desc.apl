# مثال 454805 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454805-words-late-same-desc.apl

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
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye fox"), [], "حالة 2")
تأكد_يساوي(ف("silver lazy forest light"), ["silver"], "حالة 3")
تأكد_يساوي(ف("forest bridge tent level rocket forest"), ["tent", "rocket"], "حالة 4")
تأكد_يساوي(ف("dog tent jumps quick brown planet brown tree"), ["tree", "tent", "quick", "planet"], "حالة 5")
