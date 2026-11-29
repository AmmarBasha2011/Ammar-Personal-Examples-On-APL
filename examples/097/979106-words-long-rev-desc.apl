# مثال 979106 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979106-words-long-rev-desc.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code"), [], "حالة 2")
تأكد_يساوي(ف("stone cloud rocket code"), ["tekcor", "enots", "duolc"], "حالة 3")
تأكد_يساوي(ف("radar lazy cloud level market kayak rocket brown"), ["tekram", "tekcor", "radar", "nworb", "level", "kayak", "duolc"], "حالة 4")
تأكد_يساوي(ف("rocket bridge list lazy brown item dog loop banana"), ["tekcor", "nworb", "egdirb", "ananab"], "حالة 5")
