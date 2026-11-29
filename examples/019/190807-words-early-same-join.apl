# مثال 190807 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter early, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190807-words-early-same-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter level level"), "level level", "حالة 2")
تأكد_يساوي(ف("apple bridge market level river ocean"), "apple bridge level", "حالة 3")
تأكد_يساوي(ف("the rocket ocean orange item eye"), "item eye", "حالة 4")
تأكد_يساوي(ف("river the level dog loop pencil jumps garden"), "level dog loop jumps garden", "حالة 5")
