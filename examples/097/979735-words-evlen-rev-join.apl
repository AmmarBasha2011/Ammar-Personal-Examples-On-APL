# مثال 979735 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979735-words-evlen-rev-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("eye"), "", "حالة 2")
تأكد_يساوي(ف("cloud noon radar lazy tent"), "noon yzal tnet", "حالة 3")
تأكد_يساوي(ف("noon level dog lazy ocean"), "noon yzal", "حالة 4")
تأكد_يساوي(ف("river winter market winter apple jumps level planet eye"), "retniw tekram retniw tenalp", "حالة 5")
