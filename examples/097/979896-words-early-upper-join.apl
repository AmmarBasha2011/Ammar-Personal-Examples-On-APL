# مثال 979896 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter early, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979896-words-early-upper-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("loop"), "LOOP", "حالة 2")
تأكد_يساوي(ف("quick forest window eye"), "FOREST EYE", "حالة 3")
تأكد_يساوي(ف("pencil garden pencil over window eye"), "GARDEN EYE", "حالة 4")
تأكد_يساوي(ف("purple radar moon brown radar market"), "BROWN", "حالة 5")
