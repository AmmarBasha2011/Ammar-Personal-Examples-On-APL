# مثال 716589 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter evlen, map sortw, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716589-words-evlen-sortw-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("winter dog"), 1, "حالة 2")
تأكد_يساوي(ف("loop eye banana tree summer winter"), 5, "حالة 3")
تأكد_يساوي(ف("banana level rocket list radar"), 3, "حالة 4")
تأكد_يساوي(ف("ocean night data bridge apple item banana tree tree"), 6, "حالة 5")
