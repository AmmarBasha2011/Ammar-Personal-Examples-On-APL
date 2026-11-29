# مثال 716588 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716588-words-evlen-sortw-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level"), "", "حالة 2")
تأكد_يساوي(ف("data banana winter over"), "aadt aaabnn einrtw eorv", "حالة 3")
تأكد_يساوي(ف("lazy moon cloud forest code ocean summer"), "alyz mnoo eforst cdeo emmrsu", "حالة 4")
تأكد_يساوي(ف("fox window forest garden star market loop bridge"), "dinoww eforst adegnr arst aekmrt loop bdegir", "حالة 5")
