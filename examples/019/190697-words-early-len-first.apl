# مثال 190697 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق طول الكلمة كنص، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter early, map len, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190697-words-early-len-first.apl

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
      r.أضف(str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item night purple"), "4", "حالة 2")
تأكد_يساوي(ف("radar purple market data silver tent"), "4", "حالة 3")
تأكد_يساوي(ف("kayak winter the lazy rocket orange apple"), "5", "حالة 4")
تأكد_يساوي(ف("light banana night rocket kayak summer window the code"), "5", "حالة 5")
