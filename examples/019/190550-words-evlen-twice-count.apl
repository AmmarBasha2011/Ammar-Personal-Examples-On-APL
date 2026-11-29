# مثال 190550 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190550-words-evlen-twice-count.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w + w)
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("night"), 0, "حالة 2")
تأكد_يساوي(ف("the quick loop winter"), 2, "حالة 3")
تأكد_يساوي(ف("orange lazy orange silver forest tree list"), 7, "حالة 4")
تأكد_يساوي(ف("moon rocket banana fox ocean purple winter radar light"), 5, "حالة 5")
