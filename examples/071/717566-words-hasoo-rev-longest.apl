# مثال 717566 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق عكس الكلمة، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter hasoo, map rev, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717566-words-hasoo-rev-longest.apl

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
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night jumps tree"), "eert", "حالة 2")
تأكد_يساوي(ف("river window noon stone apple ocean"), "elppa", "حالة 3")
تأكد_يساوي(ف("orange cloud summer forest winter data quick silver"), "remmus", "حالة 4")
تأكد_يساوي(ف("star quick orange ocean night silver"), "", "حالة 5")
