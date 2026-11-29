# مثال 454144 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454144-words-uniq-same-join.apl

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
تأكد_يساوي(ف("tent tree over"), "over", "حالة 2")
تأكد_يساوي(ف("moon quick quick tent"), "quick quick", "حالة 3")
تأكد_يساوي(ف("brown summer purple dog level"), "brown dog", "حالة 4")
تأكد_يساوي(ف("loop fox jumps stone forest list code over data"), "fox jumps stone forest list code over", "حالة 5")
