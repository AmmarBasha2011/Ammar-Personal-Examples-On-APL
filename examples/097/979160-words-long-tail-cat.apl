# مثال 979160 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الكلمة بدون أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter long, map tail, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979160-words-long-tail-cat.apl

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
    لو طول(w) > 3:
      r.أضف(w[1:])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy"), "azy", "حالة 2")
تأكد_يساوي(ف("quick jumps summer planet river river"), "uickumpsummerlanetiveriver", "حالة 3")
تأكد_يساوي(ف("tree summer loop fox jumps data orange list"), "reeummeroopumpsatarangeist", "حالة 4")
تأكد_يساوي(ف("tent star cloud banana winter radar orange item"), "enttarloudananainteradarrangetem", "حالة 5")
