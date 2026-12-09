Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796783368;
	b=M35ley7kxiHCzgg+Nlygh9GIlMd1xdAKScWmtVV3vRW60Qo6LYVYjkXt7H7/+lMh4GKl
	 +yeAoit6DUBuKxbhRVtd1o/tk+GjOA2AGaVzSQ0Qo7mjfNyIH7IU6LRd2CRjYi193o+dg
	 6PaXlaZrcekg0Pv63F5+i6eiAzazjJ+iLueQgP98J0Gdz4vWd+vitGKrzqFyKWIfC4XWJ
	 1R6FCz61tN21cAiLzZCxH+tMksQ1cvSadrQ2SwcGDFZ7dhFtdF9LPC20OOlwaPaFuZxV9
	 hOP5+eBjOPgXh57rObvtHsIjq+DX/ag4eeNtMMBqIkMvLRpFnOzgOd9OkKCh16vVK9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=R2yfA8nEOwcW35Q8vUjMcWOv3UT+wG/gA/EsfxinhJQ=;
	b=2IQOBQA0dqPciDxxQCLAUW2pYsjB/M+Yoz8bVMrKmUbwHUL/MGBJ1dfeYKc8uL1ZFJaV
	 Q5lybIrl730+gf0bTRLr7/u0uqIATGkoZDmwkB5QpAjUSO6XdxHONGT4S784E9nnKebGH
	 Zo7ceNWqX6pyuPchlYxdVpTrbK+Gc/t+1MPvmhUQ0BBEdxULYzt5a0boq7Fsa42+dzmYz
	 Yk5ft3Ansn1R8pTMV0u7o3TIj4QzNlyUHfpmtKlQJwUu0oD+UAt3b7fRixiKkQDDEJprU
	 wx68ojB4yFd6Mx4l9N/PoNuq4RWrHeGSR3DMtvpjeXAdfqdBrUQRE2fKMM93kV+lyLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0N/m8mYi";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E639B606A32F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 02:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E639B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0N/m8mYi
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b02c6ae58cso2688361fa.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 18:29:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796783366; cv=none;
        d=google.com; s=arc-20260327;
        b=Oq+BHnKnyzXFv9O43XN1reJMn1iQBmAizKXB31mspesvjgVQgKTumje4o12mieaUFy
         mabm5qVpUuq6AmalEh5R/BZwKM3TQSLCKXQgohtoT9OpVBeQVjdhkmC1Qc7gOW1ds2M4
         7fiSNAXmgA//OH9EFoBOra8FeLBNo8cffWtaRne6M2dpnlOwo0eMfZB7Y5aQfcgW79QC
         X3uoygy7ezLkx8F8Ur7n6xItsvKoh1xVjVg5z6iAPec/YnxPlecmImc+zV0V9s2sTGvX
         AYtx6Ls51OU11cjH/4KGDp7AgRxdqBRY192rKoNe72NSaDrBsD2pw7OLlK5vZvtLTCNS
         R96g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=R2yfA8nEOwcW35Q8vUjMcWOv3UT+wG/gA/EsfxinhJQ=;
        fh=+PXDMt0vXMQCvD0eLtN0kSu3hzDAkAqPiD6x/znenUo=;
        b=AsmWWl6QPYoe6ho29jihZkooWTGTqKmTV9eUWRSbqiM6k4aqP7OPW2GnsYe2hQ4iJp
         awZwPzr9AOXhZczgNWaM4JeFLpcgDlhmdvOyyCJr+qoUptemcydZi2UrNR1Mwh0yiq/1
         4UgYgcs/dDrNyhlrhEYA252e3m+ITADQytF+eBnBZfXRpWfS8FlXdl1mUpF7TsGxkTJh
         7MgTK+Se9BOoXdUmRJ1QOo3rvmlmT30JHjFGcaYRmOnHUGwYL0pcbXeC0Ig3efoMwGX1
         vIhQVRypuX2Epfl6bDFmk1jCli+VoReyB0TSj2qLbKpLoxCWEXkTbLeJlv082YqP5407
         qjKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796783366; x=1797388166; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R2yfA8nEOwcW35Q8vUjMcWOv3UT+wG/gA/EsfxinhJQ=;
        b=0N/m8mYiPXAH0rjuA5lRfDzaoS/GCWC86A3jnIw6wHqnCOTI99xvujkSRA4AmvCXzu
         Bj9mtF9o/CTUkBwKeT8kx8fAiD3d/sXy2ewMhcJF0IHxW+3mUc1M2fidLLW9QC/n+ZU8
         ZbkoqgEI16i6/X7Yws7aL0Zz8/gGn6VBpd9NiYOIUu0fzClPq61veCEvnFD5y0lJ1gaf
         96LCDs7dNMv+71bRUEE4JwC1HHFXbOKUXohMk8d4C+f4S1TEAtoqqQp9sJZ5rbwiuA/H
         C2QtXIENY7O6c3AxaGeDjVl1JDe8sD6Z55C63LXFLt/Gm6Zjx3FLpk4vz+9EDVqPusDd
         r5yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796783366; x=1797388166;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R2yfA8nEOwcW35Q8vUjMcWOv3UT+wG/gA/EsfxinhJQ=;
        b=Mc7xZYyetkNv2+Ty9S1zFcO/drlUW+/UeOYuXe1DDzlL6QqaSw8PgVnFRkUJOh4NfH
         tBZRVUIFSDXi2f3zsYZUNI7dSl72Olm0cHAluDOxyLQ+mTrdmQpFIcD7Wvmc0dCrfqa7
         ciV7vz6fbhxTJCutN6R0Jn5wV/WufCvkR4PDVJJnD03ZZvM892sn2ZAO1BAy5K6kZLJI
         O9xPAuMhAlJRi5eQaUPBFqFTTFXqmLosoKCxlOQ1Ngd4fHFEY7qvnxqoKoCvrCrLf5Xj
         qZQ9Ak3wtGy11/J2o8LXjs6Oe/McEMXtrjsLEI3l7rC9wA/xZ6KRqYLm+5oz1VRyb658
         +ZPQ==
