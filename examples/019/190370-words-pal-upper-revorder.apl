# مثال 190370 — جملة: ناخد الكلمات المتماثلة، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter pal, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190370-words-pal-upper-revorder.apl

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
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar night"), ["RADAR"], "حالة 2")
تأكد_يساوي(ف("jumps dog noon apple pencil brown"), ["NOON"], "حالة 3")
تأكد_يساوي(ف("ocean light item garden rocket list"), [], "حالة 4")
تأكد_يساوي(ف("cloud jumps level rocket forest star brown winter river"), ["LEVEL"], "حالة 5")
