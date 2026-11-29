# مثال 717797 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بدون أول حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter late, map tail, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717797-words-late-tail-initials.apl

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
    لو w[0] >= "m":
      r.أضف(w[1:])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket data planet"), "ol", "حالة 2")
تأكد_يساوي(ف("noon quick apple jumps market purple"), "ouau", "حالة 3")
تأكد_يساوي(ف("item garden tent loop orange planet"), "erl", "حالة 4")
تأكد_يساوي(ف("radar pencil summer planet tent over list"), "aeulev", "حالة 5")
