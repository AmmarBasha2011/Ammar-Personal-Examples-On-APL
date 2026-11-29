# مثال 190731 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرفين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190731-words-early-two-sorted.apl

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
      r.أضف(w[:2])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud purple"), ["cl"], "حالة 2")
تأكد_يساوي(ف("purple apple lazy orange star code"), ["ap", "co", "la"], "حالة 3")
تأكد_يساوي(ف("forest eye yellow orange the window tent"), ["ey", "fo"], "حالة 4")
تأكد_يساوي(ف("star dog forest jumps summer kayak fox"), ["do", "fo", "fo", "ju", "ka"], "حالة 5")
