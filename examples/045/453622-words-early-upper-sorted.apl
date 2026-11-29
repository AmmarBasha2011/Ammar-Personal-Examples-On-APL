# مثال 453622 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453622-words-early-upper-sorted.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree ocean silver"), [], "حالة 2")
تأكد_يساوي(ف("radar orange item jumps pencil"), ["ITEM", "JUMPS"], "حالة 3")
تأكد_يساوي(ف("moon radar pencil stone jumps"), ["JUMPS"], "حالة 4")
تأكد_يساوي(ف("summer planet code tent item eye level"), ["CODE", "EYE", "ITEM", "LEVEL"], "حالة 5")
