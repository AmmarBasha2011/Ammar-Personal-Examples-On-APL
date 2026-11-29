# مثال 980543 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق حروف الكلمة مرتبة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter exact, map sortw, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980543-words-exact-sortw-first.apl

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
    لو طول(w) == 4:
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver"), "", "حالة 2")
تأكد_يساوي(ف("bridge stone night planet data"), "aadt", "حالة 3")
تأكد_يساوي(ف("winter banana quick data silver orange list apple"), "aadt", "حالة 4")
تأكد_يساوي(ف("tree data cloud star night star star garden river"), "eert", "حالة 5")
