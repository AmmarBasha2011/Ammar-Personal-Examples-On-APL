# مثال 716052 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter short, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716052-words-short-tail-revorder.apl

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
    لو طول(w) < 6:
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("silver dog window"), ["og"], "حالة 2")
تأكد_يساوي(ف("bridge market ocean summer"), ["cean"], "حالة 3")
تأكد_يساوي(ف("loop night window dog forest star"), ["tar", "og", "ight", "oop"], "حالة 4")
تأكد_يساوي(ف("over star star tree code dog river silver"), ["iver", "og", "ode", "ree", "tar", "tar", "ver"], "حالة 5")
