# مثال 979965 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق آخر حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter early, map last, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979965-words-early-last-count.apl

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
      r.أضف(w[-1])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("forest apple yellow"), 2, "حالة 2")
تأكد_يساوي(ف("radar winter apple radar"), 1, "حالة 3")
تأكد_يساوي(ف("fox purple planet kayak purple rocket banana"), 3, "حالة 4")
تأكد_يساوي(ف("light tent silver winter brown over"), 2, "حالة 5")
