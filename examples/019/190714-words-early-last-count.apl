# مثال 190714 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق آخر حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter early, map last, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190714-words-early-last-count.apl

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
تأكد_يساوي(ف("tree moon"), 0, "حالة 2")
تأكد_يساوي(ف("river lazy market pencil eye"), 2, "حالة 3")
تأكد_يساوي(ف("bridge rocket loop purple level forest"), 4, "حالة 4")
تأكد_يساوي(ف("orange stone apple loop jumps noon over yellow orange"), 3, "حالة 5")
