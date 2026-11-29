# مثال 453736 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بدون أول حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter early, map tail, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453736-words-early-tail-initials.apl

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
      r.أضف(w[1:])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket"), "", "حالة 2")
تأكد_يساوي(ف("radar kayak winter garden"), "aa", "حالة 3")
تأكد_يساوي(ف("jumps silver the data fox light orange market"), "uaoi", "حالة 4")
تأكد_يساوي(ف("bridge ocean jumps tent noon eye planet eye"), "ruyy", "حالة 5")
