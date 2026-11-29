# مثال 716757 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716757-words-early-twice-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night"), [], "حالة 2")
تأكد_يساوي(ف("tent tent list dog quick"), ["dogdog", "listlist"], "حالة 3")
تأكد_يساوي(ف("code night garden dog radar ocean"), ["dogdog", "gardengarden", "codecode"], "حالة 4")
تأكد_يساوي(ف("yellow data the over cloud eye kayak"), ["kayakkayak", "eyeeye", "cloudcloud", "datadata"], "حالة 5")
