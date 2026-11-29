# مثال 980008 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بدون أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter early, map tail, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980008-words-early-tail-distinct.apl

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
      r.أضف(w[1:])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("noon winter rocket"), 0, "حالة 2")
تأكد_يساوي(ف("pencil tent tent cloud"), 1, "حالة 3")
تأكد_يساوي(ف("fox kayak fox planet cloud data over market"), 4, "حالة 4")
تأكد_يساوي(ف("pencil stone pencil code yellow fox silver light brown"), 4, "حالة 5")
