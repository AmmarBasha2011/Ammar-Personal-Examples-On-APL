# مثال 453430 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453430-words-evlen-upper-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket banana loop"), "ROCKETBANANALOOP", "حالة 2")
تأكد_يساوي(ف("code planet kayak garden"), "CODEPLANETGARDEN", "حالة 3")
تأكد_يساوي(ف("the jumps moon eye item apple list"), "MOONITEMLIST", "حالة 4")
تأكد_يساوي(ف("item eye pencil dog brown cloud banana radar the"), "ITEMPENCILBANANA", "حالة 5")
