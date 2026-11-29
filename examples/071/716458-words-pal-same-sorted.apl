# مثال 716458 — جملة: ناخد الكلمات المتماثلة، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter pal, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716458-words-pal-same-sorted.apl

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
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple moon"), [], "حالة 2")
تأكد_يساوي(ف("rocket market code summer garden market"), [], "حالة 3")
تأكد_يساوي(ف("brown market night banana rocket brown radar"), ["radar"], "حالة 4")
تأكد_يساوي(ف("brown orange stone planet orange river kayak radar silver"), ["kayak", "radar"], "حالة 5")
