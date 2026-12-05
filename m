Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796458864;
	b=Bc+0sA3B5Hxn7ZmA9A5xIT59loAiNQUCxZCygh1SUsg0ObwLqvfB7dthY24pB6A1XuHi
	 rtg80lUZY7HU9YUusNDdifv+wQKctBolYslC75TORuw7X58QeKvkLEFx1XrRRnFFGU3kU
	 9w+t/UMf43X+Ls/fUPRQZ24Uo5BwEWu3115P+rIdN6OpjKvQGKQhXOtz77SiakQu3AEoz
	 3JH1ua7plDHw5i+fs1qt6yXwLtKGt3ROJ6nXZ9cMXR/9qVHwr/eiHvY24mF+oJo1y/4u+
	 mOpNShYPgscayp6338eKJZ3MCPFONROBdlHD1yMKANPNTkZaZ+uH9pdsXSlOcJsBOGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=tB43qPt2PNLCWZ8nQ/AEC74e3hw7X3opo5mK/OcGvr8=;
	b=h+4FlewqzHKanpQbL6yKH04f1Q2Mw6hmumN3okyGOezxaK2HvzHBOiPlUD0IVxfjI6TB
	 Vyd16kzQ9L3hQxjfuCms7LZl5uHEY0VZZ3K9PrOaYl3Se9wIshOsvZbZqj1AGj8iiaKoq
	 q6ldXUemn2hauxMIkGRwZhMuc0LV1bDfHzfDgFyTbLIZ1e233dBiA60VaxTe1QtaEkFdt
	 HmV6gP6g1ujFjevJwXVQmliF4iHij+fXEDCXwiRvv8zqWAqrQOh0H1vquROqrKMFkvMmX
	 GW+GWgsfbAU3PtO2MF7+lCxgea1Tmy1W3+aza6x8OJ0bJMueyJXKbzmC3jWRdnKda6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XoL/nsBd";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61EE8606A33A
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 08:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61EE8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XoL/nsBd
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8ddcf080ac9so910423b3a.2
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 00:21:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796458864; cv=none;
        d=google.com; s=arc-20260327;
        b=C2TKu5/lX/4IdiXUsrPfyye0zhuTYGoc8byI58G0+xB+Vqu3Zmc3T+qp44VzhC3LiD
         G3LtvL6PNhR1iK7tEK34Y38Az4HSWLSsowTbCK94zBlo5gk1KJ7R4++NjBPz5SqL2ip+
         ZnXh4PFjNbh95Vl85Xqc03R2MsxghOj0kBKH5FTiB3rJGHqFK9qBebOkKue2XJJIR0mj
         WK4nhBM0FHVnT47XrPxMf5GGJ4nsCih5yOKRrV8GJ7Jb6iOV+gRlFOyw5BI/XHMLwe+4
         UbZTHXJfxdQp216Rq2Lw1JJYr/8RGCaNxqUtebjVXciPN+TVFPSLKgTKK9BJresxM4k3
         vnBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=tB43qPt2PNLCWZ8nQ/AEC74e3hw7X3opo5mK/OcGvr8=;
        fh=FpIL4h8HE/xIJjY63QBT268a4IYzLDkkfV/iyJ5UocI=;
        b=F38VwjuhTWxrIBYnj2mWUgibu8+epAA0YHJQKDitr96HM1toU1QfPfKG9WIpTrxyFO
         U2VELI03RyWvIQSY5iuHdT2/53n2DAaa3bIYfziZ8pfUHEyBHkiQZtfOXe8iBb78/skD
         Z/n5s0JivAnqjHkVPF1tj+I0h49MOlW2DbR3MZqcRRHvguPfohZrXqhNF+qb8+fUBKlr
         zX2Xbe7vQj546hNeRaqVHbE2u5aBxqQ9aqMCgxp7qUXgLAizbArqhXPN8glyd30nL7wC
         mmVP8x/swlnYj+ZZWNZ9in00smgGRVfjMH9g+ZIIpPbSD98/w3fH+5mB8QRyPZEkDtcW
         mXsA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458864; x=1797063664; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tB43qPt2PNLCWZ8nQ/AEC74e3hw7X3opo5mK/OcGvr8=;
        b=XoL/nsBdLA4qgAtVBsbthkrl2EiCMWi1nQ1YhclXm0vXaJ8tmTXYePCbcLS7MMUwj2
         Fwhu4Ulxn5Cgi871CeSpFOFjnEl8jf3escepR9820DNmy9QhGRBkzoev7+Sh9HowdQua
         3VtXUgwA1p3gJ+OLqinmjkb8xQ0/2YNNNQFIprKuWIHyRTtpWOloNxMBej+JvpPa1qWU
         53phhvq8NWddG0itHliagYvmSe4OjBBYv6CWuwkYySI5M9sBvWU8r8toNBm+my0wfT4b
         G4sdsqqHygBf4vMfblL73FgrtZeNMaWV/O3ygOT3kT9GtOvFEmIDvjqyBxjQ9QWzIj0c
         kMng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458864; x=1797063664;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tB43qPt2PNLCWZ8nQ/AEC74e3hw7X3opo5mK/OcGvr8=;
        b=YCn6aSdHa5JF14WNufdRqGyKnR8RGe7DCgihbMrglnAAa43LV0L92f1RT4cq9jP7OO
         yZIUENNf83NqueCqB3Ktg3Zyq4W3rNcVuC6ZerYetMOxGcsGoR7PWks7ysRAwdYKgg8b
         vj/35Ja3vRGat7bTl5/KFeeJySbBPjsqhhAOPGSL6WourgCOGGpcI4fOWvPOTlU5K6ul
         1d+xIumOUnWmqk9wukIm8HqURRIncdjZdCDEyIZfJ/m+zAqGwOcSFfMJNsVU4SfYaGgP
         ikczi4PRpiL43CiAuzpMdrLRG0rmdiB/utrpMJtuUn79Gpjfz5TtPPQe27hUIuhtGERP
         B4Jw==
