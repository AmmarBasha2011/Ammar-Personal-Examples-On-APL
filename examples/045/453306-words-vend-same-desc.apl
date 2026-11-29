# مثال 453306 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter vend, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453306-words-vend-same-desc.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud bridge market"), ["bridge"], "حالة 2")
تأكد_يساوي(ف("data item silver silver"), ["data"], "حالة 3")
تأكد_يساوي(ف("noon brown winter item level kayak forest summer"), [], "حالة 4")
تأكد_يساوي(ف("planet forest apple dog jumps banana level item"), ["banana", "apple"], "حالة 5")
