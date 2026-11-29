# مثال 980753 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980753-words-nothe-same-sorted.apl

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
    لو w != "the":
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent"), ["tent"], "حالة 2")
تأكد_يساوي(ف("planet quick kayak apple"), ["apple", "kayak", "planet", "quick"], "حالة 3")
تأكد_يساوي(ف("ocean yellow planet code loop"), ["code", "loop", "ocean", "planet", "yellow"], "حالة 4")
تأكد_يساوي(ف("light the code river ocean night garden"), ["code", "garden", "light", "night", "ocean", "river"], "حالة 5")
