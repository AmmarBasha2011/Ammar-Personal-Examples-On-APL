# مثال 980152 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter hasa, map last, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980152-words-hasa-last-last.apl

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
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil star river"), "r", "حالة 2")
تأكد_يساوي(ف("lazy night loop window code winter"), "y", "حالة 3")
تأكد_يساوي(ف("planet lazy rocket apple ocean window over"), "n", "حالة 4")
تأكد_يساوي(ف("over tent noon kayak moon river purple night"), "k", "حالة 5")
