# مثال 716828 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter early, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716828-words-early-same-desc.apl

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
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star"), [], "حالة 2")
تأكد_يساوي(ف("eye lazy loop apple"), ["loop", "lazy", "eye", "apple"], "حالة 3")
تأكد_يساوي(ف("loop lazy jumps ocean stone over over"), ["loop", "lazy", "jumps"], "حالة 4")
تأكد_يساوي(ف("planet banana kayak stone apple tree code rocket yellow"), ["kayak", "code", "banana", "apple"], "حالة 5")
