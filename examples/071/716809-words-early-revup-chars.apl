# مثال 716809 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق العكس بحروف كبيرة، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter early, map revup, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716809-words-early-revup-chars.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("banana"), 6, "حالة 2")
تأكد_يساوي(ف("pencil banana quick light market rocket"), 11, "حالة 3")
تأكد_يساوي(ف("star orange summer level ocean winter garden moon"), 11, "حالة 4")
تأكد_يساوي(ف("item silver cloud loop the bridge the"), 19, "حالة 5")
