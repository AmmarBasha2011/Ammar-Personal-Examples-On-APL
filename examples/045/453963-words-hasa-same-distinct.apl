# مثال 453963 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة كما هي، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter hasa, map same, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453963-words-hasa-same-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("garden"), 1, "حالة 2")
تأكد_يساوي(ف("winter forest jumps star item"), 1, "حالة 3")
تأكد_يساوي(ف("star market silver light bridge bridge window"), 2, "حالة 4")
تأكد_يساوي(ف("winter summer fox pencil apple level yellow garden river"), 2, "حالة 5")
