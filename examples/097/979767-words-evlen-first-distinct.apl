# مثال 979767 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter evlen, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979767-words-evlen-first-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("code night"), 1, "حالة 2")
تأكد_يساوي(ف("light garden stone data"), 2, "حالة 3")
تأكد_يساوي(ف("purple noon ocean list pencil level"), 3, "حالة 4")
تأكد_يساوي(ف("pencil pencil data lazy pencil stone dog garden code"), 5, "حالة 5")
