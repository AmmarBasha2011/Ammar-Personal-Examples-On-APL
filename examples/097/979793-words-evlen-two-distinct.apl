# مثال 979793 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter evlen, map two, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979793-words-evlen-two-distinct.apl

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
      r.أضف(w[:2])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("data list the"), 2, "حالة 2")
تأكد_يساوي(ف("silver star garden bridge ocean"), 4, "حالة 3")
تأكد_يساوي(ف("planet rocket yellow item kayak fox summer"), 5, "حالة 4")
تأكد_يساوي(ف("river tent banana planet stone tree fox dog planet"), 4, "حالة 5")
