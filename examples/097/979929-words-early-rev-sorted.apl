# مثال 979929 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979929-words-early-rev-sorted.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon banana level"), ["ananab", "level"], "حالة 2")
تأكد_يساوي(ف("yellow radar loop ocean code"), ["edoc", "pool"], "حالة 3")
تأكد_يساوي(ف("quick apple window star market"), ["elppa"], "حالة 4")
تأكد_يساوي(ف("apple silver forest loop silver dog light summer"), ["elppa", "god", "pool", "thgil", "tserof"], "حالة 5")
