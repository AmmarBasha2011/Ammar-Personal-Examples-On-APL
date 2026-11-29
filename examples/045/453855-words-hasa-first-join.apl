# مثال 453855 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter hasa, map first, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453855-words-hasa-first-join.apl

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
    لو "a" في w:
      r.أضف(w[0])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("stone ocean"), "o", "حالة 2")
تأكد_يساوي(ف("dog stone night summer purple"), "", "حالة 3")
تأكد_يساوي(ف("river ocean yellow summer river item window brown"), "o", "حالة 4")
تأكد_يساوي(ف("level apple moon garden silver cloud purple radar forest"), "a g r", "حالة 5")
