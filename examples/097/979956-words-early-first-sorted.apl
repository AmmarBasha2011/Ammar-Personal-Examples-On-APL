# مثال 979956 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979956-words-early-first-sorted.apl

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
      r.أضف(w[0])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden ocean over"), ["g"], "حالة 2")
تأكد_يساوي(ف("yellow moon bridge kayak radar"), ["b", "k"], "حالة 3")
تأكد_يساوي(ف("yellow orange garden the eye garden"), ["e", "g", "g"], "حالة 4")
تأكد_يساوي(ف("list moon purple market list tree eye"), ["e", "l", "l"], "حالة 5")
