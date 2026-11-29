# مثال 190602 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف مع الطول، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter evlen, map tag, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190602-words-evlen-tag-initials.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox list river"), "l", "حالة 2")
تأكد_يساوي(ف("moon river tree data brown"), "mtd", "حالة 3")
تأكد_يساوي(ف("fox jumps window purple list yellow banana"), "wplyb", "حالة 4")
تأكد_يساوي(ف("pencil fox noon brown bridge data loop"), "pnbdl", "حالة 5")
