# مثال 716480 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716480-words-evlen-upper-initials.apl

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
تأكد_يساوي(ف("window list tent"), "WLT", "حالة 2")
تأكد_يساوي(ف("over list cloud banana"), "OLB", "حالة 3")
تأكد_يساوي(ف("brown apple stone purple purple ocean garden list"), "PPGL", "حالة 4")
تأكد_يساوي(ف("kayak banana pencil pencil data dog"), "BPPD", "حالة 5")
