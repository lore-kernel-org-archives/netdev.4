Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796084377;
	b=Pbf/5izy2N+HrSg5ZO5O0IsfMjbt4RfjA4uBW9bw0FXewWJrLDLR981KHEE+10gUblWj
	 qVsZ0LLnL8jESSl/1Sp8cNlQ2u7AnVfR51bFEG8UPo+OAHlw9rUfRtABPojBQ4slhXZfw
	 +FJLC388SPKmhz/U6VwM9CzP9wa6hRsav6/y8M6C7CKGyEeNOMZOFBytCUbjf+EPBhI14
	 5Ay0CdQQ0IlgnMXnxhKsZhfesbUiSPnfGmAje0f0Q2cdfYIR8fKOCNy1ZQNizQbm12lCH
	 jwpr+B5rg/hdSb5GAAQgvtAEaSvoT8S8d7i2fI6PTsmuS0W53ptqP87ULB2lp5k7e/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796084377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=LQICodlXh2p8AliFWD9vma+7Kdaw+lThDzlcTxOhaQI=;
	b=Pv4cbrMtcLcIi3xlv9GSKCMJf/o82nhPHnHL9ZlAxgp72pw4wWN9M3oIjPFUkYYy/7S5
	 KLYDicXj7Rl8uk0fCmsi0vN2a8ssplq6tk/ZCwJqrK+wgBN8/kafziTGLKbi8NOuSO98g
	 l18Gd3gHexh99a5rnHB1hjBX+7KiXOn/zUF8h6eTWjZ7o30ob5oYMlfB+8kYeww3BSnMs
	 28mg7nO+LMpHu9e1D37VexKWu7N0VB2+VhACqb0ENY0svCUcnwXG9MvQTZzGIEylSwdUG
	 4Iz1azQttEdBYBtY1yLTCXr1uibXiM/1Z5g1mmgSgSFOHqhHsWQ6ivTdUEw8DQb2BKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p7NJivji;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C991606A329
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 00:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C991606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p7NJivji
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f14314e32eso12690695ad.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 16:19:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796084376; x=1796689176; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LQICodlXh2p8AliFWD9vma+7Kdaw+lThDzlcTxOhaQI=;
        b=p7NJivjiiHgcSRyiE61l0//1CTEzcsphCiphUVicVXBDO2fTBTUlVGutLMDOLuhE/Y
         6Vah/goaev92cXc+7HYpiwH7S+DiMPFLdykvM58BpflXBIX/z06TyOVNZxTOTj0ezOS3
         c9dbVtf6x77+w52pPLgWpgGBJHNPRfMtPc92lFaxPuYBxB6EvafN7/gTXb8O8ii1wK1m
         Zzwje/CldWl12Tiy60Ss3QDWfA1w8bH48GID8hsZDE7efbXcyeMlll/6VOWkCtDpmKZZ
         0RDBGINS8i6ZxjttyU7UdqT1zCpwBr8P96GXwcAa0aiOsppiUm3ebYV39MnaACD3OkmJ
         Gl5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796084376; x=1796689176;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LQICodlXh2p8AliFWD9vma+7Kdaw+lThDzlcTxOhaQI=;
        b=lvVFeLE7yh7pgtk3yxn1Leg6a4WuP/4JHva2xt73y9fTKoxFLY0KNLsaJxFJ4dDzxd
         gpC8wbmN8vPwwrYRaJ8s90PEXgqc9larPev8r97OXTr3Vp9q6T/llZbUgVUdEH8Meffb
         bcyG9ECoviYv2G6HH6FSFeKEfTXtgZFiNUGOJJF+/MwAEl4dSQNDsBX1AZ79faiAURRn
         3p1F1GEto0FdSqTZZM+Lmt4uNNddEld4WRH8uIaWwSJAIVh6meONh8s5duToyvcqIShx
         8McGHL91rY77Onx4KWi4VxGXbSrNlC6i55E0sx85wB3RSo6da1ExIdT01HgadR9lm8IQ
         r3QA==
X-Forwarded-Encrypted: i=1; AL+hErFtb0c/Wb5NRYSesGTn/s3JslGYfFb3teVaUZ9oySlh0DHAT9Po15zng2mZ2agBmTDAhFg28I8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rvr6mlFgFpJwZfizhk8GBW5X73pu0RxsT2eVLuTSDyILb/e+E
	5enidMamSyHSM1VT/JSAM2Z/jqB1y7ZRPdAdy0g8HSGVNh6JLgOxCiXZHFE4asjCzGPnJObOYQl
	e60BRZw==
X-Received: from plog24.prod.google.com ([2002:a17:902:8698:b0:2f0:2741:753a])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:32cc:b0:2f0:2e6d:f2e5
 with SMTP id d9443c01a7336-2f03f1c08bamr373672785ad.41.1796084375518; Mon, 30
 Nov 2026 16:19:35 -0800 (PST)
Date: Tue, 1 Dec 2026 09:19:35 +0900
In-Reply-To: <da0323dd-441a-46a6-ad9a-39def5fc08dc@linux.dev>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261123-net-mptcp-misc-fixes-7-4-rc5-v1-0-278042217e8d@kernel.org>
 <20261123-net-mptcp-misc-fixes-7-4-rc5-v1-10-278042217e8d@kernel.org> <da0323dd-441a-46a6-ad9a-39def5fc08dc@linux.dev>
