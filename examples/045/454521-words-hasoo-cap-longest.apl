# مثال 454521 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق الحرف الأول كبير، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter hasoo, map cap, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454521-words-hasoo-cap-longest.apl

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
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("banana ocean banana"), "", "حالة 2")
تأكد_يساوي(ف("window jumps tree tree bridge star"), "Tree", "حالة 3")
تأكد_يساوي(ف("moon banana noon kayak item"), "Moon", "حالة 4")
تأكد_يساوي(ف("noon lazy jumps dog level list brown yellow tree"), "Yellow", "حالة 5")
