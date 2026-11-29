# مثال 190929 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق تكرار الكلمة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter hasa, map twice, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190929-words-hasa-twice-last.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list"), "", "حالة 2")
تأكد_يساوي(ف("forest night kayak light planet data"), "datadata", "حالة 3")
تأكد_يساوي(ف("tree tree fox code light code data tree"), "datadata", "حالة 4")
تأكد_يساوي(ف("star cloud forest over purple level"), "starstar", "حالة 5")
