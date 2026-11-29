# مثال 979639 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرف، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter pal, map first, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979639-words-pal-first-chars.apl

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
    لو w == w[::-1]:
      r.أضف(w[0])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("brown kayak level"), 2, "حالة 2")
تأكد_يساوي(ف("cloud river jumps apple kayak"), 1, "حالة 3")
تأكد_يساوي(ف("pencil quick code jumps bridge radar banana over"), 1, "حالة 4")
تأكد_يساوي(ف("apple noon lazy apple silver light market list rocket"), 1, "حالة 5")
