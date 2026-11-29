# مثال 189895 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق تكرار الكلمة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter long, map twice, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189895-words-long-twice-count.apl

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
    لو طول(w) > 5:
      r.أضف(w + w)
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("moon apple"), 0, "حالة 2")
تأكد_يساوي(ف("apple winter apple star garden radar"), 2, "حالة 3")
تأكد_يساوي(ف("pencil orange loop the pencil over forest apple"), 4, "حالة 4")
تأكد_يساوي(ف("market summer fox ocean brown radar jumps over"), 2, "حالة 5")
