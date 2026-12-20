Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797765600;
	b=U7+uvV0cX8BV+g1Tf565wekqkcDGi8AaonBgGNQeDd+pxDNfbCQ9XCq1FdMGPbA7o7bA
	 uvndiXhavo2VeMcfFiIctWvDTElr5+u8ffp6UzXOaJdyC0Q4gUOGoEreCXfUzG/0BOmFf
	 ZnY9DcGbFnyysF9E8rQQQpX1Th6zinL48CaCh9THtiVIX0FCP5C6955dhqx3h9MZ+8aUB
	 9vf0bFF+w0kxG7qQ5Dmk0DQNmie+TXPkTNo2qkCv/UtnwDehytfVoNop98FLXQtHAFj4U
	 mKyLJVAfWfQ0jfJ6ZOnSGN2/gsPifjZbLe+BOIlzV8v40ORzYb3LmVdVrWItErWvpkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=8DjbUEv6lXdZYmH+17EVQxpGlxE52nFkzqIgruy6Iik=;
	b=bcuC9eJj4RR+H9QNj5E9lY28YWSawqbIq46H4fnzO0l+47KL6MyvlnCmTdFp6zZDcM54
	 qKIa/S+Z99FXxtajHmNFGA8AAnSFIOQUrDE4uEA+d61yRhqkKX68k7BJQO+UUHqMmSjQh
	 jQy2A2gv5pK3fMLprC6QBEOO6IF+UNBJQAHBIZUB+9TUQtnKriZYwXI4MrYM7y62mXjzD
	 xi6MPTAyNaMVkNTCgy0c9psXyrRI69C2u/dwQ2T/M1vCbAfd0IOou2wdDJSD96QagnvNv
	 OE2gMjTuQ1MzhmupPlPHtHeYrGV7nABTXc1CHiBPw3d5w2wYKCCl4GzowGM51dDfY/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8q62QIK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82095606A325
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 11:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82095606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8q62QIK
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67db35e7953so2718674d50.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 03:19:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797765598; cv=none;
        d=google.com; s=arc-20260327;
        b=KEpx1LHgoiDTDVmDaxzLXrh8hKWdic00rCVYgwlC5Fqds0+vZKjiQ6VelVpoOE9pSq
         ZkZzutIqffndH/eHrpcLWEL6gokIIFn7qLwTYtK2kMeuPwL7/ExG7eFDmJHKW05KTkub
         ZzNhr6DwT3OQPailr21MTYxED5UJ2gqoguxWeVgcsLWETeO8ner9XUlKaEfWvbzZR6gR
         eb3zUGh7eCW4iN+/rCI/QIQoqqS0ybxc5L9hgzNgI6nD/tRkxYZK7rkpCMuv0JbPxbah
         rAeUMNZI6wnKoNEi2FIjQjZKR/7vZzJuKNcCgh2syb7qHj/Dj0yh80g/iYnm/Jv5ineM
         tESg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=8DjbUEv6lXdZYmH+17EVQxpGlxE52nFkzqIgruy6Iik=;
        fh=A/WLGTuNs/iatkb6QdHRZoN1X3hoNGNep20YABspijw=;
        b=Hnvo2TzY26DyQgUenLGtdhqwgxj49vmX0Lfrg25yCf+eVKIRsy07fCFtj0YUqFEydI
         So1A1aAzdk0xuDbTC4pYbTW5bmnoiuTJu4VoLeVXNvWiqAvYY+IJZdqmRMb2twyCyA54
         3M47vYOLEyjTmySkcCHcyitlBfQi1l/Mw3xlP1JtB4neGiBEbduDzpKvk+JYzYYetAoj
         VRJzDX9oeq5UDr0OmaC9bKihZ0mLc1H5y903UjAirReMPwlGLVPfI+dasPOoaXrrmrdr
         s2v3oXXULHGhODWzEbijVBKgFvaKLZ4la1luCsF9eecDEjsg79G6cE6FUwhMcTM80eW4
         phRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797765598; x=1798370398; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8DjbUEv6lXdZYmH+17EVQxpGlxE52nFkzqIgruy6Iik=;
        b=V8q62QIKVMLblGlLfTbuzcYzBdmWq9yxy3YjzD3U/tI4sEKaq4Ri/eNs0EOglTZa19
         OEZLuUgIIaEzPFy64oMlKlSlxcxzwDHmtZ28HI8ZEvTQ07Ta5YYeI+NlkZ2zcRw4vwX1
         uUxi5UqI+X6C7WtRfnVco2YW2BYLDTNL1JEwSEmh5i1JoktA0P0jaOxOfaJyqBI6jYeF
         4KO9kEH2ZboDTc7txTduUswkIJtGNVxTwhemFmOhjVhA6K1wcKA+DSSP+oWhFUV7qBDg
         QkaUEqJufZuS6O7zHD9lAI/bWYUDFPYNh9lqsP86EGU27F2/jtYCBuqGKfauvYR+BhGO
         cBYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797765598; x=1798370398;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8DjbUEv6lXdZYmH+17EVQxpGlxE52nFkzqIgruy6Iik=;
        b=PjCLBFG8ofUmwcsNPhTDIRvNKZrMpfgFm0/zmpjsrFbcKHZ+WQ/0JQmxJDlJvHeF0H
         z/gflINCcnWrSq61i4f4iolQSSWxyGgg1WT7mSl5W7zRxxgxWz/ZTw6w54/QE8NkX+GC
         G7bFSYT72aTHTxmz3UP/BnHgmb2q8Rj855Vvbqg5euLn31iB1MA1L51t6eBR+IdUv/Rc
         vQqFODH+BLXv8AncM1hRrl7MhCPN2GOH7gnYAC7uNqq5jDFYaYdFE54zzszp7W4tlC/k
         plBR1GXwJUqsb2F8YN8XduFJZ/dubcUw5vzCgUxNPnO0OHqoc04ll5ZyH3rR4vq+/aHK
         LPPQ==
