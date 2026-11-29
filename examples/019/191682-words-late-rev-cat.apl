# مثال 191682 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق عكس الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter late, map rev, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191682-words-late-rev-cat.apl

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
      r.أضف(w[::-1])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver silver noon"), "revlisrevlisnoon", "حالة 2")
تأكد_يساوي(ف("kayak stone winter tree forest garden"), "enotsretniweert", "حالة 3")
تأكد_يساوي(ف("quick summer kayak star tree loop code quick"), "kciuqremmusratseertkciuq", "حالة 4")
تأكد_يساوي(ف("silver rocket pencil apple cloud the loop"), "revlistekcorlicnepeht", "حالة 5")
