# مثال 980057 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة كما هي، ونطلع العدد (نسخة بقيم مختلفة)
# words filter early, map same, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980057-words-early-same-count.apl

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
      r.أضف(w)
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("window"), 0, "حالة 2")
تأكد_يساوي(ف("tree apple apple over"), 2, "حالة 3")
تأكد_يساوي(ف("rocket bridge winter noon radar tent orange"), 1, "حالة 4")
تأكد_يساوي(ف("market winter light garden quick brown yellow apple"), 4, "حالة 5")
