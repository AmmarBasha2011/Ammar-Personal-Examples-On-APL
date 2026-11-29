# مثال 980248 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter hasa, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980248-words-hasa-stars-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market bridge pencil"), "*market*", "حالة 2")
تأكد_يساوي(ف("code fox bridge list tree"), "", "حالة 3")
تأكد_يساوي(ف("dog the item pencil apple"), "*apple*", "حالة 4")
تأكد_يساوي(ف("eye lazy winter night star winter level planet"), "*lazy**star**planet*", "حالة 5")
