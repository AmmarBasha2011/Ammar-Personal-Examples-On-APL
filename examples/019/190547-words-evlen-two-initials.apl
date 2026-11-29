# مثال 190547 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter evlen, map two, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190547-words-evlen-two-initials.apl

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
تأكد_يساوي(ف("purple the"), "p", "حالة 2")
تأكد_يساوي(ف("stone window kayak tent"), "wt", "حالة 3")
تأكد_يساوي(ف("tent market forest banana pencil forest list lazy"), "tmfbpfll", "حالة 4")
تأكد_يساوي(ف("level forest brown radar tent apple"), "ft", "حالة 5")