X-Forwarded-Encrypted: i=1; AL+hErFyZc54lv00x6QN+KRVLUTeTa1gWaBPJQLMGLF1HSsWJUPyHa9foGRCxDUp9RF6XT/k/CHrd7E=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4TghJbFjbCcA3T/PIBhX1ejTN78a1cN1931qxC9e2nsUrkAKb
	RTgqMjAfYYiLn2u/HkvF/US99cWRkRlguhwasSuaOSYG/Tzwf3TKaJOOBQ7U2CS63w0foNwanA+
	crJp57uH+x3Sh/780JLDQ4M/CDFPJrWA=
X-Gm-Gg: AZFdTZdFFJ0n3JvIjiuezkcqBDoT0hUZcdtW3p1mvNUyXawOnVRhu+W6hymufZJH2Ot
	k+z0E+tBj2oSkHQk3qpJqmgNyuuPdA3/xsuWXAzv8wh1ieiDqW8J1hglQgCjfbCEPpv7wAxMXh/
	WDrjN4iXK65pUcPCR/AdyBbJNdFHyZse0/rDSHvE9WaZb2I5hYFG3j6ZM5bEtDwH9bYq/BUIsIW
	O9HiV+g78eDDYMLp4CzhSQoCfJKKMCQjlkCxaa527mbmusyuSxSNVz+Mn+hIDcAJQJ2RdSub5/t
	FtCUyTjio4sp4Nw7k08KLTVZPdYZG5/+tNu0h/2gMaChxODunDtxC1/6TYEmopBKq63fCtG3G2L
	1/D583QSi5cUxvGQHozpfZOrdP147Z3/x4+AbabzU18hO/DZDUxk/7grZ03Oa2eY7ETq60z7fFh
	tnyW82BAxlnzXGI7kvPtF081V6F7a0ixzC8o5sE79i7u2zFcDoeGA=
