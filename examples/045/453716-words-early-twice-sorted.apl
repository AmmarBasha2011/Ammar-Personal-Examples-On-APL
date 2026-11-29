# مثال 453716 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453716-words-early-twice-sorted.apl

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
تأكد_يساوي(ف("tent light"), ["lightlight"], "حالة 2")
تأكد_يساوي(ف("the kayak tent yellow winter window"), ["kayakkayak"], "حالة 3")
تأكد_يساوي(ف("item lazy list silver apple"), ["appleapple", "itemitem", "lazylazy", "listlist"], "حالة 4")
تأكد_يساوي(ف("code garden jumps winter summer ocean ocean"), ["codecode", "gardengarden", "jumpsjumps"], "حالة 5")
