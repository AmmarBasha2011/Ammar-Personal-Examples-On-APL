# مثال 980542 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter exact, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980542-words-exact-sortw-revorder.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("river"), [], "حالة 2")
تأكد_يساوي(ف("planet winter planet tree"), ["aelnpt", "einrtw", "aelnpt"], "حالة 3")
تأكد_يساوي(ف("pencil forest winter lazy star the data the"), ["einrtw", "eforst", "ceilnp"], "حالة 4")
تأكد_يساوي(ف("light the planet river purple stone tent quick"), ["elppru", "aelnpt"], "حالة 5")
