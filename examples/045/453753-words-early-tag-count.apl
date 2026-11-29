# مثال 453753 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف مع الطول، ونطلع العدد (نسخة بقيم مختلفة)
# words filter early, map tag, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453753-words-early-tag-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("bridge rocket"), 1, "حالة 2")
تأكد_يساوي(ف("pencil market tree winter purple noon"), 0, "حالة 3")
تأكد_يساوي(ف("orange loop quick lazy level purple forest planet"), 4, "حالة 4")
تأكد_يساوي(ف("forest dog window yellow noon jumps"), 3, "حالة 5")
