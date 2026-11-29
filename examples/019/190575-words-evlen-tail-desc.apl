# مثال 190575 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190575-words-evlen-tail-desc.apl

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
تأكد_يساوي(ف("window"), ["indow"], "حالة 2")
تأكد_يساوي(ف("moon kayak yellow item planet"), ["tem", "oon", "lanet", "ellow"], "حالة 3")
تأكد_يساوي(ف("item tree pencil cloud brown tree bridge"), ["tem", "ridge", "ree", "ree", "encil"], "حالة 4")
تأكد_يساوي(ف("silver dog tree cloud noon silver"), ["ree", "oon", "ilver", "ilver"], "حالة 5")
