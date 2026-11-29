# مثال 717547 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق التحويل لكبير، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter hasoo, map upper, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717547-words-hasoo-upper-longest.apl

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
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy summer loop"), "SUMMER", "حالة 2")
تأكد_يساوي(ف("light tent eye list yellow tree"), "YELLOW", "حالة 3")
تأكد_يساوي(ف("over noon kayak noon apple"), "APPLE", "حالة 4")
تأكد_يساوي(ف("kayak cloud yellow the data stone light dog lazy"), "YELLOW", "حالة 5")
