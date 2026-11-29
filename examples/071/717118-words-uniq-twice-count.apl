# مثال 717118 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter uniq, map twice, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717118-words-uniq-twice-count.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w + w)
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("stone kayak"), 1, "حالة 2")
تأكد_يساوي(ف("radar orange lazy the loop"), 3, "حالة 3")
تأكد_يساوي(ف("river window orange banana loop pencil summer data"), 2, "حالة 4")
تأكد_يساوي(ف("data noon market data ocean jumps yellow winter"), 4, "حالة 5")
