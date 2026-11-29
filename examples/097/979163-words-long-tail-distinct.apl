# مثال 979163 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الكلمة بدون أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter long, map tail, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979163-words-long-tail-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("orange purple"), 2, "حالة 2")
تأكد_يساوي(ف("yellow star star bridge lazy"), 4, "حالة 3")
تأكد_يساوي(ف("winter ocean ocean list river window banana"), 6, "حالة 4")
تأكد_يساوي(ف("river market orange river noon noon window"), 5, "حالة 5")
