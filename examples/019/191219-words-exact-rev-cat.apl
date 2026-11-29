# مثال 191219 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق عكس الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter exact, map rev, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191219-words-exact-rev-cat.apl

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
      r.أضف(w[::-1])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tent"), "tnet", "حالة 2")
تأكد_يساوي(ف("list fox forest kayak"), "tsil", "حالة 3")
تأكد_يساوي(ف("forest brown the over pencil bridge market lazy"), "revoyzal", "حالة 4")
تأكد_يساوي(ف("jumps lazy window data stone eye lazy market"), "yzalatadyzal", "حالة 5")
