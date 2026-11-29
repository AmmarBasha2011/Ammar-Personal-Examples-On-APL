# مثال 717143 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717143-words-uniq-tail-desc.apl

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
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar brown the"), ["rown", "he"], "حالة 2")
تأكد_يساوي(ف("orange cloud tent data noon river"), ["range", "loud"], "حالة 3")
تأكد_يساوي(ف("tent forest eye brown loop winter stone jumps"), ["umps", "tone", "rown", "orest", "inter"], "حالة 4")
تأكد_يساوي(ف("summer lazy moon jumps stone over cloud noon ocean"), ["ver", "umps", "tone", "loud", "cean", "azy"], "حالة 5")