X-Received: by 2002:a05:651c:a335:b0:3ae:7d51:5e5a with SMTP id
 38308e7fff4ca-3b044a68a4fmr2195561fa.26.1796783365719; Tue, 08 Dec 2026
 18:29:25 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207160128.3797634-1-bjorn@kernel.org> <179674903763.3148.13566808327437959843@kernel.org>
In-Reply-To: <179674903763.3148.13566808327437959843@kernel.org>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Wed, 9 Dec 2026 10:28:47 +0800
X-Gm-Features: Aa3M54r2fJVgYm16_oOCxpnM8ApeTtSQpq8nDDhgUO75ZSXOm9-nhb-nGZjtmBk
Message-ID: <CAL+tcoDU05weNi=5OVNBRAQUG-eyKMY_v-c7P6=Xf1=P1v+04w@mail.gmail.com>
Subject: Re: [PATCH net] xsk: Annotate the lockless accesses of cached_need_wakeup
To: netdev-bot+sashiko@kernel.org
Cc: bjorn@kernel.org, magnus.karlsson@intel.com, maciej.fijalkowski@intel.com, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org, 
	john.fastabend@gmail.com, netdev@vger.kernel.org, bpf@vger.kernel.org, 
	sdf@fomichev.me, horms@kernel.org, jonathan.lemon@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:57=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 (1) =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The patch assumes cached_need_wakeup has one writer at a time.
