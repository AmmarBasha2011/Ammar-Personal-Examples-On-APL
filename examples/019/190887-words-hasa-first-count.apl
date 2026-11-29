# مثال 190887 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter hasa, map first, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190887-words-hasa-first-count.apl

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
    لو "a" في w:
      r.أضف(w[0])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("orange fox data"), 2, "حالة 2")
تأكد_يساوي(ف("window pencil planet noon"), 1, "حالة 3")
تأكد_يساوي(ف("winter orange eye quick code bridge quick"), 1, "حالة 4")
تأكد_يساوي(ف("forest forest night forest dog eye quick forest bridge"), 0, "حالة 5")
