# مثال 980024 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980024-words-early-sortw-revorder.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market apple radar"), ["aelpp"], "حالة 2")
تأكد_يساوي(ف("cloud fox level radar night stone"), ["eellv", "fox", "cdlou"], "حالة 3")
تأكد_يساوي(ف("quick silver garden level over river over"), ["eellv", "adegnr"], "حالة 4")
تأكد_يساوي(ف("yellow brown yellow forest silver silver silver apple jumps"), ["jmpsu", "aelpp", "eforst", "bnorw"], "حالة 5")
