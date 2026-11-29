# مثال 190694 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق طول الكلمة كنص، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter early, map len, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190694-words-early-len-distinct.apl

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
تأكد_يساوي(ف("orange level light"), 1, "حالة 2")
تأكد_يساوي(ف("radar pencil orange fox rocket fox"), 1, "حالة 3")
تأكد_يساوي(ف("loop code level river item"), 2, "حالة 4")
تأكد_يساوي(ف("winter pencil forest over rocket star"), 1, "حالة 5")
