# مثال 190523 — جملة: ناخد الكلمات طولها زوجي، نطبّق آخر حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map last, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190523-words-evlen-last-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list summer"), "t r", "حالة 2")
تأكد_يساوي(ف("list bridge cloud fox radar"), "t e", "حالة 3")
تأكد_يساوي(ف("the planet brown loop banana light"), "t p a", "حالة 4")
تأكد_يساوي(ف("market item radar orange apple loop kayak item night"), "t m e p m", "حالة 5")
