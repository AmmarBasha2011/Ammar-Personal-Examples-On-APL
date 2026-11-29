# مثال 980263 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980263-words-uniq-upper-sorted.apl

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
تأكد_يساوي(ف("bridge the"), ["BRIDGE", "THE"], "حالة 2")
تأكد_يساوي(ف("apple fox loop planet pencil noon"), ["FOX", "PENCIL", "PLANET"], "حالة 3")
تأكد_يساوي(ف("garden moon jumps planet tent market"), ["GARDEN", "JUMPS", "MARKET", "PLANET"], "حالة 4")
تأكد_يساوي(ف("list cloud quick eye data tent pencil the loop"), ["CLOUD", "LIST", "PENCIL", "QUICK", "THE"], "حالة 5")
