# مثال 191489 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191489-words-nothe-revup-last.apl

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
    لو w != "the":
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple river moon"), "NOOM", "حالة 2")
تأكد_يساوي(ف("tent summer level data silver"), "REVLIS", "حالة 3")
تأكد_يساوي(ف("noon night moon apple garden stone level data"), "ATAD", "حالة 4")
تأكد_يساوي(ف("market moon ocean orange night data"), "ATAD", "حالة 5")
