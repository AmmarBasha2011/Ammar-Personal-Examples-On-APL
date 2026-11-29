# مثال 189896 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق تكرار الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter long, map twice, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189896-words-long-twice-cat.apl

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
    لو طول(w) > 4:
      r.أضف(w + w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window window moon"), "windowwindowwindowwindow", "حالة 2")
تأكد_يساوي(ف("yellow forest star forest moon river"), "yellowyellowforestforestforestforestriverriver", "حالة 3")
تأكد_يساوي(ف("lazy cloud the orange moon eye moon"), "cloudcloudorangeorange", "حالة 4")
تأكد_يساوي(ف("stone eye star stone forest list fox brown"), "stonestonestonestoneforestforestbrownbrown", "حالة 5")
