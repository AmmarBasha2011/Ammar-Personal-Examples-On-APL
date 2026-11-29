# مثال 453979 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بين نجمتين، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter hasa, map stars, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453979-words-hasa-stars-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("kayak garden planet"), "*kayak*", "حالة 2")
تأكد_يساوي(ف("light tent apple garden"), "*apple*", "حالة 3")
تأكد_يساوي(ف("fox over apple rocket noon over"), "*apple*", "حالة 4")
تأكد_يساوي(ف("purple stone loop bridge moon lazy code moon"), "*lazy*", "حالة 5")
