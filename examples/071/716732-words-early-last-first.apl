# مثال 716732 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق آخر حرف، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter early, map last, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716732-words-early-last-first.apl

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
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver"), "", "حالة 2")
تأكد_يساوي(ف("cloud window pencil forest kayak ocean"), "d", "حالة 3")
تأكد_يساوي(ف("lazy rocket kayak night purple eye quick"), "y", "حالة 4")
تأكد_يساوي(ف("pencil radar star jumps loop apple list rocket list"), "s", "حالة 5")
