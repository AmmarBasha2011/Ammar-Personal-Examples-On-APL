# مثال 979363 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق آخر حرف، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter vstart, map last, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979363-words-vstart-last-shortest.apl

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
    لو w[0] في "aeiou":
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market brown over"), "r", "حالة 2")
تأكد_يساوي(ف("forest the lazy quick forest"), "", "حالة 3")
تأكد_يساوي(ف("garden night pencil brown winter"), "", "حالة 4")
تأكد_يساوي(ف("eye radar radar kayak jumps planet loop summer window"), "e", "حالة 5")
