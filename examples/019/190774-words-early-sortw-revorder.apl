# مثال 190774 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190774-words-early-sortw-revorder.apl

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
    لو w[0] < "m":
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon river banana"), ["aaabnn"], "حالة 2")
تأكد_يساوي(ف("window quick purple moon pencil level"), ["eellv"], "حالة 3")
تأكد_يساوي(ف("apple stone quick cloud loop"), ["loop", "cdlou", "aelpp"], "حالة 4")
تأكد_يساوي(ف("orange purple summer level dog yellow yellow bridge tree"), ["bdegir", "dgo", "eellv"], "حالة 5")
