# مثال 716454 — جملة: ناخد الكلمات المتماثلة، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter pal, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716454-words-pal-same-join.apl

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
      r.أضف(w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("kayak code orange"), "kayak", "حالة 2")
تأكد_يساوي(ف("orange tent cloud summer loop river"), "", "حالة 3")
تأكد_يساوي(ف("brown bridge garden dog tree lazy the kayak"), "kayak", "حالة 4")
تأكد_يساوي(ف("moon purple noon moon summer item quick"), "noon", "حالة 5")
