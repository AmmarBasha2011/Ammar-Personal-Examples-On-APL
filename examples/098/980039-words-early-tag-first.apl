# مثال 980039 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف مع الطول، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter early, map tag, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980039-words-early-tag-first.apl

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
    لو w[0] < "m":
      r.أضف(w[0] + str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange jumps"), "j5", "حالة 2")
تأكد_يساوي(ف("rocket pencil cloud item winter"), "c5", "حالة 3")
تأكد_يساوي(ف("purple over fox bridge radar window rocket"), "f3", "حالة 4")
تأكد_يساوي(ف("the apple silver apple lazy kayak silver garden over"), "a5", "حالة 5")
