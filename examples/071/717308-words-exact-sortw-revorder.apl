# مثال 717308 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter exact, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717308-words-exact-sortw-revorder.apl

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
تأكد_يساوي(ف("dog over kayak"), [], "حالة 2")
تأكد_يساوي(ف("garden night the brown winter garden"), ["adegnr", "einrtw", "adegnr"], "حالة 3")
تأكد_يساوي(ف("bridge item rocket code river"), ["cekort", "bdegir"], "حالة 4")
تأكد_يساوي(ف("brown market market jumps cloud tree purple code"), ["elppru", "aekmrt", "aekmrt"], "حالة 5")
