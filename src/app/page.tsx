import Link from 'next/link';
import { createClient } from '@/lib/supabase/server';
import { redirect } from 'next/navigation';
export default async function Home() {
 const supabase = await createClient();
 const { data:{ user } } = await supabase.auth.getUser();
 if (user) redirect('/dashboard');
 return <><header className="top"><div className="brand">🎓 Tawjihi AI</div><Link href="/login" style={{color:'white'}}>تسجيل الدخول</Link></header>
 <main className="shell"><section className="hero"><p>منصتك التعليمية الذكية</p><h1>تعلّم بذكاء، وتقدّم بثقة</h1><p>شرح الدروس، اختبارات تفاعلية، متابعة العلامات ومساعد دراسي ذكي.</p><Link className="btn" href="/signup" style={{display:'inline-block',textDecoration:'none',background:'white',color:'#153c68'}}>أنشئ حسابك مجاناً</Link></section>
 <div className="grid"><article className="card"><h2>📚 جميع الصفوف والمواد</h2><p className="muted">مساحة تعلم منظمة من الصفوف الأساسية حتى التوجيهي.</p></article><article className="card"><h2>📊 تقدمك محفوظ</h2><p className="muted">تابع نتائج الاختبارات وسجل إنجازاتك.</p></article><article className="card"><h2>🤖 مساعد AI</h2><p className="muted">اسأل عن الدروس واحصل على شرح خطوة بخطوة.</p></article></div></main></>;
}