X-Forwarded-Encrypted: i=1; AL+hErEeOSZ2KFEU2I4wJSIp5LhksZjWjxsJUjflFPyLc++HkNbegXpYqvJgIaPGIhCky3ChX1iHZCc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGywMxxyt/CQKAtycKObrJHGLX8xWjloDz7i7iwmLLd5dR2MmH4
	FaW5+IlSjk/TC+vaQj4/eOGEUQLyau5T6XwcGPAtuUtZwCrxz5ygOynNCe50EQIKzhnU6nnunq+
	+RHc6DQCsdcDTVWaD6BJ3HcOEcdlNK5Y=
X-Gm-Gg: AZFdTZfnHkX4V30EMmf5vaX6cIgCXPCk3F8IVO5sY8GhYAFuBqU6oHKNFDpR3hISIXx
	KAHYrqrjV6mLeaJ2aq8vr9n4hefvkwz7ja/eieXmQee3fLBCFSXNWgHRtdTxiXBDmR8peT3es9G
	tKQ6KQmbe0hL+5nvQIdzVA6qqGubn+Uthqur+zY/PGCwTegVqqUK3BDBLnJKe4CAc3IWnSyZLPW
	SsLEnFuumDgD9/H/KS3ZVj0gttGP7Z9AapxOiQOI4FMn7MDeq1dzVJT0swz+CekmA9lVKDCXZ6i
	XJ9nN3b+jbsawn6bEWGBrjJ2VWCx+s7dUCPYjSjyMwZ6e5cGIY4tS4Z1hMMSLRkGNpHeh5Xb9P0
	jCikTJooBMWFKLYhYqgslqIb3w5cR0U+fn5ilrd8jc+R59A1uke/+QFx/UL5OjTv6diO3IptC3n
	jhMmFR4u7Jc/onrZdoDcD9HkgHPASYLrzGz4T52TMKVtriG8w8j9o2+g+nmQ==
X-Received: by 2002:a05:690e:128b:b0:67e:63cf:63d5 with SMTP id
 956f58d0204a3-681d9f94ed6mr1058684d50.94.1797765598471; Sun, 20 Dec 2026
 03:19:58 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 12:19:57 +0100
