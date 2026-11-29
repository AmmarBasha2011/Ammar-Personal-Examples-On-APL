# مثال 190408 — جملة: ناخد الكلمات المتماثلة، نطبّق تكرار الكلمة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter pal, map twice, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190408-words-pal-twice-distinct.apl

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
      r.أضف(w + w)
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("garden yellow lazy"), 0, "حالة 2")
تأكد_يساوي(ف("stone star item kayak"), 1, "حالة 3")
تأكد_يساوي(ف("noon purple apple banana banana apple item"), 1, "حالة 4")
تأكد_يساوي(ف("planet star noon kayak list quick code"), 2, "حالة 5")
