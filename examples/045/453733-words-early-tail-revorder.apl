# مثال 453733 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453733-words-early-tail-revorder.apl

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
    لو w[0] < "m":
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana"), ["anana"], "حالة 2")
تأكد_يساوي(ف("river quick noon light banana tree"), ["anana", "ight"], "حالة 3")
تأكد_يساوي(ف("yellow radar apple noon data code"), ["ode", "ata", "pple"], "حالة 4")
تأكد_يساوي(ف("star the eye level garden moon"), ["arden", "evel", "ye"], "حالة 5")
