# مثال 454177 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق التحويل لكبير، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter exact, map upper, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454177-words-exact-upper-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market"), "MARKET", "حالة 2")
تأكد_يساوي(ف("orange river noon quick"), "ORANGE", "حالة 3")
تأكد_يساوي(ف("pencil bridge brown brown tent star"), "PENCIL", "حالة 4")
تأكد_يساوي(ف("garden eye jumps pencil tree bridge summer light"), "GARDEN", "حالة 5")
