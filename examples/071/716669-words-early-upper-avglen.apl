# مثال 716669 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع متوسط الطول (قسمة صحيحة) (نسخة بقيم مختلفة)
# words filter early, map upper, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716669-words-early-upper-avglen.apl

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
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("garden the silver"), 6, "حالة 2")
تأكد_يساوي(ف("apple bridge over banana tree"), 5, "حالة 3")
تأكد_يساوي(ف("star brown kayak market yellow bridge over level"), 5, "حالة 4")
تأكد_يساوي(ف("tree light over quick tent orange pencil star summer"), 5, "حالة 5")
