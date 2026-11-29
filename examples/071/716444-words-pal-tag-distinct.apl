# مثال 716444 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرف مع الطول، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter pal, map tag, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716444-words-pal-tag-distinct.apl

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
    لو w == w[::-1]:
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("lazy"), 0, "حالة 2")
تأكد_يساوي(ف("garden star pencil bridge silver code"), 0, "حالة 3")
تأكد_يساوي(ف("banana jumps eye brown window silver over"), 1, "حالة 4")
تأكد_يساوي(ف("yellow winter radar purple kayak data planet list"), 2, "حالة 5")
