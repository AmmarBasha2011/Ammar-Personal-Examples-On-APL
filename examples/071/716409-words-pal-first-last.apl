# مثال 716409 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرف، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter pal, map first, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716409-words-pal-first-last.apl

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
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star winter quick"), "", "حالة 2")
تأكد_يساوي(ف("item tree data tent star level"), "l", "حالة 3")
تأكد_يساوي(ف("banana cloud radar night tree quick fox dog"), "r", "حالة 4")
تأكد_يساوي(ف("quick winter kayak forest purple lazy silver quick"), "k", "حالة 5")
