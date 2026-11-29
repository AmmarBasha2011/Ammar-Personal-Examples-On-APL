# مثال 454542 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter hasoo, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454542-words-hasoo-first-distinct.apl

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
تأكد_يساوي(ف("tree"), 1, "حالة 2")
تأكد_يساوي(ف("window apple level noon apple brown"), 2, "حالة 3")
تأكد_يساوي(ف("kayak the jumps yellow ocean"), 1, "حالة 4")
تأكد_يساوي(ف("fox kayak loop winter forest moon ocean summer purple"), 3, "حالة 5")
