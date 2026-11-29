# مثال 190706 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter early, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190706-words-early-first-distinct.apl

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
      r.أضف(w[0])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("radar brown fox"), 2, "حالة 2")
تأكد_يساوي(ف("cloud dog star garden pencil data"), 3, "حالة 3")
تأكد_يساوي(ف("forest dog noon the winter brown orange"), 3, "حالة 4")
تأكد_يساوي(ف("stone night tree eye summer light brown code"), 4, "حالة 5")
