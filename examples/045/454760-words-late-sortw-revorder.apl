# مثال 454760 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454760-words-late-sortw-revorder.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("ocean"), ["aceno"], "حالة 2")
تأكد_يساوي(ف("dog forest star apple item star"), ["arst", "arst"], "حالة 3")
تأكد_يساوي(ف("night level brown code item ocean river the"), ["eht", "eirrv", "aceno", "ghint"], "حالة 4")
تأكد_يساوي(ف("pencil quick tree silver cloud moon"), ["mnoo", "eilrsv", "eert", "cikqu", "ceilnp"], "حالة 5")
