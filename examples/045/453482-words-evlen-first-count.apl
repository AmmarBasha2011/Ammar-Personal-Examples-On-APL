# مثال 453482 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter evlen, map first, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453482-words-evlen-first-count.apl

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
      r.أضف(w[0])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("forest"), 1, "حالة 2")
تأكد_يساوي(ف("ocean level eye forest radar"), 1, "حالة 3")
تأكد_يساوي(ف("dog data market star silver level tree light"), 5, "حالة 4")
تأكد_يساوي(ف("code winter market yellow river ocean noon market"), 6, "حالة 5")
