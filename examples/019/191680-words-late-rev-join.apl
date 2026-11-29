# مثال 191680 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق عكس الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter late, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191680-words-late-rev-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange star"), "egnaro rats", "حالة 2")
تأكد_يساوي(ف("night river ocean rocket"), "thgin revir naeco tekcor", "حالة 3")
تأكد_يساوي(ف("tent cloud summer quick market over pencil garden"), "tnet remmus kciuq tekram revo licnep", "حالة 4")
تأكد_يساوي(ف("summer stone yellow market orange cloud over"), "remmus enots wolley tekram egnaro revo", "حالة 5")
