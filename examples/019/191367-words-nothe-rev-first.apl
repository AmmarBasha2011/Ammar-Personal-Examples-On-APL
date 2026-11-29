# مثال 191367 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191367-words-nothe-rev-first.apl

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
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter market cloud"), "retniw", "حالة 2")
تأكد_يساوي(ف("purple data fox bridge"), "elprup", "حالة 3")
تأكد_يساوي(ف("level pencil level lazy river the purple"), "level", "حالة 4")
تأكد_يساوي(ف("apple night moon the kayak apple garden kayak the"), "elppa", "حالة 5")
