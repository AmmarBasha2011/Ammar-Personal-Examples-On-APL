# مثال 979848 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف مع الطول، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter evlen, map tag, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979848-words-evlen-tag-distinct.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("planet kayak"), 1, "حالة 2")
تأكد_يساوي(ف("kayak fox tent ocean"), 1, "حالة 3")
تأكد_يساوي(ف("star planet tent list bridge quick purple"), 5, "حالة 4")
تأكد_يساوي(ف("garden river eye bridge loop noon loop over garden"), 5, "حالة 5")
