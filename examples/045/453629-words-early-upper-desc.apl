# مثال 453629 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter early, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453629-words-early-upper-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge item noon"), ["ITEM", "BRIDGE"], "حالة 2")
تأكد_يساوي(ف("brown tree list quick stone"), ["LIST", "BROWN"], "حالة 3")
تأكد_يساوي(ف("kayak moon kayak code summer"), ["KAYAK", "KAYAK", "CODE"], "حالة 4")
تأكد_يساوي(ف("kayak moon item garden lazy window night"), ["LAZY", "KAYAK", "ITEM", "GARDEN"], "حالة 5")
