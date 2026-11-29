# مثال 716508 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter evlen, map rev, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716508-words-evlen-rev-initials.apl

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
      r.أضف(w[::-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("loop ocean star"), "pr", "حالة 2")
تأكد_يساوي(ف("orange winter stone stone fox"), "er", "حالة 3")
تأكد_يساوي(ف("code noon lazy eye planet lazy"), "enyty", "حالة 4")
تأكد_يساوي(ف("cloud eye star item fox planet item light loop"), "rmtmp", "حالة 5")
