# مثال 717747 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق آخر حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter late, map last, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717747-words-late-last-count.apl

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
      r.أضف(w[-1])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("fox data apple"), 0, "حالة 2")
تأكد_يساوي(ف("yellow kayak level tree apple"), 2, "حالة 3")
تأكد_يساوي(ف("tree noon item rocket item garden level data"), 3, "حالة 4")
تأكد_يساوي(ف("list the tent yellow river jumps forest"), 4, "حالة 5")
