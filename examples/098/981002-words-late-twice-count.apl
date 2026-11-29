# مثال 981002 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق تكرار الكلمة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter late, map twice, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981002-words-late-twice-count.apl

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
    لو w[0] >= "m":
      r.أضف(w + w)
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("bridge market"), 1, "حالة 2")
تأكد_يساوي(ف("rocket planet silver star"), 4, "حالة 3")
تأكد_يساوي(ف("market forest orange rocket moon pencil yellow"), 6, "حالة 4")
تأكد_يساوي(ف("lazy pencil stone summer over river garden"), 5, "حالة 5")
