# مثال 454330 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454330-words-nothe-upper-desc.apl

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
    لو w != "the":
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest fox"), ["FOX", "FOREST"], "حالة 2")
تأكد_يساوي(ف("bridge silver night quick item"), ["SILVER", "QUICK", "NIGHT", "ITEM", "BRIDGE"], "حالة 3")
تأكد_يساوي(ف("silver orange silver lazy bridge"), ["SILVER", "SILVER", "ORANGE", "LAZY", "BRIDGE"], "حالة 4")
تأكد_يساوي(ف("radar forest over kayak radar noon"), ["RADAR", "RADAR", "OVER", "NOON", "KAYAK", "FOREST"], "حالة 5")
