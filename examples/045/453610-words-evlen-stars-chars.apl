# مثال 453610 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter evlen, map stars, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453610-words-evlen-stars-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("light summer rocket"), 16, "حالة 2")
تأكد_يساوي(ف("tree silver level planet radar"), 22, "حالة 3")
تأكد_يساوي(ف("code fox banana light banana market dog fox"), 30, "حالة 4")
تأكد_يساوي(ف("market garden summer winter radar banana ocean"), 40, "حالة 5")
