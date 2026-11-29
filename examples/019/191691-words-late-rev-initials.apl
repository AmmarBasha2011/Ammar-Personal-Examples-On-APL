# مثال 191691 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق عكس الكلمة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter late, map rev, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191691-words-late-rev-initials.apl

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
    لو w[0] >= "m":
      r.أضف(w[::-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("kayak fox list"), "", "حالة 2")
تأكد_يساوي(ف("over ocean the window winter banana"), "rnewr", "حالة 3")
تأكد_يساوي(ف("cloud kayak purple summer planet planet"), "ertt", "حالة 4")
تأكد_يساوي(ف("stone yellow pencil light the forest star"), "ewler", "حالة 5")
