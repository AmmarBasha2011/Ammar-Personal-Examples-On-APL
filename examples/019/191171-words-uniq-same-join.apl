# مثال 191171 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191171-words-uniq-same-join.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("stone brown loop"), "stone brown", "حالة 2")
تأكد_يساوي(ف("over lazy bridge bridge lazy"), "over lazy bridge bridge lazy", "حالة 3")
تأكد_يساوي(ف("tent winter tree radar quick apple tree"), "winter quick", "حالة 4")
تأكد_يساوي(ف("item jumps yellow radar kayak noon over dog"), "item jumps over dog", "حالة 5")
