# مثال 980061 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980061-words-early-same-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog cloud"), ["cloud", "dog"], "حالة 2")
تأكد_يساوي(ف("silver apple planet rocket list dog"), ["apple", "dog", "list"], "حالة 3")
تأكد_يساوي(ف("banana item tent bridge the radar eye"), ["banana", "bridge", "eye", "item"], "حالة 4")
تأكد_يساوي(ف("cloud radar window apple moon brown yellow star"), ["apple", "brown", "cloud"], "حالة 5")
