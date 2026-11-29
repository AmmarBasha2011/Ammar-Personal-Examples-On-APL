# مثال 979172 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق حروف الكلمة مرتبة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter long, map sortw, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979172-words-long-sortw-last.apl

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
    لو طول(w) > 4:
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("loop"), "", "حالة 2")
تأكد_يساوي(ف("eye code quick night window stone"), "enost", "حالة 3")
تأكد_يساوي(ف("eye market cloud fox bridge market jumps"), "jmpsu", "حالة 4")
تأكد_يساوي(ف("data night garden silver rocket list window market winter"), "einrtw", "حالة 5")
