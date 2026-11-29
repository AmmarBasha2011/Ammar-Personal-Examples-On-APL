# مثال 717805 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717805-words-late-sortw-sorted.apl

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
    لو w[0] >= "m":
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar code"), ["aadrr"], "حالة 2")
تأكد_يساوي(ف("tent dog stone lazy"), ["enost", "entt"], "حالة 3")
تأكد_يساوي(ف("orange orange tent planet moon"), ["aegnor", "aegnor", "aelnpt", "entt", "mnoo"], "حالة 4")
تأكد_يساوي(ف("orange silver the planet stone summer apple forest loop"), ["aegnor", "aelnpt", "eht", "eilrsv", "emmrsu", "enost"], "حالة 5")
