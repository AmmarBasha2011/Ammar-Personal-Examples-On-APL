# مثال 981003 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق تكرار الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter late, map twice, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981003-words-late-twice-cat.apl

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
تأكد_يساوي(ف("bridge"), "", "حالة 2")
تأكد_يساوي(ف("list yellow lazy yellow pencil star"), "yellowyellowyellowyellowpencilpencilstarstar", "حالة 3")
تأكد_يساوي(ف("tent river dog lazy level tent"), "tenttentriverrivertenttent", "حالة 4")
تأكد_يساوي(ف("data moon banana quick data tree code quick summer"), "moonmoonquickquicktreetreequickquicksummersummer", "حالة 5")
