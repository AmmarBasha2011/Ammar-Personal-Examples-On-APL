# مثال 716594 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter evlen, map sortw, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716594-words-evlen-sortw-distinct.apl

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
    لو طول(w) % 2 == 0:
      r.أضف("".ضم(sorted(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("data"), 1, "حالة 2")
تأكد_يساوي(ف("noon the apple item level quick"), 2, "حالة 3")
تأكد_يساوي(ف("over orange night fox winter winter winter"), 3, "حالة 4")
تأكد_يساوي(ف("tent the loop list silver purple kayak the light"), 5, "حالة 5")
