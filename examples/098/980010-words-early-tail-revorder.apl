# مثال 980010 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980010-words-early-tail-revorder.apl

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
تأكد_يساوي(ف("window garden over"), ["arden"], "حالة 2")
تأكد_يساوي(ف("window pencil kayak level level stone"), ["evel", "evel", "ayak"], "حالة 3")
تأكد_يساوي(ف("ocean planet cloud list list"), ["ist", "ist", "loud"], "حالة 4")
تأكد_يساوي(ف("kayak summer banana pencil garden dog purple"), ["og", "arden", "anana", "ayak"], "حالة 5")
