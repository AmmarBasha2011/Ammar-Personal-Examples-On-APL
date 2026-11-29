# مثال 190468 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190468-words-evlen-upper-last.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy level list"), "LIST", "حالة 2")
تأكد_يساوي(ف("tent the winter river fox"), "WINTER", "حالة 3")
تأكد_يساوي(ف("data noon window forest data item over"), "OVER", "حالة 4")
تأكد_يساوي(ف("jumps pencil garden jumps pencil the orange"), "ORANGE", "حالة 5")
