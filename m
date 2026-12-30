Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798630059;
	b=Voumin58UQhCgM/nE5c1Q6xXlirvkEJw4Wu/OBVzo2cF39u0xldQT9of0zt6Kb18EpQU
	 L0KOQyZeyirICpVk8jdNkOemWrMBRyoLe11oAqbQpiIdgwfgCGxumhZYLakqWaazc/AkG
	 3NR3h7+aR5uDF3zMBtLXjFV42qFF7MlCeq2rduJlR1x/i3AMU4YwVhMKA50ayBrAfzfUW
	 0fh9H1Q6SlPzl7h6vvjYLDd5Cp07qc1OdaUaHBHscC+lXJwsqwg+gPhMnCx50JMvRSRPt
	 Q2MGqhvkeXlr9C/8J8RszyFYGeLLyz4kWyTylLX8rIUIXUY8270GTjQsKtuiCDjDnow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rJFFlj43g+xMnVmL5huZshj7s+nSoIZYYFEgd5Zt+Xw=;
	b=flLsqgO+qZw2CyIVyeo73HLtyQnqNjpOvS8nnb04/7E5VU5GleQGZB4z4LMJXVDdCi1f
	 BKcw9tBjxy8M5PCvaXsiD8XaV5ydc/gF0hYVP9UuzhRCyF5smD7AifMi5C7i6zBbCDGPK
	 UCRvoa+1ZsneX0Peh+NVzNkyG1TMTSNafPlMyqkZwJc0uVmmG1h11sIg3QyrVwun6wR90
	 FzYuE2zPcLE2tn+Y9lkO5KpF8z908kvhVSPRBZYkleqRJ4gIc4op1faLowfuAmV0poaT4
	 XuZpOKMRP4s4XWuOs8eYr3XB/VL5Ke1PbTlwS38zQsZQIVysk7QXOsqgRqwZ8hsB+OA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=jppnbZX3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0835F606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 11:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0835F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=jppnbZX3
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-68384439301so331255d50.3
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 03:27:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798630058; cv=none;
        d=google.com; s=arc-20260327;
        b=HmywBdqJTMeqPyZdv9KESreC1CSaKTiS/q6hiiBeLbZubBeAg7SP7dkzube5zZCEDw
         r/LuciqpDwsl9hJgUFKEC2Y8nn5h80g18tXoWHGs/71Di6wsoCHC2sP6aq8ermemB/e0
         8LaJDGtCyMUoMhaSJFa9EeZv+OqMpgBYmO34JEKRA0GvVigRNCrC1VQr3ZeipRDASehf
         V9i6fRFYNnqq/J6Uj573zsKYZtVYuD8pdQ5gXrUPuyTyH0rRrnV91yGyocxFuFGhTAJN
         DUcdfONUKI1UvsUf4pvGW74mkwdk/WqJuMyLFwz49LTQygtpBEESck1SJGTGXpEzKog2
         W28w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rJFFlj43g+xMnVmL5huZshj7s+nSoIZYYFEgd5Zt+Xw=;
        fh=TuCMu5C+gLYl+u0orHa9s94hv87iV5C84qGPIoVXfLU=;
        b=ZltgOYJa+dUpt0BxLj6cpNOx+cTxyr2wvuVcZ3LGJM5zcNyeK1Oyfz6b0IpyHPrmEL
         67cJUdeDayP5J2A0ZgLQ2TegdErWSKXMjAhDKX4W2jhBwhwKvfy4jJoQs7bSQyNxGY/s
         IJUCjzXACdPDRFPT5/1ewqQzGtTCYdJAolkZrvPlmfGxm2nIFlwcrqWaIjISgPyvvgcE
         LtAiIaniusMHFM1C3UR9jFws3uc0ghPp0sixTtuVh8w2RZNsqQhyGZFFfF9wUm+6mveq
         TZ/eJUAJLVJwc14xRv8n8WSzuJhXz4XOQs9NUY7EYnbOVVk4DwpXPhDDC9LByxgCE1/t
         KOfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798630058; x=1799234858; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rJFFlj43g+xMnVmL5huZshj7s+nSoIZYYFEgd5Zt+Xw=;
        b=jppnbZX3uCXzgJ/ujHErCEHnl70jr9IptpxL4heoY/ae9P3Hx+6OmT+S1QOrlgU2h0
         Pnsjs3ROl+47uvBlAIXyu7fsLzRFHJSTx0UxEqpnEixLzmh0AcBQIJP9JFMiYuqbKWtw
         qAk4me7s3o1gK6EMNGJOQLquEs/9PdyzoWkV8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630058; x=1799234858;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rJFFlj43g+xMnVmL5huZshj7s+nSoIZYYFEgd5Zt+Xw=;
        b=n/0xzXWjMVweAVNbuHUYZ0ffHZOTniofs/IjS+nqXUBFkjMXD5r2/nIjub7iQ360Eh
         y2XjC8DRnQkmPBwSFQnIIzoBBvOXqHRcc0Q3I8qzGo6N80duP3l1yjzI18F6XkoM+PSa
         xQ5yRrMLnQsEfTh5kshddeaFIUirrQKxhrGSVk+YwepM9iEkLkgTsvoWMexLM8PUJ4Ue
         BSd+sulUwG1ywtZGTE9/H2wzb6E8yJEBpQpNL6+vPrhw+kCfoj6E0417gU3dTZ75jHM2
         0g0BxxKQ9+xPBxoTHGlvU1s9j9G+FMfMYQ9aKMAVdTepkvnDYAcFHM6mwSdGH8RMtEsA
         Dt0g==
