# مثال 979901 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979901-words-early-upper-sorted.apl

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
تأكد_يساوي(ف("loop"), ["LOOP"], "حالة 2")
تأكد_يساوي(ف("apple code data river banana list"), ["APPLE", "BANANA", "CODE", "DATA", "LIST"], "حالة 3")
تأكد_يساوي(ف("bridge purple orange rocket level yellow market light"), ["BRIDGE", "LEVEL", "LIGHT"], "حالة 4")
تأكد_يساوي(ف("light code noon light silver orange"), ["CODE", "LIGHT", "LIGHT"], "حالة 5")
