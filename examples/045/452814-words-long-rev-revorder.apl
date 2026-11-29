# مثال 452814 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452814-words-long-rev-revorder.apl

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
    لو طول(w) > 4:
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon the"), [], "حالة 2")
تأكد_يساوي(ف("summer tent noon tent cloud kayak"), ["kayak", "duolc", "remmus"], "حالة 3")
تأكد_يساوي(ف("forest rocket moon silver the forest dog"), ["tserof", "revlis", "tekcor", "tserof"], "حالة 4")
تأكد_يساوي(ف("purple item data data yellow light"), ["thgil", "wolley", "elprup"], "حالة 5")
