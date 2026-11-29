# مثال 453723 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter early, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453723-words-early-twice-desc.apl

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
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone loop"), ["looploop"], "حالة 2")
تأكد_يساوي(ف("fox lazy level star code dog"), ["levellevel", "lazylazy", "foxfox", "dogdog", "codecode"], "حالة 3")
تأكد_يساوي(ف("ocean level the tent purple"), ["levellevel"], "حالة 4")
تأكد_يساوي(ف("star banana jumps banana item market light banana item"), ["lightlight", "jumpsjumps", "itemitem", "itemitem", "bananabanana", "bananabanana", "bananabanana"], "حالة 5")
