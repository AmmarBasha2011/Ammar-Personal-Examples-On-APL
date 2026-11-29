# مثال 981074 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981074-words-late-same-sorted.apl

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
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden brown jumps"), [], "حالة 2")
تأكد_يساوي(ف("loop noon the jumps purple list"), ["noon", "purple", "the"], "حالة 3")
تأكد_يساوي(ف("winter radar cloud yellow quick tree lazy night"), ["night", "quick", "radar", "tree", "winter", "yellow"], "حالة 4")
تأكد_يساوي(ف("yellow lazy pencil winter garden noon rocket"), ["noon", "pencil", "rocket", "winter", "yellow"], "حالة 5")
