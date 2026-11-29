# مثال 190074 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter short, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190074-words-short-stars-cat.apl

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
    لو طول(w) < 5:
      r.أضف("*" + w + "*")
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean river lazy"), "*lazy*", "حالة 2")
تأكد_يساوي(ف("pencil item summer purple loop window"), "*item**loop*", "حالة 3")
تأكد_يساوي(ف("brown the level fox dog list fox garden"), "*the**fox**dog**list**fox*", "حالة 4")
تأكد_يساوي(ف("item over data purple code summer"), "*item**over**data**code*", "حالة 5")
