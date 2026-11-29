# مثال 453988 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453988-words-uniq-upper-sorted.apl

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
تأكد_يساوي(ف("code"), ["CODE"], "حالة 2")
تأكد_يساوي(ف("orange over fox noon ocean"), ["FOX", "OCEAN", "ORANGE", "OVER"], "حالة 3")
تأكد_يساوي(ف("tent list loop night summer loop light star"), ["LIGHT", "LIST", "NIGHT", "STAR"], "حالة 4")
تأكد_يساوي(ف("code orange garden code moon tree apple light window"), ["CODE", "CODE", "GARDEN", "LIGHT", "ORANGE"], "حالة 5")
