# مثال 453495 — جملة: ناخد الكلمات طولها زوجي، نطبّق آخر حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter evlen, map last, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453495-words-evlen-last-count.apl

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
      r.أضف(w[-1])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("winter code planet"), 3, "حالة 2")
تأكد_يساوي(ف("over cloud apple brown"), 1, "حالة 3")
تأكد_يساوي(ف("quick moon list dog loop banana river"), 4, "حالة 4")
تأكد_يساوي(ف("river yellow purple yellow orange radar garden level"), 5, "حالة 5")
