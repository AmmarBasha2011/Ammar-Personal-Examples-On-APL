# مثال 717256 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق أول حرف، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter exact, map first, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717256-words-exact-first-chars.apl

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
      r.أضف(w[0])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("noon kayak data"), 1, "حالة 2")
تأكد_يساوي(ف("garden item tree radar"), 1, "حالة 3")
تأكد_يساوي(ف("tent jumps winter forest jumps river brown market"), 4, "حالة 4")
تأكد_يساوي(ف("lazy eye window eye cloud data lazy forest brown"), 2, "حالة 5")
