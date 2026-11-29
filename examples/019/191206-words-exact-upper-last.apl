# مثال 191206 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق التحويل لكبير، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter exact, map upper, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191206-words-exact-upper-last.apl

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
    لو طول(w) == 4:
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow"), "", "حالة 2")
تأكد_يساوي(ف("data bridge noon kayak planet lazy"), "LAZY", "حالة 3")
تأكد_يساوي(ف("night kayak winter bridge market fox radar"), "", "حالة 4")
تأكد_يساوي(ف("eye summer yellow radar tree window star star night"), "STAR", "حالة 5")
