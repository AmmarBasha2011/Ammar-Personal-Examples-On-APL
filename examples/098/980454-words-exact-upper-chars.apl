# مثال 980454 — جملة: ناخد الكلمات اللي طولها 3 بالظبط، نطبّق التحويل لكبير، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter exact, map upper, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980454-words-exact-upper-chars.apl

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
    لو طول(w) == 3:
      r.أضف(w.علوي())
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("market forest"), 0, "حالة 2")
تأكد_يساوي(ف("light dog planet the night forest"), 6, "حالة 3")
تأكد_يساوي(ف("fox summer bridge brown over stone"), 3, "حالة 4")
تأكد_يساوي(ف("rocket summer loop garden loop purple purple river quick"), 0, "حالة 5")
