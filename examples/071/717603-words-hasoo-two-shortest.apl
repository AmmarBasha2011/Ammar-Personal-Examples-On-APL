# مثال 717603 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق أول حرفين، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter hasoo, map two, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717603-words-hasoo-two-shortest.apl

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
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window summer"), "su", "حالة 2")
تأكد_يساوي(ف("forest moon kayak orange"), "mo", "حالة 3")
تأكد_يساوي(ف("night moon moon window quick over rocket star"), "mo", "حالة 4")
تأكد_يساوي(ف("code over market summer garden loop night forest light"), "su", "حالة 5")
