# مثال 981059 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق العكس بحروف كبيرة، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter late, map revup, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981059-words-late-revup-shortest.apl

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
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon stone radar"), "NOOM", "حالة 2")
تأكد_يساوي(ف("tent winter yellow market lazy light"), "TNET", "حالة 3")
تأكد_يساوي(ف("lazy banana brown bridge silver kayak tree item"), "EERT", "حالة 4")
تأكد_يساوي(ف("river loop winter brown forest market item radar"), "REVIR", "حالة 5")
