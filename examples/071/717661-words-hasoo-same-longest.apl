# مثال 717661 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق الكلمة كما هي، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter hasoo, map same, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717661-words-hasoo-same-longest.apl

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
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple code"), "apple", "حالة 2")
تأكد_يساوي(ف("dog level apple apple summer"), "summer", "حالة 3")
تأكد_يساوي(ف("code jumps jumps brown purple window"), "", "حالة 4")
تأكد_يساوي(ف("eye summer bridge apple light rocket radar item level"), "summer", "حالة 5")
