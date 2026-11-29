# مثال 979678 — جملة: ناخد الكلمات المتماثلة، نطبّق حروف الكلمة مرتبة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter pal, map sortw, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979678-words-pal-sortw-last.apl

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
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the radar"), "aadrr", "حالة 2")
تأكد_يساوي(ف("over window level apple forest"), "eellv", "حالة 3")
تأكد_يساوي(ف("item summer purple apple item cloud over purple"), "", "حالة 4")
تأكد_يساوي(ف("planet banana dog data winter jumps light night"), "", "حالة 5")
