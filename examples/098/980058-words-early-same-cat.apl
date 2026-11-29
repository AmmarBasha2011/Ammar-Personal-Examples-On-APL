# مثال 980058 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة كما هي، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter early, map same, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980058-words-early-same-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tent"), "", "حالة 2")
تأكد_يساوي(ف("item radar kayak jumps"), "itemkayakjumps", "حالة 3")
تأكد_يساوي(ف("moon lazy the apple apple"), "lazyappleapple", "حالة 4")
تأكد_يساوي(ف("lazy purple fox star light purple summer fox"), "lazyfoxlightfox", "حالة 5")
