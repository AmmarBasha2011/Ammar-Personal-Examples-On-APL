# مثال 979819 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979819-words-evlen-tail-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree over the"), ["ree", "ver"], "حالة 2")
تأكد_يساوي(ف("kayak moon orange planet"), ["lanet", "oon", "range"], "حالة 3")
تأكد_يساوي(ف("lazy window brown light winter banana summer"), ["anana", "azy", "indow", "inter", "ummer"], "حالة 4")
تأكد_يساوي(ف("yellow radar rocket silver yellow banana window list"), ["anana", "ellow", "ellow", "ilver", "indow", "ist", "ocket"], "حالة 5")
