# مثال 454396 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454396-words-nothe-last-last.apl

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
    لو w != "the":
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item light the"), "t", "حالة 2")
تأكد_يساوي(ف("tree summer over orange star eye"), "e", "حالة 3")
تأكد_يساوي(ف("lazy tree stone level kayak planet the ocean"), "n", "حالة 4")
تأكد_يساوي(ف("light bridge planet banana kayak over market banana code"), "e", "حالة 5")
