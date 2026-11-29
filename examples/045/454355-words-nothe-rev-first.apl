# مثال 454355 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454355-words-nothe-rev-first.apl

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
تأكد_يساوي(ف("orange winter"), "egnaro", "حالة 2")
تأكد_يساوي(ف("over brown jumps jumps tent"), "revo", "حالة 3")
تأكد_يساوي(ف("yellow apple purple code tent loop jumps"), "wolley", "حالة 4")
تأكد_يساوي(ف("list loop tree item banana bridge lazy"), "tsil", "حالة 5")
