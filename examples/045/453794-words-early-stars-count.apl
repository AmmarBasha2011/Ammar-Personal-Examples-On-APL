# مثال 453794 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع العدد (نسخة بقيم مختلفة)
# words filter early, map stars, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453794-words-early-stars-count.apl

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
      r.أضف("*" + w + "*")
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("light"), 1, "حالة 2")
تأكد_يساوي(ف("ocean purple river banana stone"), 1, "حالة 3")
تأكد_يساوي(ف("data window tree window silver dog brown noon"), 3, "حالة 4")
تأكد_يساوي(ف("planet stone the the noon summer level lazy"), 2, "حالة 5")
