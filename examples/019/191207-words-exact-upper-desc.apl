# مثال 191207 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter exact, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191207-words-exact-upper-desc.apl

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
    لو طول(w) == 6:
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent apple"), [], "حالة 2")
تأكد_يساوي(ف("eye the window market item light"), ["WINDOW", "MARKET"], "حالة 3")
تأكد_يساوي(ف("moon banana list garden garden light"), ["GARDEN", "GARDEN", "BANANA"], "حالة 4")
تأكد_يساوي(ف("yellow over tent forest market noon fox fox apple"), ["YELLOW", "MARKET", "FOREST"], "حالة 5")
