Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796804464;
	b=EEDEfzQE+0AHdW3Qxf7UXlp+q8yjb8oE7CPDN7sqaio1IR+kzgZIt5Q9bU0k5KUIQHN+
	 aS1U4d0skMqbAPqGO5tj6f63vYqbdS6kv4imv58OUZOxGktM+HsLN0T1CBV9Mgp9/L09B
	 jpLBMuVSBYSZsIccxjUJawN1+gMiTnROjOOVPvbl1BkC8tLjxnBGevmedGXdxXZH6XYMQ
	 CsALFGJhyZI3wMCr5sIy2gaDxrxsPguZWFcz9woCduo4ITXZqp4BwLY33ZEr/yzUuj05p
	 7IMEmZMwLU7elAl2NXPyVFk05JQC6f/qV8k9lDhQqjElcuBq8pcLc43HWdmTirnL2Bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=hUc1Y56/6ycS1Dp8zmD+T9RdsXrWJ86qxLtRR26o02c=;
	b=OL9ijvLKHugeRY2i7hpGbz0xK3ZZBvua+ycd0CXMdmb6Nq4QK/GXbDBEoa0T+mfuz8oL
	 GAbGY4EBVKELHCuBotfaYrr4TdHK8qk90yknAc6rx5TaoDnul+QNDa5yjRGY300KYkGur
	 InYKmaP3AiyW8gMVJqZEnCu+sjDJLSUVwFB3BG6fGHseD8qKx46sggfO1xRd5WCT0ijR3
	 kPcOIBLysCcVWJYU3wNs3LKKqV8eck+XbSik4DvZpV6O64yWTWpvAtkCU6icg+sNdGbqU
	 Ky+IO5+DGO6hjC2AQsTuM+YpPBNE4tk78eKLAy7gkaYb3z7VrzAiRP6O8JSpZcFNH/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="kw/Fw7c3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57340606A32F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 08:21:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57340606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=kw/Fw7c3
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so644582b3a.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 00:21:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796804463; cv=none;
        d=google.com; s=arc-20260327;
        b=jZ9h6Tes7tF4UlwD+f20WREBf4+lYySnM0eB+heIf+V7NOhRCwmV2bqYqjpYqSW4D6
         xRXdH0xUBsR/a1Haib0n5Ii4JL2hhtdRIo9U6sPd1OmY57fkboU2nxu/WC45jnItal94
         emsfyZTenYb/L20jI4Z8T/tOZ/wj1v9ZnB4oDjkacszLIrr+ZRqbTu3DJCSPc2bTvL1d
         5dlfrmUjCqYI7WsBf3X3jhOpGkZSj+NvnPJZYFT9vUxIBbKxylYZ6pVDvDOzfD0H4neL
         ZgAI8XKbJSrH13+AuMoxEGkZLhkj2FX6rwY8N5idXEdKx14rVToWiu8Bg7gfb8nCoa74
         vSFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hUc1Y56/6ycS1Dp8zmD+T9RdsXrWJ86qxLtRR26o02c=;
        fh=0ARCiv9K1V7g8gS335ORvrD/H6UBBi+irei3Pi6+SZw=;
        b=dz1hmdXLp0OM5nK2kxJJRGZQ2/CnN/IUXzTuwJAYBZb4t6iUtmvN69wiRDWzbE3mKW
         A9kkQmvvj1as3Q26a4XiWX+xjV73txdnL463pkhNmIn47cTTnrI1/0IfF1EMZcO3+tpp
         iiZvcXTVnS/ZOXkf3qsViUawW/YyMz79R8edE+Cnzl2tLVdxnNGB1VyugZ9/PZhc+ZAH
         v9N7aZg34ZhNq00nAPQiSRvYHQQnN1I+PJxzMSZzrN0KkA1Vc3iksSlEftH8KUrgZUXW
         wbSdvWwiEFzgMiUX9dDPvqU/XHgq4m/Sb4oNwSXVqaLVGQHJoxe2FB/bIst0BGXF7CYQ
         DKNw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796804463; x=1797409263; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hUc1Y56/6ycS1Dp8zmD+T9RdsXrWJ86qxLtRR26o02c=;
        b=kw/Fw7c3kuHBFohtTPFAaflzv1zF4zJ8TaKhOePPUnkNQKXM4+qE9Di24QKOMkpaWP
         Q966r0cNfEZEeqSRmXPfU5wZGeG8pKT7ZjH5RMn+KH8WjKwWCCxsoEmqsihy/Jyq1c2a
         31EDxNo8VvmaiZpmnmAc8UDfPTMdAfXpRQoHk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804463; x=1797409263;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hUc1Y56/6ycS1Dp8zmD+T9RdsXrWJ86qxLtRR26o02c=;
        b=RnmaiQY5Ma/UdwR1DCIxkyPTiQmEL5ubfyFPOfd26vmryUGvUKUmm5q3GtQObGGIc+
         mp71Y2Mz3UF7TMwLNYt7aqlYREVoBpHdx0rxQZwMIQTG90zG8ubdyh08qRrq8+VhxmVB
         rer0vMXc3BoaWvWgQYxE2dA8U5fUyFVcW9Is0DMXKI9ivTye/lkgNd0ie22XCBX7v4pd
         Ow0cD2Honyb0UOaHygEP1sdgiSMGBUoLddAVT1SrQJR21981Mlp64eGVGv8BURK8FlGw
         CsDZYjYBFxKWddNrF00fMHMmCBsHBdbguKPzSxyufKpoAAtz8PVAbYdnjJNQmzAh+nux
         ZcbQ==