Message-ID: <aw4Q1x1eN4yPZ8ZH@google.com>
Subject: Re: [PATCH net 10/10] tcp: do not pass a BPF reqsk to an MPTCP listener
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
	Christoph Paasch <cpaasch@openai.com>, Florian Westphal <fw@strlen.de>, netdev@vger.kernel.org, 
	mptcp@lists.linux.dev, Davide Caratti <dcaratti@redhat.com>, Chris Mason <mason@kernel.org>, 
	stable@vger.kernel.org, Neal Cardwell <ncardwell@google.com>, 
	Martin KaFai Lau <kafai@fb.com>, Daniel Borkmann <daniel@iogearbox.net>, Alexei Starovoitov <ast@kernel.org>, 
	Martin KaFai Lau <martin.lau@kernel.org>, bpf@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Fri, 27 Nov 2026 19:10:01 +0800, Jiayuan Chen wrote:
> 
> 
> On 11/23/26 9:24 PM, Matthieu Baerts (NGI0) wrote:
> > From: Chris Mason <mason@kernel.org>
> > 
> > A slab-out-of-bounds write and a panic can occur if a tc BPF program
> > that validates SYN cookies assigns an ACK to a TCP listener, and the ACK
> > then goes to an MPTCP listener of the same SO_REUSEPORT group.
> > 
> > bpf_sk_assign_tcp_reqsk() attaches a plain TCP request sock to the skb,
> > and returns -EINVAL if the program passes in an MPTCP listener. But
> > inet_steal_sock() and inet6_steal_sock() select a listener again from
> > the SO_REUSEPORT group of the listener that was passed in, and the
> > result can be an MPTCP listener.

Hmm... do we want to support this setup ... ?

Maybe only useful when someone wants to migrate TCP to MPTCP gradually ?


> > cookie_bpf_check() then passes the
> > request sock to mptcp_subflow_init_cookie_req(), which writes to members
> > of the larger struct mptcp_subflow_request_sock, so the writes can land
> > in the next object of the slab.
> > 
> > The fix used here is to drop the segment in cookie_bpf_check() if the
> > listener is an MPTCP listener. The connection then fails, instead of
> > corrupting the memory.
> > 
> > This issue has been found with the help of an LLM, and reproduced in a
> > VM, with the reproducer shared with the original version of this patch:
> > a tc BPF program validating SYN cookies -- the one from the BPF
> > selftests -- and an SO_REUSEPORT group with a TCP listener and an MPTCP
> > one, the latter being selected. With KASAN, the original version of this
> > patch reported:
> > 
> >   BUG: KASAN: slab-out-of-bounds in mptcp_subflow_init_cookie_req
> >   Write of size 1 at addr ... by task python3
> >    mptcp_subflow_init_cookie_req
> >    cookie_bpf_check
> >    cookie_v4_check
> >    tcp_v4_do_rcv
> >    tcp_v4_rcv
> > 
> > Without debug options, and with request sockets of half-open connections
> > next to the corrupted one, the kernel panicked a second later, when the
> > timer of a request socket fired:
> > 
> >   BUG: kernel NULL pointer dereference, address: 000000000000058f
> >   #PF: supervisor read access in kernel mode
> >   #PF: error_code(0x0000) - not-present page
> >   Oops: Oops: 0000 [#1] SMP NOPTI
> >   CPU: 3 UID: 0 PID: 0 Comm: swapper/3 Not tainted 7.4.0-rc1+ #1 PREEMPT(lazy)
> >   RIP: 0010:tcp_syn_ack_timeout+0xd/0x30
> >   Call Trace:
> >    <IRQ>
> >    reqsk_timer_handler+0x22e/0x500
> >    call_timer_fn+0x2a/0x140
> >    __run_timers+0x1f7/0x280
> >    run_timer_softirq+0x49/0xf0
> >    handle_softirqs+0xfa/0x300
> >    __irq_exit_rcu+0xb5/0xf0
> >    sysvec_apic_timer_interrupt+0x73/0x80
> >    </IRQ>
> >   Kernel panic - not syncing: Fatal exception in interrupt
> > 
> > Fixes: e472f88891ab ("bpf: tcp: Support arbitrary SYN Cookie.")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Chris Mason <mason@kernel.org>
> > [ Shorter comment. Commit message: how the issue was found, its
> >   symptoms, and that the connection then fails. ]
> > Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
> 
> 
> Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
> 
> 
> Actually, we still have a few issues with bpf_sk_assign semantics...
> 
> > ---
> > Cc: Neal Cardwell <ncardwell@google.com>
> > Cc: Kuniyuki Iwashima <kuniyu@google.com>
> > Cc: Martin KaFai Lau <kafai@fb.com>
> > Cc: Daniel Borkmann <daniel@iogearbox.net>
> > Cc: Alexei Starovoitov <ast@kernel.org>
> > Cc: Martin KaFai Lau <martin.lau@kernel.org>
> > Cc: bpf@vger.kernel.org
> > ---
> >  net/ipv4/syncookies.c | 3 ++-
> >  1 file changed, 2 insertions(+), 1 deletion(-)
> > 
> > diff --git a/net/ipv4/syncookies.c b/net/ipv4/syncookies.c
> > index 89169c82431c..f39600ee3f17 100644
> > --- a/net/ipv4/syncookies.c
> > +++ b/net/ipv4/syncookies.c
> > @@ -312,7 +312,8 @@ struct request_sock *cookie_bpf_check(struct sock *sk, struct sk_buff *skb)
> >  	skb->sk = NULL;
> >  	skb->destructor = NULL;
> >  
> > -	if (cookie_tcp_reqsk_init(sk, skb, req)) {
> > +	/* reuseport can pick an MPTCP listener: req is too small for it */
> > +	if (sk_is_mptcp(sk) || cookie_tcp_reqsk_init(sk, skb, req)) {
> >  		reqsk_free(req);
> >  		req = NULL;
> >  	}
> 
