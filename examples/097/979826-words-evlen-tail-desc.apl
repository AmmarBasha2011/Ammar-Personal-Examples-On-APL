# مثال 979826 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979826-words-evlen-tail-desc.apl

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
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the kayak winter"), ["inter"], "حالة 2")
تأكد_يساوي(ف("cloud tree apple jumps winter lazy"), ["ree", "inter", "azy"], "حالة 3")
تأكد_يساوي(ف("radar market winter garden moon river item"), ["tem", "oon", "inter", "arket", "arden"], "حالة 4")
تأكد_يساوي(ف("yellow silver orange code item apple yellow orange data"), ["tem", "range", "range", "ode", "ilver", "ellow", "ellow", "ata"], "حالة 5")
