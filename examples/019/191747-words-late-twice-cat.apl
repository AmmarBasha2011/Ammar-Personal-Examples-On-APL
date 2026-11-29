# مثال 191747 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق تكرار الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter late, map twice, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191747-words-late-twice-cat.apl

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
      r.أضف(w + w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet dog pencil"), "planetplanetpencilpencil", "حالة 2")
تأكد_يساوي(ف("cloud ocean data river code"), "oceanoceanriverriver", "حالة 3")
تأكد_يساوي(ف("tent radar banana jumps bridge"), "tenttentradarradar", "حالة 4")
تأكد_يساوي(ف("level moon star loop river stone market"), "moonmoonstarstarriverriverstonestonemarketmarket", "حالة 5")
