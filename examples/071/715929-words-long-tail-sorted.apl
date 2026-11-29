# مثال 715929 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715929-words-long-tail-sorted.apl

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
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("lazy lazy star"), [], "حالة 2")
تأكد_يساوي(ف("window orange light jumps river noon"), ["ight", "indow", "iver", "range", "umps"], "حالة 3")
تأكد_يساوي(ف("window market light light quick fox orange noon"), ["arket", "ight", "ight", "indow", "range", "uick"], "حالة 4")
تأكد_يساوي(ف("brown code window rocket star planet"), ["indow", "lanet", "ocket", "rown"], "حالة 5")
