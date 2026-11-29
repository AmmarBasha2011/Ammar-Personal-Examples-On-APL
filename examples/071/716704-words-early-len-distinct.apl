# مثال 716704 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق طول الكلمة كنص، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter early, map len, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716704-words-early-len-distinct.apl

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
      r.أضف(str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("bridge rocket over"), 1, "حالة 2")
تأكد_يساوي(ف("tree eye brown kayak river loop"), 3, "حالة 3")
تأكد_يساوي(ف("apple item item quick the apple"), 2, "حالة 4")
تأكد_يساوي(ف("code market light brown brown level winter bridge river"), 3, "حالة 5")
