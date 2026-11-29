# مثال 717582 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter hasoo, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717582-words-hasoo-first-distinct.apl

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
    لو any([w[i] == w[i + 1] لكل i في range(طول(w) - 1)]):
      r.أضف(w[0])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("the fox the"), 0, "حالة 2")
تأكد_يساوي(ف("cloud yellow winter item silver"), 1, "حالة 3")
تأكد_يساوي(ف("level garden tent river cloud data"), 0, "حالة 4")
تأكد_يساوي(ف("winter winter yellow summer code apple bridge"), 3, "حالة 5")
