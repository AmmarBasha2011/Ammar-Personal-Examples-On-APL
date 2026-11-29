# مثال 715881 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق طول الكلمة كنص، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter long, map len, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715881-words-long-len-chars.apl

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
      r.أضف(str(طول(w)))
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("silver radar"), 2, "حالة 2")
تأكد_يساوي(ف("summer data the light window rocket"), 4, "حالة 3")
تأكد_يساوي(ف("purple light river tree river the pencil summer"), 6, "حالة 4")
تأكد_يساوي(ف("orange lazy bridge noon fox banana rocket"), 4, "حالة 5")
