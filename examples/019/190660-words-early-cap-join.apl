# مثال 190660 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter early, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190660-words-early-cap-join.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest purple quick"), "Forest", "حالة 2")
تأكد_يساوي(ف("eye apple tent cloud noon"), "Eye Apple Cloud", "حالة 3")
تأكد_يساوي(ف("stone apple jumps fox kayak lazy loop"), "Apple Jumps Fox Kayak Lazy Loop", "حالة 4")
تأكد_يساوي(ف("star moon planet forest level winter level"), "Forest Level Level", "حالة 5")
