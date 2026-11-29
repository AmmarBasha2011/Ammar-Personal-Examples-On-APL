# مثال 716489 — جملة: ناخد الكلمات طولها زوجي، نطبّق الحرف الأول كبير، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter evlen, map cap, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716489-words-evlen-cap-distinct.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("market bridge"), 2, "حالة 2")
تأكد_يساوي(ف("jumps code winter loop star"), 4, "حالة 3")
تأكد_يساوي(ف("cloud banana ocean dog moon noon"), 3, "حالة 4")
تأكد_يساوي(ف("over rocket planet orange yellow code fox winter level"), 7, "حالة 5")
