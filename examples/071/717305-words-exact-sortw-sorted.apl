# مثال 717305 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter exact, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717305-words-exact-sortw-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("planet purple noon"), ["nnoo"], "حالة 2")
تأكد_يساوي(ف("the apple tent code night night"), ["cdeo", "entt"], "حالة 3")
تأكد_يساوي(ف("moon list banana orange brown tent market"), ["entt", "ilst", "mnoo"], "حالة 4")
تأكد_يساوي(ف("dog jumps fox orange light ocean dog kayak"), [], "حالة 5")
