# مثال 979772 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter evlen, map first, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979772-words-evlen-first-initials.apl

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
تأكد_يساوي(ف("bridge item data"), "bid", "حالة 2")
تأكد_يساوي(ف("pencil banana tent moon quick"), "pbtm", "حالة 3")
تأكد_يساوي(ف("stone yellow noon orange window"), "ynow", "حالة 4")
تأكد_يساوي(ف("lazy kayak summer planet stone garden winter"), "lspgw", "حالة 5")
