# مثال 716505 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716505-words-evlen-rev-revorder.apl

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
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("ocean quick"), [], "حالة 2")
تأكد_يساوي(ف("moon bridge market tree brown orange"), ["egnaro", "eert", "tekram", "egdirb", "noom"], "حالة 3")
تأكد_يساوي(ف("winter data lazy the apple tent"), ["tnet", "yzal", "atad", "retniw"], "حالة 4")
تأكد_يساوي(ف("silver over garden data brown cloud ocean window rocket"), ["tekcor", "wodniw", "atad", "nedrag", "revo", "revlis"], "حالة 5")