>
> Pre-existing issues:
> - [Medium] In xsk_set_rx_need_wakeup() and xsk_set_tx_need_wakeup(), the
>   user-visible ring flag (fq->ring->flags or xs->tx->ring->flags |=3D=E2=
=80=A6
>
> --
>
> xsk: Annotate the lockless accesses of cached_need_wakeup
>
> This patch changes the stores to pool->cached_need_wakeup in the set and
> clear need_wakeup helpers to WRITE_ONCE(). The readers in __xsk_sendmsg()=
,
> __xsk_recvmsg() and xsk_poll() now use READ_ONCE(), and xsk_poll() reads
> the value only once. It targets a KCSAN data-race report between igb's
> NAPI and xsk_poll().
>
> > diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> > index 48a835e535188..df195d31e11ff 100644
> > --- a/net/xdp/xsk.c
> > +++ b/net/xdp/xsk.c
> > @@ -54,7 +54,8 @@ void xsk_set_rx_need_wakeup(struct xsk_buff_pool *poo=
l)
> >               return;
> >
> >       pool->fq->ring->flags |=3D XDP_RING_NEED_WAKEUP;
> > -     pool->cached_need_wakeup |=3D XDP_WAKEUP_RX;
> > +     WRITE_ONCE(pool->cached_need_wakeup,
> > +                pool->cached_need_wakeup | XDP_WAKEUP_RX);
> >  }
> >  EXPORT_SYMBOL(xsk_set_rx_need_wakeup);
>
> [Severity: Medium]
> This is a pre-existing issue and was not introduced by this patch, but
> is there an ordering problem between these two stores?
>
> In xsk_set_rx_need_wakeup() and xsk_set_tx_need_wakeup(), the ring flag
> that user space sees is stored before cached_need_wakeup. Nothing like
> smp_wmb() orders the two stores:
>
>     pool->fq->ring->flags |=3D XDP_RING_NEED_WAKEUP;
>     WRITE_ONCE(pool->cached_need_wakeup, ...);
>
> On weakly ordered CPUs such as arm64, where the KCSAN report was taken,
> can another CPU see XDP_RING_NEED_WAKEUP in the ring before it sees the
> cached bit?
>
> If so, an application could see NEED_WAKEUP and enter sendmsg(),
> recvmsg() or poll(). It would then read a stale cached_need_wakeup
> without the bit and return without calling xsk_wakeup() or
> xsk_generic_xmit().
>
> Would storing the cached bit first, then smp_wmb(), then the ring flag
> close this? The commit message covers compiler tearing and repeated
> loads, so this may be outside the scope of this patch.
>
> > @@ -71,7 +72,8 @@ void xsk_set_tx_need_wakeup(struct xsk_buff_pool *poo=
l)
> >       }
> >       rcu_read_unlock();
> >
> > -     pool->cached_need_wakeup |=3D XDP_WAKEUP_TX;
> > +     WRITE_ONCE(pool->cached_need_wakeup,
> > +                pool->cached_need_wakeup | XDP_WAKEUP_TX);
> >  }
> >  EXPORT_SYMBOL(xsk_set_tx_need_wakeup);
>
> [Severity: High]
> Does cached_need_wakeup really have only one writer at a time?
>
> The commit message says "Drivers set and clear the need_wakeup flags of
> a buffer pool from their NAPI". However, the early-return test and the
> load that feeds WRITE_ONCE() are still plain. That makes each helper a
> non-atomic read-modify-write of the same u8.
>
> On igb, IGB_FLAG_QUEUE_PAIRS can be clear. That is always the case on
> i211, and on other MACs when rss_queues <=3D max_rss_queues/2. Then
> igb_alloc_q_vectors() creates separate RX-only and TX-only q_vectors,
> each with its own NAPI:
>
> igb_clean_rx_irq_zc()
>     xsk_set_rx_need_wakeup(xsk_pool) or xsk_clear_rx_need_wakeup(xsk_pool=
)
>
> igb_clean_tx_irq()
>     xsk_set_tx_need_wakeup(xsk_pool)
>
> virtio_net looks similar. The same pool is installed in rq->xsk_pool and
> sq->xsk_pool. The rx NAPI goes through virtnet_add_recvbuf_xsk() and the
> tx NAPI goes through virtnet_xsk_xmit().
>
> Can one update be lost when these two NAPIs run at the same time on
> different CPUs?
>
> CPU0 (RX NAPI)                       CPU1 (TX NAPI)
> xsk_set_rx_need_wakeup()             xsk_set_tx_need_wakeup()
>   load cached_need_wakeup (0x00)       load cached_need_wakeup (0x00)
>   WRITE_ONCE(..., 0x01)
>                                        WRITE_ONCE(..., 0x02)
>
> The RX bit is now gone, but fq->ring->flags still has
> XDP_RING_NEED_WAKEUP. When user space then calls recvmsg() or poll():
>
>   __xsk_recvmsg() sees no RX bit and returns 0
>   xsk_poll() calls xsk_wakeup(xs, XDP_WAKEUP_TX)
>     igb_xsk_wakeup() kicks only the TX q_vector
>
> After that, xsk_clear_rx_need_wakeup() returns early, so the ring flag
> is never cleared.
>
> Would the RX queue then stall until something unrelated schedules the
> NAPI? On igb that would be the watchdog's EICS kick, and virtio_net does
> not seem to have an equivalent. A lost TX bit would stall sendmsg() in
> the same way.
>
> The plain loads in the writers also still race with the other NAPI's
> WRITE_ONCE(). For example, KCSAN could still report
> xsk_set_rx_need_wakeup() against xsk_set_tx_need_wakeup(), even though
> the subject says the lockless accesses are annotated.
>
> Would atomic bitops on cached_need_wakeup, separate per-direction

It seems separating them is inevitable to solve the problem.

I'm working on reorganizing the pool structure where I found the
wakeup field is a bit hard to handle...

Thanks,
Jason

> fields, or a lock be needed here instead of more READ_ONCE() and
> WRITE_ONCE()?
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261207160128.3797634-1-bjorn%40kernel.org
>
