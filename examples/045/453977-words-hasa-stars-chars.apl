# مثال 453977 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بين نجمتين، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter hasa, map stars, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453977-words-hasa-stars-chars.apl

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
      r.أضف("*" + w + "*")
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("quick quick"), 0, "حالة 2")
تأكد_يساوي(ف("radar purple over tree night"), 7, "حالة 3")
تأكد_يساوي(ف("over silver ocean loop purple forest pencil forest"), 7, "حالة 4")
تأكد_يساوي(ف("data planet over pencil level garden data the"), 28, "حالة 5")
