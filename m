Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798484590;
	b=LVGJZnTOLVm4w7/FB88JFNI55DnVEI0RosI5IJrs945b5uk12bb5VB8/UqlUl25ht7KO
	 DaJyHIpFSjLjuEXTu+8PlOVLiARv25naUAarhMB3nYqZg/nC0yZCFgHBZoztq89iCA9C0
	 CnYKQwWoUCSg5y3s9OSoy8wBJnh5rDglvrBRo6cbOFhVtKRTagh+biK0S7Ve9CRLzRDBE
	 6CJdw8q33tpvNwmGIG2hniHYkeR6ujdSOtqVhSQiq5YT2UUyfG+R8GujsMHCLiUEb6YUj
	 8st6AEj74fTHmDD+9g71vWHYkob18uyjd3xCXIYJMneAhAjulVN47k3YF2pEpor2G5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798484590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MwjSkASXvQgqQ/5isQir3b4L+7QotFbawVtUbf4pvX0=;
	b=KPDC5xW3jgz0ltKMjtEDMbAOJe/my2MS/e0r1U8bGQ1Qc9hkKW3MgVpf3dPf6QxNYbHd
	 JmNLxhzG6MsIHL5leDY4jZwoBKu338Toq6/R18sNBX7oxLFWs5Y7atvb8sy3L2N8HRLEx
	 Yftolvq2xxyaOKumEabQw/nvJvsBhKe9k2DoP2rWDRTZqtzQ4wMQI/ALDYvQY67cWQv/p
	 rSadgUSm6U8okAnsuzmFi3nAL8K+d2r9qmBRnnhCHfZ3UFeppIagfcmTYigsS6f22FwTS
	 yX77nSA/caIe0aea2pFRGtJeQ6BxKu9Fo+CxQ5yLazfwk8cFQO4mUcaskZfWWPDdKDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=FiB1OWnn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C23606A335
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 19:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C23606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=FiB1OWnn
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so6737692a12.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 11:03:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798484588; cv=none;
        d=google.com; s=arc-20260327;
        b=KFWC7bvfyNh+0elszujQEl76ivhWgjj7Krfqv/aNaD3gURzi8rbfSKXe8DR9ve6jgz
         Wxc7sd7XaJPD7eN7mXFoU4CpmSzaoouUcw+ScLas0JNKfhnZg4sggKqTCVjqZY/+n1L+
         pahVcd0BXHEhjLqPW2TvLcjXCbG0+NSIKWZgSZPJjgYbHL80AGzOASLaTouYYv4OQPA8
         Jl/O1x+Elc+onbE75w1Ur5Vt52sCB2VFxb+FAOell1kYTzs1bRQkMyYVhqJSOXJtFxNK
         p69FPbmY1ILa+SmvtLAJM/dvbnEtvc5Jxy3fCLocjm9iif1IU2CCC9rcx96naWBv/vux
         YxTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MwjSkASXvQgqQ/5isQir3b4L+7QotFbawVtUbf4pvX0=;
        fh=X+oN2VgujRUcPGEq7TGkFGb0JcREO4sczUisn39lTNY=;
        b=VNLpZ8IwCl9CmcG6vvrP2wk9700jSIXLiSjene6ArO/hgZYpRb5+9vXe8hQi0D2s9g
         MEYfpUxIplVu/EPKJzDWAIj12deh0l/UeVG4k73SlWdekBh4ROzC+ehw2TZ1AbgaPWIS
         VcplroBBkXY7SJ/cs3fjXUUg+5DxDfV9fvb3yykLtWcevQ8twS63s8V35LSGi38i2NzY
         rTQHG5owXKhkUzkb6edHKDJgvJ36PGz0896I13C+WjDN0uz2F807CnG5QIVTc4bfV0kk
         WRrJY0Q4trQDctCUm44++LLV/JkwzXuIzOyOA6Reo6psq29q7WzZc5l7i4mVyWl8iT+x
         npXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798484588; x=1799089388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MwjSkASXvQgqQ/5isQir3b4L+7QotFbawVtUbf4pvX0=;
        b=FiB1OWnnVZzE0u4FHe2R/QHXach8C5nZpMV0qRhpibKYsvxbDlZjpgK63ZeVz5y3yR
         XKQghK5YnokVUGSDfV9y1Gt72lu6tIf6/UbWJFBm2r3I2QQtAbKbh0lmqu0Lv6k19UiK
         7vwqM6qDjQYeW2/dKH86ku7H9BzoFzKBVsdDA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798484588; x=1799089388;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MwjSkASXvQgqQ/5isQir3b4L+7QotFbawVtUbf4pvX0=;
        b=MbUMRwGAjkyVSbCq3KI31OrVGVnitwXsXPFZ4UfEfg6j1zF+fNsSCDHczW3/a514Bv
         EscEiwAOpeWzMEl0JN7ZoICzllW7P368mQzorwhdyN2HaQGlYdVSR5meIbrZDvxqDPKh
         ge+xqeQDbcspKOJAnzpEF7psiKs508bvRKkip297z8ZTDYCVmfErHVYvEJuHuVMVrduM
         1B3qt6nPOrUSpNkjnvfiF+v05MJNMlZc44gtVm18nzMm4Jw1sckhT/Frvb5/CDExAnqd
         A/MmIbbfCam+AFvMTWZjE+HCiW48FTCmHNStMfrU8N0Fad/c6GkyZy646PcUraEHjpaw
         28/A==
