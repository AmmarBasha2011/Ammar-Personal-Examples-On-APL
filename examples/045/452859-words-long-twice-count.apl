# مثال 452859 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق تكرار الكلمة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter long, map twice, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452859-words-long-twice-count.apl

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
    لو طول(w) > 4:
      r.أضف(w + w)
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("cloud apple"), 2, "حالة 2")
تأكد_يساوي(ف("item list apple purple jumps light"), 4, "حالة 3")
تأكد_يساوي(ف("planet loop radar code lazy the summer"), 3, "حالة 4")
تأكد_يساوي(ف("bridge summer orange star noon kayak yellow loop stone"), 6, "حالة 5")
