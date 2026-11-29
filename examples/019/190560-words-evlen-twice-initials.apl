# مثال 190560 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190560-words-evlen-twice-initials.apl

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
      r.أضف(w + w)
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox silver"), "s", "حالة 2")
تأكد_يساوي(ف("loop stone forest window river"), "lfw", "حالة 3")
تأكد_يساوي(ف("quick apple item moon tree over window eye"), "imtow", "حالة 4")
تأكد_يساوي(ف("rocket brown yellow winter summer lazy banana pencil data"), "rywslbpd", "حالة 5")
