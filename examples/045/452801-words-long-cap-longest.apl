# مثال 452801 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق الحرف الأول كبير، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter long, map cap, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452801-words-long-cap-longest.apl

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
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil data"), "Pencil", "حالة 2")
تأكد_يساوي(ف("noon ocean radar ocean light window"), "Window", "حالة 3")
تأكد_يساوي(ف("summer garden stone radar jumps data kayak banana"), "Summer", "حالة 4")
تأكد_يساوي(ف("garden garden purple tent over forest radar brown"), "Garden", "حالة 5")
