# مثال 453800 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter early, map stars, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453800-words-early-stars-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("data moon summer"), 6, "حالة 2")
تأكد_يساوي(ف("brown rocket kayak fox the"), 19, "حالة 3")
تأكد_يساوي(ف("light jumps planet cloud summer lazy window"), 27, "حالة 4")
تأكد_يساوي(ف("cloud purple code purple window cloud planet garden"), 28, "حالة 5")
