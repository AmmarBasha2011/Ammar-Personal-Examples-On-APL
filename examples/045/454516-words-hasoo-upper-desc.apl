# مثال 454516 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter hasoo, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454516-words-hasoo-upper-desc.apl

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
    لو any([w[i] == w[i + 1] لكل i في range(طول(w) - 1)]):
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge noon planet"), ["NOON"], "حالة 2")
تأكد_يساوي(ف("the jumps yellow silver banana forest"), ["YELLOW"], "حالة 3")
تأكد_يساوي(ف("silver jumps stone jumps list"), [], "حالة 4")
تأكد_يساوي(ف("noon pencil over data silver noon forest list"), ["NOON", "NOON"], "حالة 5")
