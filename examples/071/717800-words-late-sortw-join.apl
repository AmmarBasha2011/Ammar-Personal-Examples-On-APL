# مثال 717800 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter late, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717800-words-late-sortw-join.apl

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
    لو w[0] >= "m":
      r.أضف("".ضم(sorted(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the cloud"), "eht", "حالة 2")
تأكد_يساوي(ف("light quick pencil moon kayak"), "cikqu ceilnp mnoo", "حالة 3")
تأكد_يساوي(ف("quick kayak winter planet brown"), "cikqu einrtw aelnpt", "حالة 4")
تأكد_يساوي(ف("the eye banana kayak silver summer eye tent"), "eht eilrsv emmrsu entt", "حالة 5")
