# مثال 453429 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع العدد (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453429-words-evlen-upper-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("night jumps ocean"), 0, "حالة 2")
تأكد_يساوي(ف("eye data brown kayak"), 1, "حالة 3")
تأكد_يساوي(ف("ocean banana list brown river loop the jumps"), 3, "حالة 4")
تأكد_يساوي(ف("forest brown river orange tent radar planet quick"), 4, "حالة 5")
