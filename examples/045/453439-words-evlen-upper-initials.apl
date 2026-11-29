# مثال 453439 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453439-words-evlen-upper-initials.apl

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
      r.أضف(w.علوي())
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("jumps"), "", "حالة 2")
تأكد_يساوي(ف("planet list radar purple brown garden"), "PLPG", "حالة 3")
تأكد_يساوي(ف("code noon silver the planet summer market brown"), "CNSPSM", "حالة 4")
تأكد_يساوي(ف("window silver noon cloud over light"), "WSNO", "حالة 5")
