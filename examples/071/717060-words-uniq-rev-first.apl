# مثال 717060 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق عكس الكلمة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter uniq, map rev, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717060-words-uniq-rev-first.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud"), "duolc", "حالة 2")
تأكد_يساوي(ف("eye summer tree apple jumps pencil"), "spmuj", "حالة 3")
تأكد_يساوي(ف("stone jumps tent jumps data code yellow"), "enots", "حالة 4")
تأكد_يساوي(ف("the tree dog summer kayak quick cloud winter eye"), "eht", "حالة 5")
