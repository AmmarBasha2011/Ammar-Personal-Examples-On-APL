# مثال 716593 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716593-words-evlen-sortw-sorted.apl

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
    لو طول(w) % 2 == 0:
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye"), [], "حالة 2")
تأكد_يساوي(ف("level over bridge market"), ["aekmrt", "bdegir", "eorv"], "حالة 3")
تأكد_يساوي(ف("over lazy fox cloud silver apple window"), ["alyz", "dinoww", "eilrsv", "eorv"], "حالة 4")
تأكد_يساوي(ف("jumps moon pencil moon lazy loop star"), ["alyz", "arst", "ceilnp", "loop", "mnoo", "mnoo"], "حالة 5")
