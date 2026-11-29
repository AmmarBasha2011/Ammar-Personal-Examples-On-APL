# مثال 979742 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979742-words-evlen-rev-revorder.apl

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
تأكد_يساوي(ف("orange radar code"), ["edoc", "egnaro"], "حالة 2")
تأكد_يساوي(ف("quick tent the tree apple quick"), ["eert", "tnet"], "حالة 3")
تأكد_يساوي(ف("summer banana market tent over cloud item yellow"), ["wolley", "meti", "revo", "tnet", "tekram", "ananab", "remmus"], "حالة 4")
تأكد_يساوي(ف("summer dog kayak banana stone night rocket tree"), ["eert", "tekcor", "ananab", "remmus"], "حالة 5")
