# مثال 980453 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق التحويل لكبير، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter exact, map upper, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980453-words-exact-upper-distinct.apl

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
    لو طول(w) == 6:
      r.أضف(w.علوي())
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("noon banana"), 1, "حالة 2")
تأكد_يساوي(ف("cloud window level cloud"), 1, "حالة 3")
تأكد_يساوي(ف("radar garden moon rocket river night rocket jumps"), 2, "حالة 4")
تأكد_يساوي(ف("cloud light window planet pencil list market eye market"), 4, "حالة 5")
