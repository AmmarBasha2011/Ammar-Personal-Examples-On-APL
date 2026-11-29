# مثال 190997 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter hasa, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190997-words-hasa-stars-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow item"), "", "حالة 2")
تأكد_يساوي(ف("eye summer orange river winter"), "*orange*", "حالة 3")
تأكد_يساوي(ف("level ocean over window purple pencil planet"), "*ocean* *planet*", "حالة 4")
تأكد_يساوي(ف("apple banana pencil kayak tree jumps market garden river"), "*apple* *banana* *kayak* *market* *garden*", "حالة 5")
