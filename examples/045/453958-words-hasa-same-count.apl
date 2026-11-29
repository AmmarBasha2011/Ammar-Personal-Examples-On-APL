# مثال 453958 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة كما هي، ونطلع العدد (نسخة بقيم مختلفة)
# words filter hasa, map same, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453958-words-hasa-same-count.apl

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
تأكد_يساوي(ف("moon"), 0, "حالة 2")
تأكد_يساوي(ف("loop yellow eye planet the"), 1, "حالة 3")
تأكد_يساوي(ف("forest level kayak banana market winter"), 3, "حالة 4")
تأكد_يساوي(ف("ocean fox planet radar over ocean silver apple ocean"), 6, "حالة 5")
