# مثال 979693 — جملة: ناخد الكلمات المتماثلة، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter pal, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979693-words-pal-same-sorted.apl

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
تأكد_يساوي(ف("item ocean pencil"), [], "حالة 2")
تأكد_يساوي(ف("the radar summer moon brown"), ["radar"], "حالة 3")
تأكد_يساوي(ف("yellow rocket pencil eye winter list"), ["eye"], "حالة 4")
تأكد_يساوي(ف("star dog window market dog night market pencil"), [], "حالة 5")
