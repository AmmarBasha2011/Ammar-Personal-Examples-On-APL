# مثال 979836 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979836-words-evlen-sortw-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox apple"), [], "حالة 2")
تأكد_يساوي(ف("purple fox star night"), ["arst", "elppru"], "حالة 3")
تأكد_يساوي(ف("pencil pencil orange dog tent"), ["entt", "aegnor", "ceilnp", "ceilnp"], "حالة 4")
تأكد_يساوي(ف("dog orange tree pencil light pencil noon pencil"), ["ceilnp", "nnoo", "ceilnp", "ceilnp", "eert", "aegnor"], "حالة 5")
