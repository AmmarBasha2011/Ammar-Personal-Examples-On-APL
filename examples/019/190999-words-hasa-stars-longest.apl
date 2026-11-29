# مثال 190999 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بين نجمتين، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter hasa, map stars, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190999-words-hasa-stars-longest.apl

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
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("data winter"), "*data*", "حالة 2")
تأكد_يساوي(ف("ocean bridge data winter tent"), "*ocean*", "حالة 3")
تأكد_يساوي(ف("apple loop brown bridge tent"), "*apple*", "حالة 4")
تأكد_يساوي(ف("forest silver jumps noon level light garden over jumps"), "*garden*", "حالة 5")
