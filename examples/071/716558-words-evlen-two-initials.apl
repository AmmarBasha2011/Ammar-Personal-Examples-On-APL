# مثال 716558 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter evlen, map two, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716558-words-evlen-two-initials.apl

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
      r.أضف(w[:2])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver tent"), "st", "حالة 2")
تأكد_يساوي(ف("star banana apple level over forest"), "sbof", "حالة 3")
تأكد_يساوي(ف("yellow cloud silver stone quick garden"), "ysg", "حالة 4")
تأكد_يساوي(ف("winter kayak pencil radar loop radar"), "wpl", "حالة 5")
