# مثال 980623 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980623-words-nothe-rev-last.apl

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
    لو w != "the":
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the fox light"), "thgil", "حالة 2")
تأكد_يساوي(ف("kayak noon purple eye"), "eye", "حالة 3")
تأكد_يساوي(ف("list kayak winter banana noon fox loop"), "pool", "حالة 4")
تأكد_يساوي(ف("the ocean data rocket moon quick forest code lazy"), "yzal", "حالة 5")
