# مثال 979957 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter early, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979957-words-early-first-distinct.apl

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
      r.أضف(w[0])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("quick"), 0, "حالة 2")
تأكد_يساوي(ف("ocean light data purple"), 2, "حالة 3")
تأكد_يساوي(ف("apple window level kayak pencil item"), 4, "حالة 4")
تأكد_يساوي(ف("river tree purple loop banana banana winter eye noon"), 3, "حالة 5")
