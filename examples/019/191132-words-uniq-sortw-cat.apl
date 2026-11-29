# مثال 191132 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق حروف الكلمة مرتبة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter uniq, map sortw, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191132-words-uniq-sortw-cat.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter"), "einrtw", "حالة 2")
تأكد_يساوي(ف("yellow orange winter over"), "aegnoreinrtweorv", "حالة 3")
تأكد_يساوي(ف("rocket light loop winter garden"), "cekortghilteinrtwadegnr", "حالة 4")
تأكد_يساوي(ف("window silver market jumps pencil code star"), "eilrsvaekmrtjmpsuceilnpcdeoarst", "حالة 5")
