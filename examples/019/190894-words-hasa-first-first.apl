# مثال 190894 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter hasa, map first, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190894-words-hasa-first-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar light"), "r", "حالة 2")
تأكد_يساوي(ف("eye loop eye market jumps cloud"), "m", "حالة 3")
تأكد_يساوي(ف("level silver over pencil code market item bridge"), "m", "حالة 4")
تأكد_يساوي(ف("item tent level summer window garden code planet"), "g", "حالة 5")
