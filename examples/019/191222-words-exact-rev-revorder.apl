# مثال 191222 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter exact, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191222-words-exact-rev-revorder.apl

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
    لو طول(w) == 5:
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star"), [], "حالة 2")
تأكد_يساوي(ف("rocket tree tree pencil planet river"), ["revir"], "حالة 3")
تأكد_يساوي(ف("tree quick noon brown moon planet fox"), ["nworb", "kciuq"], "حالة 4")
تأكد_يساوي(ف("level jumps kayak eye radar moon over"), ["radar", "kayak", "spmuj", "level"], "حالة 5")
