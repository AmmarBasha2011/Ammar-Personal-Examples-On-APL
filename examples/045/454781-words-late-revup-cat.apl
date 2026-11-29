# مثال 454781 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق العكس بحروف كبيرة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter late, map revup, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454781-words-late-revup-cat.apl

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
      r.أضف(w[::-1].علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter"), "RETNIW", "حالة 2")
تأكد_يساوي(ف("jumps purple apple over radar planet"), "ELPRUPREVORADARTENALP", "حالة 3")
تأكد_يساوي(ف("cloud planet brown over tent loop apple night"), "TENALPREVOTNETTHGIN", "حالة 4")
تأكد_يساوي(ف("river star garden cloud jumps moon radar forest"), "REVIRRATSNOOMRADAR", "حالة 5")
