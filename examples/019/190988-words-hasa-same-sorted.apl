# مثال 190988 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasa, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190988-words-hasa-same-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox garden rocket"), ["garden"], "حالة 2")
تأكد_يساوي(ف("data cloud stone pencil tent moon"), ["data"], "حالة 3")
تأكد_يساوي(ف("summer radar pencil brown apple purple"), ["apple", "radar"], "حالة 4")
تأكد_يساوي(ف("ocean orange ocean brown cloud eye"), ["ocean", "ocean", "orange"], "حالة 5")
