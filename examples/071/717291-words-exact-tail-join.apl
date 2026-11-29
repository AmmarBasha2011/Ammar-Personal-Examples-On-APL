# مثال 717291 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter exact, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717291-words-exact-tail-join.apl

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
    لو طول(w) == 5:
      r.أضف(w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list river cloud"), "iver loud", "حالة 2")
تأكد_يساوي(ف("tree star bridge lazy quick"), "uick", "حالة 3")
تأكد_يساوي(ف("purple tree river silver fox lazy window"), "iver", "حالة 4")
تأكد_يساوي(ف("pencil tent pencil planet purple light"), "ight", "حالة 5")
