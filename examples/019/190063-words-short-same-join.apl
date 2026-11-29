# مثال 190063 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter short, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190063-words-short-same-join.apl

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
    لو طول(w) < 6:
      r.أضف(w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown star"), "brown star", "حالة 2")
تأكد_يساوي(ف("orange tent item cloud"), "tent item cloud", "حالة 3")
تأكد_يساوي(ف("quick rocket item pencil list banana ocean pencil"), "quick item list ocean", "حالة 4")
تأكد_يساوي(ف("silver orange kayak eye cloud tree winter yellow loop"), "kayak eye cloud tree loop", "حالة 5")
