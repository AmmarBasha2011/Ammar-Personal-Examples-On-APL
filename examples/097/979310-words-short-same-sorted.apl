# مثال 979310 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter short, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979310-words-short-same-sorted.apl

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
    لو طول(w) < 5:
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market tree star"), ["star", "tree"], "حالة 2")
تأكد_يساوي(ف("night window code window"), ["code"], "حالة 3")
تأكد_يساوي(ف("eye winter jumps brown silver window silver"), ["eye"], "حالة 4")
تأكد_يساوي(ف("dog light tent kayak moon summer"), ["dog", "moon", "tent"], "حالة 5")
