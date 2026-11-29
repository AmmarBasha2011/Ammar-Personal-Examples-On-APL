# مثال 979993 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979993-words-early-twice-sorted.apl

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
تأكد_يساوي(ف("banana market stone"), ["bananabanana"], "حالة 2")
تأكد_يساوي(ف("winter the purple moon banana"), ["bananabanana"], "حالة 3")
تأكد_يساوي(ف("orange purple level window code"), ["codecode", "levellevel"], "حالة 4")
تأكد_يساوي(ف("fox loop ocean forest river tree summer"), ["forestforest", "foxfox", "looploop"], "حالة 5")