X-Forwarded-Encrypted: i=1; AL+hErE/RtJAa7p/SyjsTNug/TsjpOQ5eWZ1TLF6/PUZWsL5DZ7cbCn6FEXhEL02Z5c6EnORccY0gZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/zAgKTvokIBDW8muyIpjqn0zEeJceQJNSndCEXEjJbLVDTRrv
	YjGfZ19kdqviznHr09Hya0M5pNpbcTWW/SLPejb97HGJ2jHor2OGVIo4yyVqien4gfuONmebs4S
	rQ4utqucAif3/7wQizdIL/QD9FmDcCEAgjcAFgEFV
X-Gm-Gg: AZFdTZfdoMPH9Y6X+yRDeDIDx4z0W91ugCDhwZK/4UHZDuU6BXLgwC57/RjJf64vtFK
	bjQzaxdSjxkCiM4J75My/R0rBvXVZ7Dx3/iKolXvzYPUeCQUOe8QlvMDDppGV0l+V995wPBVOWM
	m/3SO4ySqD3zpcl6+M8ABKjaAah/+IUtJmHhfyNHSSlhz/STv9jV4CuFT89P5dViu12p1WVeWga
	wpBrv38+ZRWjQNVDSbwt9Y6n+NUVsyrYsyFylWdN4MRNfgZsKrtPJAZsBDkg8QC+cCbmP71RavN
	cpk4W15YZCpDT8lklc2BbMyQPrsSnmQRzE5ZdrmlCK9a1kRlvbeA6GpoTeSRBjKOr4eTKkyj/QK
	tX8G8osBbqNcYw1e5myNAdIo6gElp0xzaNL+pzhmQElukQ0OnpLN+Kwy/jpcetf7H52kCnu3Fok
	Ot4zAldwrnbo1Loy8=
X-Received: by 2002:a05:690e:169b:b0:67b:f57b:e85e with SMTP id
 956f58d0204a3-6820eba402dmr5905672d50.144.1798630058003; Wed, 30 Dec 2026
 03:27:38 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_C04E4758648883DD6AED07A946AC726B350A@qq.com> <tencent_E25F16C4E231B7D2FBB7AAC6AB3B5A0ED308@qq.com>
