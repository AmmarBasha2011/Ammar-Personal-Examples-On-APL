# مثال 191318 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter exact, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191318-words-exact-same-sorted.apl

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
    لو طول(w) == 4:
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent loop"), ["loop", "tent"], "حالة 2")
تأكد_يساوي(ف("eye bridge yellow kayak banana moon"), ["moon"], "حالة 3")
تأكد_يساوي(ف("dog brown apple purple eye tree"), ["tree"], "حالة 4")
تأكد_يساوي(ف("banana planet window stone brown banana planet stone jumps"), [], "حالة 5")
