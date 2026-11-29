# مثال 190729 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرفين، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter early, map two, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190729-words-early-two-longest.apl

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
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog forest stone"), "do", "حالة 2")
تأكد_يساوي(ف("summer market light market pencil"), "li", "حالة 3")
تأكد_يساوي(ف("moon bridge moon the lazy kayak market loop"), "br", "حالة 4")
تأكد_يساوي(ف("market list market stone banana quick"), "li", "حالة 5")
