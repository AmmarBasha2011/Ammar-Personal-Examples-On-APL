# مثال 191309 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter exact, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191309-words-exact-revup-revorder.apl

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
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light star"), ["THGIL"], "حالة 2")
تأكد_يساوي(ف("star kayak rocket radar fox cloud"), ["DUOLC", "RADAR", "KAYAK"], "حالة 3")
تأكد_يساوي(ف("winter tent pencil summer tree purple planet"), [], "حالة 4")
تأكد_يساوي(ف("forest radar the brown yellow kayak pencil level silver"), ["LEVEL", "KAYAK", "NWORB", "RADAR"], "حالة 5")
