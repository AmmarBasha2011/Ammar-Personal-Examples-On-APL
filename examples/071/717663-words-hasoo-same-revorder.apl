# مثال 717663 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasoo, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717663-words-hasoo-same-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("summer"), ["summer"], "حالة 2")
تأكد_يساوي(ف("moon data radar winter garden"), ["moon"], "حالة 3")
تأكد_يساوي(ف("cloud forest moon data banana quick brown level"), ["moon"], "حالة 4")
تأكد_يساوي(ف("cloud data banana tree jumps cloud"), ["tree"], "حالة 5")
