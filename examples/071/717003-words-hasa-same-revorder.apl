# مثال 717003 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasa, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717003-words-hasa-same-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest radar"), ["radar"], "حالة 2")
تأكد_يساوي(ف("window pencil code tree"), [], "حالة 3")
تأكد_يساوي(ف("summer winter river garden item tent"), ["garden"], "حالة 4")
تأكد_يساوي(ف("lazy eye tree brown apple level"), ["apple", "lazy"], "حالة 5")
