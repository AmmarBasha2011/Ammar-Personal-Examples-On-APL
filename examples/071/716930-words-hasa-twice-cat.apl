# مثال 716930 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق تكرار الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter hasa, map twice, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716930-words-hasa-twice-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar rocket pencil"), "radarradar", "حالة 2")
تأكد_يساوي(ف("item tree yellow quick data winter"), "datadata", "حالة 3")
تأكد_يساوي(ف("dog level yellow eye item eye kayak list"), "kayakkayak", "حالة 4")
تأكد_يساوي(ف("level lazy orange yellow yellow market star"), "lazylazyorangeorangemarketmarketstarstar", "حالة 5")
