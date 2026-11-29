# مثال 454271 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter exact, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454271-words-exact-sortw-revorder.apl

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
    لو طول(w) == 4:
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night ocean"), [], "حالة 2")
تأكد_يساوي(ف("level stone star fox moon"), ["mnoo", "arst"], "حالة 3")
تأكد_يساوي(ف("window silver orange radar code data market eye"), ["aadt", "cdeo"], "حالة 4")
تأكد_يساوي(ف("radar lazy item tree orange kayak item noon the"), ["nnoo", "eimt", "eert", "eimt", "alyz"], "حالة 5")
