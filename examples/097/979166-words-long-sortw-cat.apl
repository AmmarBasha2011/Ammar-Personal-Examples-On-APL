# مثال 979166 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق حروف الكلمة مرتبة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter long, map sortw, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979166-words-long-sortw-cat.apl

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
    لو طول(w) > 3:
      r.أضف("".ضم(sorted(w)))
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tent forest yellow"), "entteforstellowy", "حالة 2")
تأكد_يساوي(ف("market rocket kayak fox level orange"), "aekmrtcekortaakkyeellvaegnor", "حالة 3")
تأكد_يساوي(ف("level fox kayak purple item planet"), "eellvaakkyelpprueimtaelnpt", "حالة 4")
تأكد_يساوي(ف("light jumps dog market river river purple noon item"), "ghiltjmpsuaekmrteirrveirrvelpprunnooeimt", "حالة 5")