X-Forwarded-Encrypted: i=1; AL+hErHHb4sXbfK2onUT+F0V+AW4wkw7Zt6VjVtRncpFxaVx3Sy2ASazmn3mZbK9mdaKVE7J6cwS5AY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHu7Z+I5SMgizMyirL+gF0X7Q7vBK03q9AsoM2HauP23ilrYakQ
	9UiseMRucuzI2I8b+LaPzIT+nN+qcOH0Jv22AeALh3p3xqZSuwW16tTpVF00xaPvDzZQ73p7Pr3
	HUeCiwpu680fOIN5HkUFdnVYwd0NrzG02C4U7RZG0
X-Gm-Gg: AZFdTZc/7oOSvtSO+nh0IGArglsfMEo5P7wxaSQXS0vbP4pcPuoJYohlnIO5c6/vIyJ
	Nv4QjzINcygwz9FDZeP03NgM6hCRBdWYOrm/ed0fU3UGa4jVCFKU7ElLS2PVd2vW/pUGxiYCy2k
	/xieMUPbUcAeYqSynnA991g5SY0qZ3HzIEZCwAzaOvJKhAPwyjXNnxONvAGectElrpbvwNnnKDy
	bHx2zY5ZHdQiB9o0ycB2Mmepfxw6swp9ih/GVL1N/0tAbepyTL8t1LJNSnNgmg4AW2MUFmwOMMX
	HjbetqSrMCMrgGr8XexnUA/Eb9YqnWeGbGFFLAtwaJHeqiG0jQmw91yJUAMfPlsb6q5tuXQVkX1
	ZasKdLizfyGfjANxppVo6c9z5r0hF6mlNeCL/RNEBEnNAegUtCmJjpGN2ft2ts3/ng00E0riM
X-Received: by 2002:a05:6402:42c2:b0:6d4:6572:508 with SMTP id
 4fb4d7f45d1cf-6d999d37dd2mr4882738a12.20.1798484587835; Mon, 28 Dec 2026
 11:03:07 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_6C12AC5A69314DAF5A28897FDC1AEEC3AA0A@qq.com> <tencent_78FF54D56AB548AB681ACDC25C1CECD66405@qq.com>
In-Reply-To: <tencent_78FF54D56AB548AB681ACDC25C1CECD66405@qq.com>
From: Victor Nogueira <victor@mojatatu.com>
Date: Mon, 28 Dec 2026 16:02:54 -0300
X-Gm-Features: Aa3M54qeOBCVafiW0X_X53iWpEYEWQd9Zbq8L_CHc-SI4-1Cd0FUyOQkDspHFCo
Message-ID: <CA+NMeC99z7po46a=Rhw6uA8S684NEKTQKxTd-iv5VXHeNW9tMg@mail.gmail.com>
Subject: Re: [PATCH net v3 1/2] net/sched: sch_qfq: handle reentrant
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

On Mon, Dec 28, 2026 at 11:28=E2=80=AFAM Hao Chen <pikaball@foxmail.com> wr=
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
> NULL, defer qdisc_qlen_dec() until after agg_dequeue() succeeds, and
> update agg->budget and q->V before agg_dequeue()'s qdisc_peek_len()
> (rechecking cl_is_active() before list_move_tail()) so any reentrant
> deactivation sees up-to-date service accounting.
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
> [...]
> diff --git a/net/sched/sch_qfq.c b/net/sched/sch_qfq.c
> index 3e2b40b..fe2b71a 100644
> --- a/net/sched/sch_qfq.c
> +++ b/net/sched/sch_qfq.c

Aside from the 2 issues below, the patch looks good to me.

> [...]
> @@ -1002,10 +1003,20 @@ static struct sk_buff *agg_dequeue(struct qfq_agg=
regate *agg,
>                 return NULL;
>
>         cl->deficit -=3D (int) len;
> +       /* If lmax is lowered, through qfq_change_class, for a class
> +        * owning pending packets with larger size than the new value
> +        * of lmax, then the following condition may hold.
> +        */
> +       if (unlikely(agg->budget < len))
> +               agg->budget =3D 0;
> +       else
> +               agg->budget -=3D len;
> +       q->V +=3D (u64)len * q->iwsum;

Moving the budget and V updates here fixes the accounting in the case
reported by Sashiko. However I think it belongs in a separate patch.
It's still an issue, but it's not a regression from your patch, it
only hits an arcane corner case and causes no crash. I recommend that
you drop this part from the patch and send it after this one is
merged.

>         if (cl->qdisc->q.qlen =3D=3D 0) /* no more packets, remove from l=
ist */
>                 list_del_init(&cl->alist);
> -       else if (cl->deficit < qdisc_peek_len(cl->qdisc)) {
> +       else if (cl->deficit < qdisc_peek_len(cl->qdisc) &&
> +                cl_is_active(cl)) {

I believe that the cl_is_active check is dead code since you are
decrementing the qlen only after agg_dequeue returns: if the peek
deactivates the class, the child is empty, so qdisc_peek_len() returns
0 and we never get to list_move_tail().

cheers,
Victor
