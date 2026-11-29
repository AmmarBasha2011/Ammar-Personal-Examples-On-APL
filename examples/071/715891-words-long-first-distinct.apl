# مثال 715891 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter long, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715891-words-long-first-distinct.apl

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
      r.أضف(w[0])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("tent forest noon"), 3, "حالة 2")
تأكد_يساوي(ف("forest orange ocean kayak summer"), 4, "حالة 3")
تأكد_يساوي(ف("star kayak forest radar kayak stone item"), 5, "حالة 4")
تأكد_يساوي(ف("lazy loop rocket star over dog stone fox eye"), 4, "حالة 5")
