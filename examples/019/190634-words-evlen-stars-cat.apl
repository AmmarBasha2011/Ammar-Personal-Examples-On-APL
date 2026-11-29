# مثال 190634 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter evlen, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190634-words-evlen-stars-cat.apl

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
    لو طول(w) % 2 == 0:
      r.أضف("*" + w + "*")
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list item"), "*list**item*", "حالة 2")
تأكد_يساوي(ف("night purple star winter tree"), "*purple**star**winter**tree*", "حالة 3")
تأكد_يساوي(ف("banana banana radar ocean code"), "*banana**banana**code*", "حالة 4")
تأكد_يساوي(ف("winter level forest radar winter planet tree moon"), "*winter**forest**winter**planet**tree**moon*", "حالة 5")
