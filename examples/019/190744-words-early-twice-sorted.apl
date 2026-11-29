# مثال 190744 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190744-words-early-twice-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown"), ["brownbrown"], "حالة 2")
تأكد_يساوي(ف("garden quick bridge eye"), ["bridgebridge", "eyeeye", "gardengarden"], "حالة 3")
تأكد_يساوي(ف("tent pencil list lazy brown"), ["brownbrown", "lazylazy", "listlist"], "حالة 4")
تأكد_يساوي(ف("market moon fox over moon the kayak tent loop"), ["foxfox", "kayakkayak", "looploop"], "حالة 5")
