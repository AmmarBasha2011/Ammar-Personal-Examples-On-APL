# مثال 190891 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter hasa, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190891-words-hasa-first-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("garden"), 1, "حالة 2")
تأكد_يساوي(ف("winter star item tent radar winter"), 2, "حالة 3")
تأكد_يساوي(ف("level summer the noon banana level"), 1, "حالة 4")
تأكد_يساوي(ف("light code stone kayak garden stone night apple level"), 3, "حالة 5")
