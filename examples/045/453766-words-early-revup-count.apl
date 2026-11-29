# مثال 453766 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق العكس بحروف كبيرة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter early, map revup, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453766-words-early-revup-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("planet list"), 1, "حالة 2")
تأكد_يساوي(ف("star summer night moon silver"), 0, "حالة 3")
تأكد_يساوي(ف("night market radar kayak quick bridge tent brown"), 3, "حالة 4")
تأكد_يساوي(ف("brown rocket rocket lazy eye light eye star"), 5, "حالة 5")
