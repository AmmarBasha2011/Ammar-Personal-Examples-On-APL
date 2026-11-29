# مثال 190545 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter evlen, map two, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190545-words-evlen-two-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code star level"), "co", "حالة 2")
تأكد_يساوي(ف("over apple planet over lazy star"), "ov", "حالة 3")
تأكد_يساوي(ف("item eye quick summer tree dog brown the"), "it", "حالة 4")
تأكد_يساوي(ف("bridge data winter brown tree bridge purple rocket"), "br", "حالة 5")
