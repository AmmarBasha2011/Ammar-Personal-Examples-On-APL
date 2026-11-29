# مثال 190521 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter evlen, map first, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190521-words-evlen-first-initials.apl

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
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer forest"), "sf", "حالة 2")
تأكد_يساوي(ف("tree stone data over fox tent"), "tdot", "حالة 3")
تأكد_يساوي(ف("stone eye night winter night loop night window"), "wlw", "حالة 4")
تأكد_يساوي(ف("forest tree cloud dog over eye lazy"), "ftol", "حالة 5")
