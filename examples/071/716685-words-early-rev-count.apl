# مثال 716685 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق عكس الكلمة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter early, map rev, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716685-words-early-rev-count.apl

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
      r.أضف(w[::-1])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("river fox eye"), 2, "حالة 2")
تأكد_يساوي(ف("data radar tent star item garden"), 3, "حالة 3")
تأكد_يساوي(ف("night purple summer garden forest purple data silver"), 3, "حالة 4")
تأكد_يساوي(ف("garden cloud apple rocket banana tree"), 4, "حالة 5")