X-Gm-Message-State: AB4q+uHBJt5CTcmRXDOYHy0rXaCbC7u6hY98fu9bt+ZXgIOv1SQfUMZb
	npfHUMkWwvAs1lHgBnWYyYE7rYBiCbtA1CRoUFYawY2EMIRdyAHLX/JgOJrRGosbnBTCrmyFiQv
	U7T/CQAJm9moGQ+6VnAX6FlGSwWroT3OnPkv5I3M3NwMddyJu+RkXiSoDy6o=
X-Gm-Gg: AZFdTZdA7fZ0dy/NaC0J9LxHeAMs5g9U7rwT+hFirv/zIEPJtBbkdHBP1c+nORiml8B
	0dE1OzdRVZtyiuCyf9nacX5cSUdt0/Rfoc1OXXUo2koBnMY810B0Rt77en13NL9Cl8B6Lz5XeEY
	p7FdZxaGXI0/mIMMrrItC8Sl+5JYfeBBoacLKDltV+XZKlrP4QPwvHStH+MfA2zqCXQHNMLtOaT
	p9RUP14DAdHcpcBV03uw7fB9qqwWihvGfLe4UsjsEkyDVg9l4MMaDl61Rx7lSWPan5F8hf9S5dp
	MGw7HWUcNmaiq0gptTVQ8KUbJX1AfdBZ0wOK0A64CBFtQGFXzOO8i+XjvReIkZp7aze1NWmwPD0
	EkR1hXi8sSXxT4Gg6TmvGquKXOIbrJjGb5UzqhkfwQRaDBAvi8gzngyayy1xhoq2bvun/G+SEVg
	mY172In9QS6h+Ed0mWY+DTLgix9LKUOUGKqEwEwkNb7ClAIyuMSAhnfFDr5CwHk+EXk+giOw8Un
	l5OIJI=
X-Received: by 2002:a05:6a00:1898:b0:8e2:bb3d:bb95 with SMTP id
 d2e1a72fcca58-8e4fffae139mr2447346b3a.49.1796804462676; Wed, 09 Dec 2026
 00:21:02 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <QDISC-BA27.v16.r0.20261205113823@mojatatu.com>
In-Reply-To: <QDISC-BA27.v16.r0.20261205113823@mojatatu.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Wed, 9 Dec 2026 03:20:48 -0500
X-Gm-Features: Aa3M54oSUUMG9qxe8SzoECjweGfPEbD028OvBKpeOTKxqGznJbUEZQRsxoY3xaU
Message-ID: <CAM0EoMm0y9iio21HwQ=SvWa+JLcgMz0XMoDjWO1ZABZ8cqu5ig@mail.gmail.com>
Subject: Re: [PATCH net-next v16 0/4] net/sched: cap the accounted backlog
 before it can wrap
To: netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Jiri Pirko <jiri@resnulli.us>, 
	Stephen Hemminger <stephen@networkplumber.org>, 
	Vinicius Costa Gomes <vinicius.gomes@intel.com>, =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@toke.dk>, 
	cake@lists.bufferbloat.net, Jussi Kivilinna <jussi.kivilinna@mbnet.fi>, 
	Victor Nogueira <victor@mojatatu.com>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 12:21=E2=80=AFPM Jamal Hadi Salim <jhs@mojatatu.com>=
 wrote:
