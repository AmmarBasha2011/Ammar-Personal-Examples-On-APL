# مثال 717485 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717485-words-nothe-sortw-first.apl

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
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter"), "einrtw", "حالة 2")
تأكد_يساوي(ف("ocean fox purple radar pencil market"), "aceno", "حالة 3")
تأكد_يساوي(ف("summer noon stone bridge light orange"), "emmrsu", "حالة 4")
تأكد_يساوي(ف("loop river star kayak kayak bridge"), "loop", "حالة 5")
