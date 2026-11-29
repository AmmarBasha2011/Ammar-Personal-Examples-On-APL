# مثال 981037 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق حروف الكلمة مرتبة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter late, map sortw, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981037-words-late-sortw-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("river data eye"), "eirrv", "حالة 2")
تأكد_يساوي(ف("list silver purple dog"), "eilrsv", "حالة 3")
تأكد_يساوي(ف("apple list tent star light winter"), "entt", "حالة 4")
تأكد_يساوي(ف("the orange loop quick over bridge data data"), "eht", "حالة 5")
