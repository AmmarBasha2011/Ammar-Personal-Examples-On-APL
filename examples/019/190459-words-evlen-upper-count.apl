# مثال 190459 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع العدد (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190459-words-evlen-upper-count.apl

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
تأكد_يساوي(ف("river lazy river"), 1, "حالة 2")
تأكد_يساوي(ف("orange dog fox forest market tent"), 4, "حالة 3")
تأكد_يساوي(ف("forest eye planet moon light list item stone"), 5, "حالة 4")
تأكد_يساوي(ف("pencil jumps noon jumps purple eye data"), 4, "حالة 5")
