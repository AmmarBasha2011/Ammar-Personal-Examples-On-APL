# مثال 190405 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرفين، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter pal, map two, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190405-words-pal-two-initials.apl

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
    لو w == w[::-1]:
      r.أضف(w[:2])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden winter silver"), "", "حالة 2")
تأكد_يساوي(ف("the code bridge loop eye dog"), "e", "حالة 3")
تأكد_يساوي(ف("forest moon jumps noon bridge jumps orange"), "n", "حالة 4")
تأكد_يساوي(ف("tree bridge star bridge fox light cloud bridge"), "", "حالة 5")
