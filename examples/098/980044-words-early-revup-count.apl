# مثال 980044 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق العكس بحروف كبيرة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter early, map revup, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980044-words-early-revup-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("lazy"), 1, "حالة 2")
تأكد_يساوي(ف("summer quick lazy winter eye lazy"), 3, "حالة 3")
تأكد_يساوي(ف("star moon silver kayak silver yellow quick"), 1, "حالة 4")
تأكد_يساوي(ف("fox stone night market garden quick tent river orange"), 2, "حالة 5")
