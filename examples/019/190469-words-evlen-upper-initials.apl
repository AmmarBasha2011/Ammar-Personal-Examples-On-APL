# مثال 190469 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190469-words-evlen-upper-initials.apl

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
تأكد_يساوي(ف("river"), "", "حالة 2")
تأكد_يساوي(ف("list radar night forest apple"), "LF", "حالة 3")
تأكد_يساوي(ف("market dog yellow radar moon yellow star"), "MYMYS", "حالة 4")
تأكد_يساوي(ف("list data cloud star level garden moon stone"), "LDSGM", "حالة 5")
