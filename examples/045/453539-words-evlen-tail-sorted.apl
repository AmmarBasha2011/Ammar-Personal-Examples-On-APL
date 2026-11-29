# مثال 453539 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453539-words-evlen-tail-sorted.apl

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
تأكد_يساوي(ف("quick bridge item"), ["ridge", "tem"], "حالة 2")
تأكد_يساوي(ف("apple window star level garden summer"), ["arden", "indow", "tar", "ummer"], "حالة 3")
تأكد_يساوي(ف("silver star rocket river market purple orange"), ["arket", "ilver", "ocket", "range", "tar", "urple"], "حالة 4")
تأكد_يساوي(ف("bridge orange banana level banana cloud code noon light"), ["anana", "anana", "ode", "oon", "range", "ridge"], "حالة 5")
