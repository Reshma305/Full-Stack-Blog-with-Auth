import type { Metadata } from "next";
import Link from "next/link";
import "./globals.css";
export const metadata: Metadata = { title: "InkWell — Stories worth sharing", description: "A thoughtful home for your writing." };
export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) { return <html lang="en"><body><header className="site-header"><Link className="brand" href="/">inkwell<span>.</span></Link><nav><Link href="/">Explore</Link><Link href="/dashboard">My writing</Link><Link className="nav-cta" href="/login">Sign in</Link></nav></header><main>{children}</main><footer className="footer">© {new Date().getFullYear()} InkWell · Made for curious minds.</footer></body></html>; }