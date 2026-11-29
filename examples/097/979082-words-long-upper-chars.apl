# مثال 979082 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق التحويل لكبير، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter long, map upper, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979082-words-long-upper-chars.apl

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
      r.أضف(w.علوي())
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("summer noon loop"), 6, "حالة 2")
تأكد_يساوي(ف("kayak bridge radar over pencil"), 22, "حالة 3")
تأكد_يساوي(ف("cloud ocean ocean window yellow level jumps radar"), 42, "حالة 4")
تأكد_يساوي(ف("level tent loop orange apple moon apple cloud"), 26, "حالة 5")
