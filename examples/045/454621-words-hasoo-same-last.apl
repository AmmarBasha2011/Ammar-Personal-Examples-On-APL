# مثال 454621 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق الكلمة كما هي، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter hasoo, map same, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454621-words-hasoo-same-last.apl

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
    لو any([w[i] == w[i + 1] لكل i في range(طول(w) - 1)]):
      r.أضف(w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest the"), "", "حالة 2")
تأكد_يساوي(ف("apple moon silver moon loop"), "loop", "حالة 3")
تأكد_يساوي(ف("apple fox lazy the garden rocket stone tree"), "tree", "حالة 4")
تأكد_يساوي(ف("apple yellow winter bridge river banana market tent"), "yellow", "حالة 5")
