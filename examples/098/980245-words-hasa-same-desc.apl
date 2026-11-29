# مثال 980245 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter hasa, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980245-words-hasa-same-desc.apl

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
    لو "a" في w:
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star"), ["star"], "حالة 2")
تأكد_يساوي(ف("data kayak night orange over loop"), ["orange", "kayak", "data"], "حالة 3")
تأكد_يساوي(ف("code purple quick level kayak"), ["kayak"], "حالة 4")
تأكد_يساوي(ف("rocket noon window light jumps window level tent tree"), [], "حالة 5")
