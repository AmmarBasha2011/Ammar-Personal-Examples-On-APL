# مثال 453611 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453611-words-evlen-stars-revorder.apl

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
      r.أضف("*" + w + "*")
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item"), ["*item*"], "حالة 2")
تأكد_يساوي(ف("code brown market level"), ["*market*", "*code*"], "حالة 3")
تأكد_يساوي(ف("stone ocean fox tree tree loop eye"), ["*loop*", "*tree*", "*tree*"], "حالة 4")
تأكد_يساوي(ف("banana tent brown lazy lazy jumps purple"), ["*purple*", "*lazy*", "*lazy*", "*tent*", "*banana*"], "حالة 5")
