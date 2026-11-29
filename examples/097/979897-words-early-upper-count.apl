# مثال 979897 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع العدد (نسخة بقيم مختلفة)
# words filter early, map upper, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979897-words-early-upper-count.apl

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
      r.أضف(w.علوي())
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("ocean"), 0, "حالة 2")
تأكد_يساوي(ف("the rocket cloud market dog ocean"), 2, "حالة 3")
تأكد_يساوي(ف("light jumps silver radar item code light"), 5, "حالة 4")
تأكد_يساوي(ف("forest winter list planet dog moon jumps loop"), 5, "حالة 5")
