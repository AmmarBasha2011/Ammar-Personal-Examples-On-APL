# مثال 979171 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979171-words-long-sortw-revorder.apl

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
    لو طول(w) > 5:
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog"), [], "حالة 2")
تأكد_يساوي(ف("rocket moon quick market over apple"), ["aekmrt", "cekort"], "حالة 3")
تأكد_يساوي(ف("forest bridge item loop jumps garden star"), ["adegnr", "bdegir", "eforst"], "حالة 4")
تأكد_يساوي(ف("loop bridge rocket eye eye purple"), ["elppru", "cekort", "bdegir"], "حالة 5")
