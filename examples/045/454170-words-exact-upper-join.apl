# مثال 454170 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter exact, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454170-words-exact-upper-join.apl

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
      r.أضف(w.علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden forest market"), "", "حالة 2")
تأكد_يساوي(ف("loop loop fox kayak brown item"), "KAYAK BROWN", "حالة 3")
تأكد_يساوي(ف("noon eye code eye winter river garden"), "RIVER", "حالة 4")
تأكد_يساوي(ف("apple brown quick noon quick yellow fox"), "APPLE BROWN QUICK QUICK", "حالة 5")
