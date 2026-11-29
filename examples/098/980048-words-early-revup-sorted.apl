# مثال 980048 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980048-words-early-revup-sorted.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market cloud"), ["DUOLC"], "حالة 2")
تأكد_يساوي(ف("tent silver the market"), [], "حالة 3")
تأكد_يساوي(ف("silver cloud cloud data orange fox"), ["ATAD", "DUOLC", "DUOLC", "XOF"], "حالة 4")
تأكد_يساوي(ف("yellow eye apple pencil stone fox pencil"), ["ELPPA", "EYE", "XOF"], "حالة 5")
