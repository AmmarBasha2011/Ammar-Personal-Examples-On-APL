# مثال 715911 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق أول حرفين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715911-words-long-two-sorted.apl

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
    لو طول(w) > 3:
      r.أضف(w[:2])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown yellow"), ["br", "ye"], "حالة 2")
تأكد_يساوي(ف("pencil loop stone market tree"), ["lo", "ma", "pe", "st", "tr"], "حالة 3")
تأكد_يساوي(ف("list tent banana summer light"), ["ba", "li", "li", "su", "te"], "حالة 4")
تأكد_يساوي(ف("planet banana cloud item night jumps rocket moon purple"), ["ba", "cl", "it", "ju", "mo", "ni", "pl", "pu", "ro"], "حالة 5")
