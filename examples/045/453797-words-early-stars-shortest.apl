# مثال 453797 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter early, map stars, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453797-words-early-stars-shortest.apl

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
      r.أضف("*" + w + "*")
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("noon night"), "", "حالة 2")
تأكد_يساوي(ف("level brown market stone"), "*level*", "حالة 3")
تأكد_يساوي(ف("brown silver silver banana fox winter orange"), "*fox*", "حالة 4")
تأكد_يساوي(ف("bridge jumps loop rocket bridge purple winter item bridge"), "*loop*", "حالة 5")
