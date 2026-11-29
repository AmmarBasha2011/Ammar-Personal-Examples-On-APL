# مثال 452788 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452788-words-long-upper-join.apl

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
    لو طول(w) > 3:
      r.أضف(w.علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star rocket"), "STAR ROCKET", "حالة 2")
تأكد_يساوي(ف("stone silver river code"), "STONE SILVER RIVER CODE", "حالة 3")
تأكد_يساوي(ف("summer light loop moon lazy rocket planet"), "SUMMER LIGHT LOOP MOON LAZY ROCKET PLANET", "حالة 4")
تأكد_يساوي(ف("ocean night kayak brown moon purple level list"), "OCEAN NIGHT KAYAK BROWN MOON PURPLE LEVEL LIST", "حالة 5")
