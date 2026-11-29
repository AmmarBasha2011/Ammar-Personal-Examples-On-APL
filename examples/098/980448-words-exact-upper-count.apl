# مثال 980448 — جملة: ناخد الكلمات اللي طولها 3 بالظبط، نطبّق التحويل لكبير، ونطلع العدد (نسخة بقيم مختلفة)
# words filter exact, map upper, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980448-words-exact-upper-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("river"), 0, "حالة 2")
تأكد_يساوي(ف("fox night loop fox quick"), 2, "حالة 3")
تأكد_يساوي(ف("pencil rocket fox noon silver forest window banana"), 1, "حالة 4")
تأكد_يساوي(ف("light summer moon cloud jumps tree winter planet market"), 0, "حالة 5")
