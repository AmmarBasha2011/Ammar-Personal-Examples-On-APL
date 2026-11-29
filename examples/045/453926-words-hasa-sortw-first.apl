# مثال 453926 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق حروف الكلمة مرتبة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter hasa, map sortw, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453926-words-hasa-sortw-first.apl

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
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown"), "", "حالة 2")
تأكد_يساوي(ف("dog cloud moon star pencil"), "arst", "حالة 3")
تأكد_يساوي(ف("stone garden summer planet eye"), "adegnr", "حالة 4")
تأكد_يساوي(ف("the cloud purple level bridge pencil forest planet cloud"), "aelnpt", "حالة 5")