X-Forwarded-Encrypted: i=1; AL+hErEqISyijCj1Hboa6F5GQTm40dSu37qGqTNpoP3BHInqdSvkj+pZzSOVAuR835Vxfk+6fQmHRsY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLTlyqAXzjr8HEm8PbkEI/6sai5RODdllJ/RMaEtyeD/lLOeS/
	HW+dmSzTKGJyOxHAjHGXgt6FgO/2fARCiKsD0jxGrk3m3iizsoOcDlzAiljulOGBI3GcDIu3rsG
	cAiMBOkqysqMkfqjPw9P7wvwne4NMsJA=
X-Gm-Gg: AZFdTZeK7DU3lfqwg+FnA/5qL9xDbFk8557SY6MNAA1Dfw6jpp4fhupeGKT3KEEJw3b
	jNMOhjXfpT66zAxMIOlEeVKuHistN5of/3i24x8jpx81jhuCBrdgoJSvw2FGlnBeSkJIK/Bhs4c
	jhGdIKyTC84MPgooFgUmlqrG8+2qL6kgiiOynxShoyGKB4CEzg1vixaKALuQRCOUz4iJQ3+PQpW
	YGQ3Lbg+ARPA5+K9BdDbrxUhE389k7b2fjXz0R+t0fiSnRTpfgj8ZmawRR1/8RBmif6M753on0k
	x0TCs3c2LKIqchsEuI16KZuN3hcHO1PxH0YSc9vfniAB0qiv4wRUJGerP+M1hwt+naLtrBK109b
	2Xyaxt6RUthIgC6HSrbuRSft25EAXHXQulLw34W14Do5YkS5l9kDQya5IWhfTSHx5/HY=
X-Received: by 2002:a17:90b:524a:b0:3b5:35eb:5e89 with SMTP id
 98e67ed59e1d1-3b5e06481cbmr4192766a91.37.1796458863758; Sat, 05 Dec 2026
 00:21:03 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-veth-napi-rt-v1-1-02b900f75067@gmail.com> <179645816504.3146.9790849691773053454@kernel.org>
In-Reply-To: <179645816504.3146.9790849691773053454@kernel.org>
From: Florent Carli <fcarli@gmail.com>
Date: Sat, 5 Dec 2026 09:20:51 +0100
X-Gm-Features: Aa3M54q9dRYHJ7WEzJcQD7BDfoeESQ3xL5FB94kV4XLZpXznskU3pSlKKsv4VvI
Message-ID: <CAJuRqcDmAWpp9Xjy3RXh6oZJX5LqwOGwfwoJ5XO_o-TPt+U0ZA@mail.gmail.com>
Subject: Re: [PATCH net] veth: disable preemption between the NAPI mark and
 its wake-up
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, bigeasy@linutronix.de, 
	clrkwllms@kernel.org, rostedt@goodmis.org, ast@kernel.org, 
	daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com, 
	sdf@fomichev.me, netdev@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	bpf@vger.kernel.org, toshiaki.makita1@gmail.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> - [High] With non-threaded NAPI on PREEMPT_RT, the veth fix does not
>   remove the priority inversion the commit message describes.

Right. Without threaded NAPI, __napi_schedule() only queues the NAPI on
the producer's CPU, and the poll runs when that producer reaches
local_bh_enable(). A preemption anywhere in that BH section holds the
packets of the other producers, before or after __napi_schedule(). The
patch only helps with threaded NAPI, where __napi_schedule() wakes the
NAPI thread. Sebastian made the same point.

> The veth_poll() hunk seems to have the same problem.

Agreed. Without threaded NAPI, the re-scheduled NAPI is served by the
task that runs the poll; with threaded NAPI, the thread re-schedules
itself. I will drop that hunk.

> Could the comment on veth_napi_schedule() and
> the commit message be limited to that case? Or does the non-threaded
> case need a different approach, such as covering the whole BH-disabled
> section, or requiring threaded NAPI on PREEMPT_RT?

v2 will limit the comment and the commit message to threaded NAPI.
Covering the whole H-disabled section would make the transmit path and
the poll non-preemptible, which PREEMPT_RT is designed to avoid. On
PREEMPT_RT, any NAPI that is not threaded runs in the softirq of the
task that scheduled it, at that task's priority; threaded NAPI is the
way out, as the backlog already does on PREEMPT_RT. Requiring it for
veth would change behaviour and belongs in net-next, outside this fix.

Sebastian, unless you see a reason to hold it, I will send v2 with
these changes on Monday.

pw-bot: cr
