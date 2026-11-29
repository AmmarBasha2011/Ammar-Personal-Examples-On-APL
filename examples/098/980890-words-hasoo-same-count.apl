# مثال 980890 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق الكلمة كما هي، ونطلع العدد (نسخة بقيم مختلفة)
# words filter hasoo, map same, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980890-words-hasoo-same-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("code lazy"), 0, "حالة 2")
تأكد_يساوي(ف("list tent level summer apple jumps"), 2, "حالة 3")
تأكد_يساوي(ف("radar forest over radar quick item"), 0, "حالة 4")
تأكد_يساوي(ف("apple cloud tent tent light night forest river level"), 1, "حالة 5")