From: No Thanks <lord.xidious@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 12:19:57 +0100
X-Gm-Features: Aa3M54ryifoLy5F4XXdGAl0f_epninnpDpzx4heo5SkTf_yx4J68sqnjLQItp3A
Message-ID: <CAJiLh+1RkVZA+AH_eEDYvW76Jpa4vMgr7wayFxQVg4XZttuOsg@mail.gmail.com>
Subject: Re: [BUG] ipvs: replies of a connection leave with the address of
 another virtual service after a conn_tab resize
To: ja@ssi.bg
Cc: zrgu@stu.xjtu.edu.cn, horms@kernel.org, pablo@netfilter.org, fw@strlen.de, 
	lvs-devel@vger.kernel.org, netfilter-devel@vger.kernel.org, 
	netdev@vger.kernel.org, regressions@lists.linux.dev, xingfeng@stu.xjtu.edu.cn, 
	p-zhang@xjtu.edu.cn
Content-Type: multipart/mixed; boundary="000000000000e3220406630eeb12"

--000000000000e3220406630eeb12
Content-Type: text/plain; charset="UTF-8"

Hi Julian,

You said the NAT-collision patch in your reply was not tested yet, so
I tested it.

Setup: v7.4-rc7 with your "[PATCH RFC nf v2] ipvs: fix connection
reuse with the resizable hash tables" applied first, then this patch
on top. Two network namespaces for client and real server, two NAT
virtual services (VIP1, VIP2) sharing one real server, rr scheduler,
ipvsadm/iptables NAT as in the bug report. I wrote a reproducer
following the scenario in your and Daniel's messages: a client opens
a connection to VIP1 from a given source port, the real server
closes, the client reconnects from the same source port to VIP2,
repeated continuously under load for 30 seconds, while watching with
tcpdump for a SYN-ACK whose source address does not match the VIP the
client actually connected to. I ran three variants of this: one that
forces conn_tab to resize on every check (conn_lfactor=0), one that
only lets it grow, and one that holds the table at a fixed size, to
see whether the bug needs a resize in either direction or happens
regardless.

Unpatched (v7.4-rc7, no ipvs fix): misrouted SYN-ACKs in all three
variants, 771 to 1223 wrong out of roughly 6000 to 7000 pairs per
30-second run, resize counts (checked independently with a kprobe on
conn_resize_work_handler) ranging from 21 to 169 depending on the
variant.

With v2 and this patch applied: zero misrouted SYN-ACKs in all three
variants, with resize counts in the same range as the unpatched runs
(21 to 169), so the fix is not just happening to avoid resizes.

To make sure the NAT-collision patch itself was doing the work, and
not just its v2 prerequisite, I reverted this patch alone, rebuilt
with v2 still applied, and reran the same three variants: the
misrouting came back in all three (923, 359 and 1016 wrong
respectively), confirming this patch is what is needed, not only v2.

It builds with W=1 and no warnings, and checkpatch.pl --strict reports
no errors or warnings.

The test setup and analysis were prepared with the help of Claude, an
AI coding assistant. I read the patch, built it, and ran every test
myself.

Tested-by: David Fisk <lord.xidious@gmail.com>

--000000000000e3220406630eeb12
Content-Type: text/plain; charset="US-ASCII"; name="0004-reply-ipvs-natcol-tested-by.txt"
Content-Disposition: attachment; 
	filename="0004-reply-ipvs-natcol-tested-by.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: cf1fe6494c893a8_0.1

PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PQpUSElTIElTIEVNQUlMIE5VTUJFUiA0IE9GIDQuClNFTkQgVE86IGphQHNzaS5iZwpD
QzogenJndUBzdHUueGp0dS5lZHUuY24sIGhvcm1zQGtlcm5lbC5vcmcsIHBhYmxvQG5ldGZpbHRl
ci5vcmcsIGZ3QHN0cmxlbi5kZSwgbHZzLWRldmVsQHZnZXIua2VybmVsLm9yZywgbmV0ZmlsdGVy
LWRldmVsQHZnZXIua2VybmVsLm9yZywgbmV0ZGV2QHZnZXIua2VybmVsLm9yZywgcmVncmVzc2lv
bnNAbGlzdHMubGludXguZGV2LCB4aW5nZmVuZ0BzdHUueGp0dS5lZHUuY24sIHAtemhhbmdAeGp0
dS5lZHUuY24KU1VCSkVDVCBMSU5FIChjb3B5IGV4YWN0bHkpOiBSZTogW0JVR10gaXB2czogcmVw
bGllcyBvZiBhIGNvbm5lY3Rpb24gbGVhdmUgd2l0aCB0aGUgYWRkcmVzcyBvZiBhbm90aGVyIHZp
cnR1YWwgc2VydmljZSBhZnRlciBhIGNvbm5fdGFiIHJlc2l6ZQo9PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09CkVWRVJZVEhJTkcg
QkVUV0VFTiBUSEUgVFdPIExJTkVTIEJFTE9XIElTIFRIRSBFTUFJTCBCT0RZLgpDT1BZIEFMTCBP
RiBJVCwgRVhBQ1RMWSBBUyBJUy4KRE8gTk9UIENIQU5HRSwgU1VNTUFSSVpFLCBPUiBSRUZPUk1B
VCBBTlkgT0YgSVQuCi0tLS0tLS0tLS0tLS0tLS0tIEJPRFkgU1RBUlQgKGNvcHkgZnJvbSBoZXJl
KSAtLS0tLS0tLS0tLS0tLS0tLQpIaSBKdWxpYW4sCgpZb3Ugc2FpZCB0aGUgTkFULWNvbGxpc2lv
biBwYXRjaCBpbiB5b3VyIHJlcGx5IHdhcyBub3QgdGVzdGVkIHlldCwgc28KSSB0ZXN0ZWQgaXQu
CgpTZXR1cDogdjcuNC1yYzcgd2l0aCB5b3VyICJbUEFUQ0ggUkZDIG5mIHYyXSBpcHZzOiBmaXgg
Y29ubmVjdGlvbgpyZXVzZSB3aXRoIHRoZSByZXNpemFibGUgaGFzaCB0YWJsZXMiIGFwcGxpZWQg
Zmlyc3QsIHRoZW4gdGhpcyBwYXRjaApvbiB0b3AuIFR3byBuZXR3b3JrIG5hbWVzcGFjZXMgZm9y
IGNsaWVudCBhbmQgcmVhbCBzZXJ2ZXIsIHR3byBOQVQKdmlydHVhbCBzZXJ2aWNlcyAoVklQMSwg
VklQMikgc2hhcmluZyBvbmUgcmVhbCBzZXJ2ZXIsIHJyIHNjaGVkdWxlciwKaXB2c2FkbS9pcHRh
YmxlcyBOQVQgYXMgaW4gdGhlIGJ1ZyByZXBvcnQuIEkgd3JvdGUgYSByZXByb2R1Y2VyCmZvbGxv
d2luZyB0aGUgc2NlbmFyaW8gaW4geW91ciBhbmQgRGFuaWVsJ3MgbWVzc2FnZXM6IGEgY2xpZW50
IG9wZW5zCmEgY29ubmVjdGlvbiB0byBWSVAxIGZyb20gYSBnaXZlbiBzb3VyY2UgcG9ydCwgdGhl
IHJlYWwgc2VydmVyCmNsb3NlcywgdGhlIGNsaWVudCByZWNvbm5lY3RzIGZyb20gdGhlIHNhbWUg
c291cmNlIHBvcnQgdG8gVklQMiwKcmVwZWF0ZWQgY29udGludW91c2x5IHVuZGVyIGxvYWQgZm9y
IDMwIHNlY29uZHMsIHdoaWxlIHdhdGNoaW5nIHdpdGgKdGNwZHVtcCBmb3IgYSBTWU4tQUNLIHdo
b3NlIHNvdXJjZSBhZGRyZXNzIGRvZXMgbm90IG1hdGNoIHRoZSBWSVAgdGhlCmNsaWVudCBhY3R1
YWxseSBjb25uZWN0ZWQgdG8uIEkgcmFuIHRocmVlIHZhcmlhbnRzIG9mIHRoaXM6IG9uZSB0aGF0
CmZvcmNlcyBjb25uX3RhYiB0byByZXNpemUgb24gZXZlcnkgY2hlY2sgKGNvbm5fbGZhY3Rvcj0w
KSwgb25lIHRoYXQKb25seSBsZXRzIGl0IGdyb3csIGFuZCBvbmUgdGhhdCBob2xkcyB0aGUgdGFi
bGUgYXQgYSBmaXhlZCBzaXplLCB0bwpzZWUgd2hldGhlciB0aGUgYnVnIG5lZWRzIGEgcmVzaXpl
IGluIGVpdGhlciBkaXJlY3Rpb24gb3IgaGFwcGVucwpyZWdhcmRsZXNzLgoKVW5wYXRjaGVkICh2
Ny40LXJjNywgbm8gaXB2cyBmaXgpOiBtaXNyb3V0ZWQgU1lOLUFDS3MgaW4gYWxsIHRocmVlCnZh
cmlhbnRzLCA3NzEgdG8gMTIyMyB3cm9uZyBvdXQgb2Ygcm91Z2hseSA2MDAwIHRvIDcwMDAgcGFp
cnMgcGVyCjMwLXNlY29uZCBydW4sIHJlc2l6ZSBjb3VudHMgKGNoZWNrZWQgaW5kZXBlbmRlbnRs
eSB3aXRoIGEga3Byb2JlIG9uCmNvbm5fcmVzaXplX3dvcmtfaGFuZGxlcikgcmFuZ2luZyBmcm9t
IDIxIHRvIDE2OSBkZXBlbmRpbmcgb24gdGhlCnZhcmlhbnQuCgpXaXRoIHYyIGFuZCB0aGlzIHBh
dGNoIGFwcGxpZWQ6IHplcm8gbWlzcm91dGVkIFNZTi1BQ0tzIGluIGFsbCB0aHJlZQp2YXJpYW50
cywgd2l0aCByZXNpemUgY291bnRzIGluIHRoZSBzYW1lIHJhbmdlIGFzIHRoZSB1bnBhdGNoZWQg
cnVucwooMjEgdG8gMTY5KSwgc28gdGhlIGZpeCBpcyBub3QganVzdCBoYXBwZW5pbmcgdG8gYXZv
aWQgcmVzaXplcy4KClRvIG1ha2Ugc3VyZSB0aGUgTkFULWNvbGxpc2lvbiBwYXRjaCBpdHNlbGYg
d2FzIGRvaW5nIHRoZSB3b3JrLCBhbmQKbm90IGp1c3QgaXRzIHYyIHByZXJlcXVpc2l0ZSwgSSBy
ZXZlcnRlZCB0aGlzIHBhdGNoIGFsb25lLCByZWJ1aWx0CndpdGggdjIgc3RpbGwgYXBwbGllZCwg
YW5kIHJlcmFuIHRoZSBzYW1lIHRocmVlIHZhcmlhbnRzOiB0aGUKbWlzcm91dGluZyBjYW1lIGJh
Y2sgaW4gYWxsIHRocmVlICg5MjMsIDM1OSBhbmQgMTAxNiB3cm9uZwpyZXNwZWN0aXZlbHkpLCBj
b25maXJtaW5nIHRoaXMgcGF0Y2ggaXMgd2hhdCBpcyBuZWVkZWQsIG5vdCBvbmx5IHYyLgoKSXQg
YnVpbGRzIHdpdGggVz0xIGFuZCBubyB3YXJuaW5ncywgYW5kIGNoZWNrcGF0Y2gucGwgLS1zdHJp
Y3QgcmVwb3J0cwpubyBlcnJvcnMgb3Igd2FybmluZ3MuCgpUaGUgdGVzdCBzZXR1cCBhbmQgYW5h
bHlzaXMgd2VyZSBwcmVwYXJlZCB3aXRoIHRoZSBoZWxwIG9mIENsYXVkZSwgYW4KQUkgY29kaW5n
IGFzc2lzdGFudC4gSSByZWFkIHRoZSBwYXRjaCwgYnVpbHQgaXQsIGFuZCByYW4gZXZlcnkgdGVz
dApteXNlbGYuCgpUZXN0ZWQtYnk6IERhdmlkIEZpc2sgPGxvcmQueGlkaW91c0BnbWFpbC5jb20+
Ci0tLS0tLS0tLS0tLS0tLS0tIEJPRFkgRU5EIChjb3B5IHRvIGhlcmUpIC0tLS0tLS0tLS0tLS0t
LS0tCg==
--000000000000e3220406630eeb12--
