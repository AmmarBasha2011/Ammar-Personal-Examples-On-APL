# مثال 190740 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter early, map twice, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190740-words-early-twice-count.apl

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
      r.أضف(w + w)
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("purple pencil window"), 0, "حالة 2")
تأكد_يساوي(ف("orange quick banana data ocean"), 2, "حالة 3")
تأكد_يساوي(ف("moon garden ocean night pencil tent"), 1, "حالة 4")
تأكد_يساوي(ف("brown tent jumps market loop garden"), 4, "حالة 5")
