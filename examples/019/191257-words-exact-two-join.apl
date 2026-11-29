# مثال 191257 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق أول حرفين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter exact, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191257-words-exact-two-join.apl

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
      r.أضف(w[:2])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window tree silver"), "wi si", "حالة 2")
تأكد_يساوي(ف("level item light ocean"), "", "حالة 3")
تأكد_يساوي(ف("the rocket item planet banana pencil tent fox"), "ro pl ba pe", "حالة 4")
تأكد_يساوي(ف("noon bridge fox tree quick radar star tent banana"), "br ba", "حالة 5")
