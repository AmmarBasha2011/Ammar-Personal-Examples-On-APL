# مثال 453703 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرفين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453703-words-early-two-sorted.apl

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
تأكد_يساوي(ف("data lazy"), ["da", "la"], "حالة 2")
تأكد_يساوي(ف("garden summer winter river"), ["ga"], "حالة 3")
تأكد_يساوي(ف("lazy forest market tent pencil loop item tree"), ["fo", "it", "la", "lo"], "حالة 4")
تأكد_يساوي(ف("cloud purple fox kayak brown the loop pencil"), ["br", "cl", "fo", "ka", "lo"], "حالة 5")
