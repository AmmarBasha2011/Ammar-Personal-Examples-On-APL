# مثال 191015 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191015-words-uniq-upper-sorted.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("planet forest data"), ["FOREST", "PLANET"], "حالة 2")
تأكد_يساوي(ف("the data radar river"), ["THE"], "حالة 3")
تأكد_يساوي(ف("tent level quick banana garden apple lazy"), ["GARDEN", "LAZY", "QUICK"], "حالة 4")
تأكد_يساوي(ف("banana moon river stone forest data night moon moon"), ["FOREST", "NIGHT", "STONE"], "حالة 5")
