# مثال 717683 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter late, map upper, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717683-words-late-upper-shortest.apl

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
    لو w[0] >= "m":
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code winter"), "WINTER", "حالة 2")
تأكد_يساوي(ف("brown window silver data window star"), "STAR", "حالة 3")
تأكد_يساوي(ف("market silver stone forest river apple market"), "STONE", "حالة 4")
تأكد_يساوي(ف("moon the silver kayak ocean forest"), "THE", "حالة 5")
