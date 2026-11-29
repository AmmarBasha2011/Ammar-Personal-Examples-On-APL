# مثال 979780 — جملة: ناخد الكلمات طولها زوجي، نطبّق آخر حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter evlen, map last, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979780-words-evlen-last-distinct.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[-1])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("star ocean purple"), 2, "حالة 2")
تأكد_يساوي(ف("silver pencil yellow the yellow"), 3, "حالة 3")
تأكد_يساوي(ف("window quick noon forest summer loop level"), 5, "حالة 4")
تأكد_يساوي(ف("banana market forest garden stone dog"), 3, "حالة 5")
