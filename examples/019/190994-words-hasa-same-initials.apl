# مثال 190994 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة كما هي، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter hasa, map same, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190994-words-hasa-same-initials.apl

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
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange data"), "od", "حالة 2")
تأكد_يساوي(ف("night bridge cloud eye"), "", "حالة 3")
تأكد_يساوي(ف("rocket forest data fox kayak lazy data"), "dkld", "حالة 4")
تأكد_يساوي(ف("orange bridge the lazy yellow pencil planet list radar"), "olpr", "حالة 5")
