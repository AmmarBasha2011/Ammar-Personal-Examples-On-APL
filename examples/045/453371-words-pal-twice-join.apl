# مثال 453371 — جملة: ناخد الكلمات المتماثلة، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter pal, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453371-words-pal-twice-join.apl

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
    لو w == w[::-1]:
      r.أضف(w + w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud eye"), "eyeeye", "حالة 2")
تأكد_يساوي(ف("tree winter radar item garden banana"), "radarradar", "حالة 3")
تأكد_يساوي(ف("orange river eye tent orange"), "eyeeye", "حالة 4")
تأكد_يساوي(ف("forest jumps rocket code winter the over code item"), "", "حالة 5")