>
> This series bounds the shared qdisc backlog (sch->qstats.backlog) so that
> it cannot wrap mod 2^32.  A qdisc with per-CPU statistics books into
> cpu_qstats and is outside this guard (stats-only).
>
>   1/4  cake: classifier refactor: cake_tcf_classify() returns its result
>        to the caller.
>
>   2/4  cake: use a dedicated split-GSO list iterator.
>
>   3/4  the fix: drop at enqueue once the stored backlog cannot represent
>        the packet's accounted length, saturate the fixed-removal helpers,
>        and keep the tree reconciliation modular.  The ancestor-room check
>        is shared by tbf, dualpi2 and netem; cake adds it in 4/4.
>
>   4/4  cake: split cake_hash() into key extraction (on the unsegmented
>        skb) and resolution (after admission), move the split-GSO path
>        ahead of the resolution, and refuse a split an ancestor cannot
>        absorb.
>
> For the sashikos: net-next, no Cc: stable.  The aggregate wrap predates
> every touched qdisc; 3/4 carries a Fixes: naming the size-table commit
> that makes it reachable, which a net-next patch may carry.
>
> 1/4 and 2/4 are unchanged from v15 and carry no revision-history block.
>

It seems this doesnt apply anymore according to nipa
Also gemini sashiko found more issues. So will send v17

pw-bot: cr

cheers,
jamal

> Changes in v16:
>   - the ancestor-room walk skips a parent that never books the counter
>     (multiq, mq, mqprio), and the tree reconciliation does not debit it.
>   - netem keeps the duplicate depth on every segment of a corrupt split,
>     and the split reserves the segment sum on netem and each ancestor.
>   - taprio's mirror saturates instead of wrapping, and a graft resyncs it=
.
>   - the split headroom reserves twice the larger of the segment sum and
>     the original length, not the growth alone.
>   - the segment drop reason is tagged before a split list is freed at
>     tbf, dualpi2, taprio's SDU drop and netem's limit and linearize arms.
>   - the offload and non-work-conserving flags use a compare-and-swap.
>   - 3/4 now also touches sch_multiq.c, sch_mq.c and sch_mqprio.c, so the
>     Cc set is re-derived.
>   - 3/4 and 4/4 carry the v15 -> v16 block; 1/4 and 2/4 are unchanged.
>
>
> Jamal Hadi Salim (4):
>   net/sched: cake: return the classifier result to the caller
>   net/sched: cake: use a dedicated split-GSO list iterator
>   net/sched: cap the accounted backlog before it can wrap
>   net/sched: cake: hash before segmenting and reject an overlong split
>
>  include/net/pkt_sched.h   |   3 +-
>  include/net/sch_generic.h |  75 ++++++++++++++-
>  net/sched/sch_api.c       |  66 +++++++++++--
>  net/sched/sch_cake.c      | 191 ++++++++++++++++++++++++++------------
>  net/sched/sch_cbs.c       |   6 ++
>  net/sched/sch_choke.c     |   6 ++
>  net/sched/sch_codel.c     |  16 ++--
>  net/sched/sch_drr.c       |   6 ++
>  net/sched/sch_dualpi2.c   |  30 +++++-
>  net/sched/sch_etf.c       |   6 ++
>  net/sched/sch_ets.c       |   6 ++
>  net/sched/sch_fifo.c      |  15 ++-
>  net/sched/sch_fq.c        |   6 ++
>  net/sched/sch_fq_codel.c  |  11 ++-
>  net/sched/sch_fq_pie.c    |   3 +-
>  net/sched/sch_generic.c   |   9 ++
>  net/sched/sch_gred.c      |   9 ++
>  net/sched/sch_hfsc.c      |   6 ++
>  net/sched/sch_hhf.c       |  23 ++++-
>  net/sched/sch_htb.c       |  16 +++-
>  net/sched/sch_mq.c        |   2 +-
>  net/sched/sch_mqprio.c    |   2 +-
>  net/sched/sch_multiq.c    |   2 +
>  net/sched/sch_netem.c     |  85 ++++++++++++++++-
>  net/sched/sch_pie.c       |   3 +-
>  net/sched/sch_plug.c      |   3 +-
>  net/sched/sch_prio.c      |   6 ++
>  net/sched/sch_qfq.c       |   6 ++
>  net/sched/sch_red.c       |  10 ++
>  net/sched/sch_sfb.c       |   6 ++
>  net/sched/sch_sfq.c       |  11 ++-
>  net/sched/sch_skbprio.c   |  19 +++-
>  net/sched/sch_taprio.c    | 165 +++++++++++++++++++++++++++-----
>  net/sched/sch_tbf.c       |  32 ++++++-
>  34 files changed, 736 insertions(+), 125 deletions(-)
>
>
> base-commit: 19c484e12ed269c1ce734f049cc5ccf12cb93a20
> --
> 2.43.0
