# مثال 981022 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981022-words-late-tail-revorder.apl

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
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange cloud star"), ["tar", "range"], "حالة 2")
تأكد_يساوي(ف("lazy level pencil orange"), ["range", "encil"], "حالة 3")
تأكد_يساوي(ف("list the light the loop tent rocket"), ["ocket", "ent", "he", "he"], "حالة 4")
تأكد_يساوي(ف("jumps purple lazy dog radar market list"), ["arket", "adar", "urple"], "حالة 5")
