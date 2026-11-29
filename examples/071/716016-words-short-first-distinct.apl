# مثال 716016 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter short, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716016-words-short-first-distinct.apl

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
    لو طول(w) < 6:
      r.أضف(w[0])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("summer tent silver"), 1, "حالة 2")
تأكد_يساوي(ف("rocket fox light light garden"), 2, "حالة 3")
تأكد_يساوي(ف("orange yellow forest noon ocean winter quick"), 3, "حالة 4")
تأكد_يساوي(ف("stone over over lazy noon winter"), 4, "حالة 5")
