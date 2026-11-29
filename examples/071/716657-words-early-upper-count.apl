# مثال 716657 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع العدد (نسخة بقيم مختلفة)
# words filter early, map upper, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716657-words-early-upper-count.apl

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
      r.أضف(w.علوي())
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("banana quick planet"), 1, "حالة 2")
تأكد_يساوي(ف("jumps the ocean river garden silver"), 2, "حالة 3")
تأكد_يساوي(ف("bridge radar planet banana yellow list apple dog"), 5, "حالة 4")
تأكد_يساوي(ف("pencil code silver forest banana quick lazy"), 4, "حالة 5")
