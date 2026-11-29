# مثال 190784 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف مع الطول، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter early, map tag, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190784-words-early-tag-shortest.apl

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
      r.أضف(w[0] + str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown moon jumps"), "b5", "حالة 2")
تأكد_يساوي(ف("night radar list fox"), "l4", "حالة 3")
تأكد_يساوي(ف("code jumps moon bridge window noon lazy pencil"), "c4", "حالة 4")
تأكد_يساوي(ف("market radar bridge quick radar lazy tree orange bridge"), "b6", "حالة 5")
