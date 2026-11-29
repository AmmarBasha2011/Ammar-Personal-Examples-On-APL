# مثال 716996 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة كما هي، ونطلع العدد (نسخة بقيم مختلفة)
# words filter hasa, map same, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716996-words-hasa-same-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("cloud tent"), 0, "حالة 2")
تأكد_يساوي(ف("pencil winter river silver loop light"), 0, "حالة 3")
تأكد_يساوي(ف("pencil data yellow moon lazy tree"), 2, "حالة 4")
تأكد_يساوي(ف("light rocket kayak apple banana summer cloud"), 3, "حالة 5")
