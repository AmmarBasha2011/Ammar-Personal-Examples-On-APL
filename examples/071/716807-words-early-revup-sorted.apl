# مثال 716807 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716807-words-early-revup-sorted.apl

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
تأكد_يساوي(ف("loop lazy apple"), ["ELPPA", "POOL", "YZAL"], "حالة 2")
تأكد_يساوي(ف("river cloud star garden orange planet"), ["DUOLC", "NEDRAG"], "حالة 3")
تأكد_يساوي(ف("star loop window orange pencil"), ["POOL"], "حالة 4")
تأكد_يساوي(ف("lazy apple the market the yellow"), ["ELPPA", "YZAL"], "حالة 5")
