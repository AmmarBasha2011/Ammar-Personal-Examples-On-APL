# مثال 980764 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980764-words-nothe-stars-cat.apl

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
    لو w != "the":
      r.أضف("*" + w + "*")
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("jumps apple"), "*jumps**apple*", "حالة 2")
تأكد_يساوي(ف("dog code level forest level kayak"), "*dog**code**level**forest**level**kayak*", "حالة 3")
تأكد_يساوي(ف("dog window loop data yellow ocean night"), "*dog**window**loop**data**yellow**ocean**night*", "حالة 4")
تأكد_يساوي(ف("winter radar market stone moon bridge orange lazy"), "*winter**radar**market**stone**moon**bridge**orange**lazy*", "حالة 5")
