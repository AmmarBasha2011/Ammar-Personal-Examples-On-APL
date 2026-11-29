# مثال 980230 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق العكس بحروف كبيرة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter hasa, map revup, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980230-words-hasa-revup-last.apl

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
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item banana winter"), "ANANAB", "حالة 2")
تأكد_يساوي(ف("kayak summer star fox pencil summer"), "RATS", "حالة 3")
تأكد_يساوي(ف("summer planet yellow silver data"), "ATAD", "حالة 4")
تأكد_يساوي(ف("kayak market window purple item lazy river bridge"), "YZAL", "حالة 5")
