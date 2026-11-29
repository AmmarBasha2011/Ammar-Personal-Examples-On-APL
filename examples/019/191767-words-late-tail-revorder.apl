# مثال 191767 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191767-words-late-tail-revorder.apl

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
    لو w[0] >= "m":
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon yellow tent"), ["ent", "ellow", "oon"], "حالة 2")
تأكد_يساوي(ف("noon river purple river purple winter"), ["inter", "urple", "iver", "urple", "iver", "oon"], "حالة 3")
تأكد_يساوي(ف("lazy moon river winter dog eye silver silver"), ["ilver", "ilver", "inter", "iver", "oon"], "حالة 4")
تأكد_يساوي(ف("pencil dog window code garden moon silver tree"), ["ree", "ilver", "oon", "indow", "encil"], "حالة 5")
