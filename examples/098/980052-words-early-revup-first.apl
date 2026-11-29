# مثال 980052 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق العكس بحروف كبيرة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter early, map revup, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980052-words-early-revup-first.apl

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
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver code"), "EDOC", "حالة 2")
تأكد_يساوي(ف("purple light the market pencil planet"), "THGIL", "حالة 3")
تأكد_يساوي(ف("stone over cloud bridge over data noon quick"), "DUOLC", "حالة 4")
تأكد_يساوي(ف("data fox item lazy banana quick noon banana"), "ATAD", "حالة 5")