In-Reply-To: <tencent_E25F16C4E231B7D2FBB7AAC6AB3B5A0ED308@qq.com>
From: Victor Nogueira <victor@mojatatu.com>
Date: Wed, 30 Dec 2026 08:27:27 -0300
X-Gm-Features: Aa3M54qJxCzJ9fyBOdanseoG6tc7KbU9pKlw-PVR9TY2465Yx_iLW77KKC4LyJM
Message-ID: <CA+NMeC_19jtfTfnFfQus-yjcxj8wFAqx=NV1VHrMcLyT520rCA@mail.gmail.com>
Subject: Re: [PATCH net v4 1/2] net/sched: sch_qfq: handle reentrant
 qlen_notify in qfq_dequeue()
To: Hao Chen <pikaball@foxmail.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jeremy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 11:45=E2=80=AFAM Hao Chen <pikaball@foxmail.com> wr=
ote:
>
> qfq_dequeue() caches q->in_serv_agg before calling qfq_peek_skb(). If
> the active child qdisc drops its last packet during ->peek() (e.g.
> sch_netem feeding a zero-limit child) and calls
> qdisc_tree_reduce_backlog(), qfq_qlen_notify() synchronously deactivates
> the class and aggregate and already selects a new q->in_serv_agg via
> qfq_choose_next_agg().
>
> When qfq_peek_skb() returns NULL, qfq_dequeue() continues with its stale
> in_serv_agg pointer and calls qfq_choose_next_agg() a second time:
>
> 1. If another aggregate is eligible, it overwrites q->in_serv_agg and
>    strands the previously chosen aggregate (already unlinked with
>    LIST_POISON2). Later class or qdisc deletion enters qfq_slot_remove()
>    and faults in hlist_del():
>
>   [    5.827915] Oops: general protection fault, probably for non-canonic=
al address 0xfbd59c0000000024: 0000 [#1] PREEMPT SMP KASAN NOPTI
>   [    5.830230] KASAN: maybe wild-memory-access in range [0xdead00000000=
0120-0xdead000000000127]
>   [    5.832782] RIP: 0010:qfq_deactivate_agg+0x1a3/0xc40
>   [    5.842289]  <TASK>
>   [    5.842538]  qfq_qlen_notify+0x1b8/0x260
>   [    5.843489]  qdisc_tree_reduce_backlog+0x13f/0x440
>   [    5.844013]  qfq_delete_class+0x24a/0x530
>   [    5.845912]  tc_ctl_tclass+0xf5e/0x1230
>   [    5.851647]  rtnetlink_rcv_msg+0x37a/0xab0
>
> 2. If no aggregate is left, qfq_choose_next_agg() returns NULL and
>    qfq_peek_skb(NULL, ...) dereferences NULL.
>
> A similar issue exists for nested qfq because qdisc_qlen_dec() runs
> before agg_dequeue(): if inner agg_dequeue()'s qdisc_peek_len() drops
> the last remaining packet, inner q.qlen transiently hits 0 before the
> dequeued packet is placed in gso_skb. That prematurely deactivates the
> outer class and aggregate before outer agg_dequeue() moves the class
> back onto agg->active, causing the same LIST_POISON2 fault on teardown.
>
> Retry from the top of qfq_dequeue() if q->in_serv_agg changes or the
> peeked class becomes inactive across qfq_peek_skb(), warn with
> DEBUG_NET_WARN_ON_ONCE(sch->q.qlen) if qfq_choose_next_agg() returns
> NULL, and defer qdisc_qlen_dec() until after agg_dequeue() succeeds.
>
> Discovered by an AI code review agent. Reproduced and tested in QEMU
> (KASAN, CONFIG_DEBUG_NET) on an unmodified kernel without error
> injection using the tdc tests in the next patch (all qfq.json non-scapy
> cases pass).
>
> Fixes: 462dbc9101ac ("pkt_sched: QFQ Plus: fair-queueing service at DRR c=
ost")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hao Chen <pikaball@foxmail.com>

 Reviewed-by: Victor Nogueira <victor@mojatatu.com>
