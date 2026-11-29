# مثال 191299 — جملة: ناخد الكلمات اللي طولها 3 بالظبط، نطبّق أول حرف مع الطول، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter exact, map tag, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191299-words-exact-tag-distinct.apl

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
    لو طول(w) == 3:
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("lazy brown quick"), 0, "حالة 2")
تأكد_يساوي(ف("silver banana banana stone bridge"), 0, "حالة 3")
تأكد_يساوي(ف("dog over planet rocket purple kayak tree"), 1, "حالة 4")
تأكد_يساوي(ف("code yellow radar moon fox tree river banana the"), 2, "حالة 5")
