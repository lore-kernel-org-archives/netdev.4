Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798312366;
	b=qT2ub5OQ3owpJZeIP98LCrORbduK9EvxbW9nshSwLVrHXuNRaeBMIgqvXrqmwptFafcx
	 vKVwUOaTZmO84ptfI2LvUZIO9zfBTv/22hdnQa4zZKtTQG4L89W3S6kGNLQm+ADTXYgvG
	 G/y/xHKUWYN9+bn3HlZo+DHq5ianwTxxjbI6EcudZ2nP+KyCpXgl9yu9TpFWBGjNqAStF
	 LOqY1/n9WxECWt85c2xH2xjSuonidllzw/RWCaXds2shHO0DJknEzp91H4LAqBiMmbDc3
	 f/iL8uvsVByUq+JSnObZGYC2U//vqf9JprHonvL9W/1lUN1BVmLs1vY9f6rdpEkQrgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=il8BewDbPGr6mpB2RG04iwW++4N4L691Anh+hLgWVzY=;
	b=uW+NjVOEF9kSCJus7g08VRtufcQNGG6x8UMGKIfUg1kkqxLT0PqTCm2T4oTbzhgnlyOu
	 ELiywO87b7g+/Gn57X2wvZjTLuTkhpg1CdA9kjq/GVx8EE08HNhpQ9tz2fBrwxayXT9ga
	 WC5GnXhvURs4qZVQktxGuznyeokPc5Ii89qKmG7aKBkufBVRACabQzxiVph7/gOExTRyX
	 t1V/avlizqL9N1ncdKPXPYn3u7Ts6BxTlETZmJWzMYG4z/Syd++YzlAQGaylAJVhcTrBg
	 M98Pjsd5S1W+orrWWvs2zHuSi19RmbIoZFQ1g2vm31KxdkozfPvxqDcBXjAqgQLgDFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=w3DFj6bR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 230B0606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 19:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 230B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=w3DFj6bR
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b92735a6a5so28222527b3.1
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 11:12:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798312364; cv=none;
        d=google.com; s=arc-20260327;
        b=AZKFz2LMD/RpyO69Td1gvoVjjxR9kVvHXBBTBYsv+fegdRkffBJnV1YVq/opFrwAMY
         sT7YL8sLoiuvowB7OHWvVqPRcbDy56Z/hjXG//z/yL3if/LVOm5R+YpU/H6FhUiaWMEo
         MDanneT4vvrlcGpvpo2+LgFwXj36ppTuW3F7/0J1HlQE8JwbavKNNRjeQpnD0UZsHj+/
         ttF4WvZeZxp05Qzg4YJU1knjW/g0sgX6wWowzTVpBvc25056DSCGyNgyXug/YgWdpH7Q
         2LZ5GdEjuOqoPugL2pL9lEMg6AmYT4GrysTE8qRGzqA8vt9fbk96pfiGd9Z/xBE/8s7f
         XYlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=il8BewDbPGr6mpB2RG04iwW++4N4L691Anh+hLgWVzY=;
        fh=O1H4LcRkj5rdpHO1Yw3FaPUVe1wAQAoRgDeznHqG52Q=;
        b=kB6n1sb2j7hcr+/3yMZSq2XUndkS++DpKe1f43VQV5wgfpXEmW9JCK5evgUbfU/HlH
         8vrHpNNOBWXVP16XRnjTNJEX06wJ1Ux69l+MQy9CJgGG8ewjmUpE+ISrvtcO5cAGgc8B
         gjYcGURtE8Q0eYuAOXZfPjZIxgBzxXXAbhzGv9iI2nCOqbKee8bWQX6berklFCQwAdJh
         EdeY9/b3fqHuyymk48D2i3gaDz0tr+AIUUGuX8IX2S0dT0i9vooi5AF6jzzPwfo+aTX/
         noknxgZJLuRwLNSDDgjxK90p050hQhWZySxRNGHueNoFEVu5P5yvNzSv/C/FFuo1hz+2
         YQmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798312364; x=1798917164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=il8BewDbPGr6mpB2RG04iwW++4N4L691Anh+hLgWVzY=;
        b=w3DFj6bRGnfqympoJRMyxS93XuGAU/S2XA17tZlPaIfpdIj+uHvfMgi7JXVDc+EuIR
         8t69q+8CKthcsHL8BpbQdL1sP4twDvzDuCbV6uOcfqMZ/yjdzOHy/Dto1AIuO0IBpt54
         pHgYpgu9aM0HRtaGPLrmhTjB3WTM85psR9UL8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312364; x=1798917164;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=il8BewDbPGr6mpB2RG04iwW++4N4L691Anh+hLgWVzY=;
        b=VzjxXNoylJnpABmxXuu01zU5m00/u2/Vx44+nJ592/58Nepq56G1rfBrVxeTQYZaXd
         6C0GwxqZhy3odWhxM0QZR5oPVCZWs8MXWt1h6osix7+18qFOnuLMBibP/GjKudJKkoKT
         ZQu3JJQBIWp7X1IgfxIAtikR4U/K8UkfmdMByXHzh95Fr/66Gc2CYj2bNUI3wykgEAyn
         xEe2l2LtDuWK3cgTqhdurtVVrDudeQ81YQVTr7UYiXaLcpUYfXrQLbLIicNVKSM+gugs
         VzifkEQmSM6hxtTQo13Tq0AJVyW2s4lMOZRkvZ1kHc6RJq0pJONEHYbpdaYEKIQ9wYMd
         eOpg==
X-Forwarded-Encrypted: i=1; AL+hErEaP5IwCWAVaMUhvj1d+5SO/kJy/Pj6XhjxB0LPvXFOO5gY4acbTuHPQzmD+ASf/THIn6fj3JY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWviwEUXC0YuIqtjwOBaOi0q0/SKNSs0C9JFGTjS2mPpWONYbF
	jkyb0Dh9HS3XFz281WFfDupJUy3AfDSmYlgSVBaoxpN2f976/ScKk9u6ZUkmSTGRgsZMrfQEFwL
	BibpX2ZlMDHi6lppIdoJAb5NMAYnpMeHjv80ge1qG
X-Gm-Gg: AZFdTZdizOlOBNgbtzn7q8xqJYDgumHR9ddK5liwiicxZey2OVOuWgbk2t3xUn1itCb
	uwS01CKzFQV7MfzP1aU821OextNFNzf3J8xIJJU0bH7g24QI+xLLHm+Qw24mO1nLn2aKglSlfrl
	3Spj+sbR+xes5vOG+Ob3Va9sQkrQUJrEHRKRzssYeXeWL5P8RsBf6ytwUzn63Ua4JWeAqMxZY8p
	9WQjI+JaO2XlQf77VwyzNlkEaiwqtw1Zy6o5wwa3ezVFGO4WJFRBzypd2WInqYKpOofPW7DZQsZ
	6baVooBVlu6Q4h1LleGmcyMcMA/mAyguvT3HE4IXzCCMmLOYUVKZc9hPN4M6uD3wezK/C8xDJUN
	BqDCGCS9VBSVavGn9ZiaKj2lmcs2osvBaHqdOo53EUc0fQSRKiGKsIsGjooUbukQXMNnpUo2UxQ
	Jqjmfi/dPDV4dXHR4MVA==
X-Received: by 2002:a05:690e:4009:b0:682:bf1:d303 with SMTP id
 956f58d0204a3-6820ebc1c50mr5808525d50.103.1798312363998; Sat, 26 Dec 2026
 11:12:43 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_DFF54D075A84892BDDBEEF67AA16AD4E680A@qq.com> <tencent_C7DE5AEC3BAA62AC7268FD4E1B5854891F0A@qq.com>
In-Reply-To: <tencent_C7DE5AEC3BAA62AC7268FD4E1B5854891F0A@qq.com>
From: Victor Nogueira <victor@mojatatu.com>
Date: Sat, 26 Dec 2026 16:12:33 -0300
X-Gm-Features: Aa3M54raVA70vqZb114BJtfCk7k4udv_k13ImA9US6vXMk_YDEbgGcX4fY3Jyc8
Message-ID: <CA+NMeC9W9nxJUbPS0m3VfZb_jGiKjvmOEETX8n11PM_EhYRY=w@mail.gmail.com>
Subject: Re: [PATCH net v2 1/2] net/sched: sch_qfq: handle reentrant
 qlen_notify in qfq_dequeue()
To: pikaball <pikaball@foxmail.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jeremy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 10:33=E2=80=AFAM pikaball <pikaball@foxmail.com> wr=
ote:
>
> qfq_dequeue() caches q->in_serv_agg in a local pointer before calling
> qfq_peek_skb(), which invokes the active child qdisc's ->peek()
> callback. A child qdisc may drop its last queued packet during ->peek()
> (for instance sch_netem feeding a zero-limit child qdisc) and call
> qdisc_tree_reduce_backlog(), synchronously re-entering
> qfq_qlen_notify() -> qfq_deactivate_class() -> qfq_deactivate_agg().
>
> When that occurs for the last active class of the current in-service
> aggregate, qfq_deactivate_agg() already charges it and selects a new
> q->in_serv_agg via qfq_choose_next_agg(), unlinking that newly chosen
> aggregate from its group slot with hlist_del() (setting pprev to
> LIST_POISON2) and advancing grp->S.
>
> Once qfq_peek_skb() returns NULL (len =3D=3D 0), qfq_dequeue() continues
> with its stale local in_serv_agg pointer and invokes
> qfq_choose_next_agg() a second time:
>
> 1. If another aggregate is eligible, the second qfq_choose_next_agg()
>    overwrites q->in_serv_agg and strands the previously chosen
>    aggregate: it still holds active queued packets, is no longer
>    q->in_serv_agg, and has already been unlinked with LIST_POISON1/2.
>    Subsequent class deletion, qdisc replacement/deletion, qdisc reset,
>    or netns teardown enters qfq_slot_remove() and faults in hlist_del()
>    on LIST_POISON2:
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
> 2. If no further aggregate is eligible on the second call,
>    qfq_choose_next_agg() returns NULL and qfq_peek_skb(NULL, ...)
>    dereferences a NULL pointer.
>
> Reload q->in_serv_agg and retry whenever q->in_serv_agg changes or the
> peeked class becomes inactive across qfq_peek_skb() (bounded because
> each deactivation removes an active class and reduces sch->q.qlen).
> If qfq_choose_next_agg() still returns NULL, warn with
> DEBUG_NET_WARN_ON_ONCE(sch->q.qlen) and return NULL.
>
> Discovered by an AI code review agent and reproduced in QEMU (KASAN) on
> an unmodified kernel without error injection using the two tdc cases
> added in the follow-up patch (a root qfq qdisc on dummy with class 1:1
> hosting netem delay -> pfifo limit 0 and one or two delayed peer
> classes).
>
> Before this patch, tdc case 7e31 triggers a NULL pointer dereference in
> qfq_dequeue() and tdc case 7e32 triggers a LIST_POISON2 GPF in
> qfq_deactivate_agg(). After this patch (built with W=3D1, KASAN, and
> CONFIG_DEBUG_NET), all 13 non-scapy qfq.json tdc tests including 7e31
> and 7e32 pass cleanly without warnings.
>
> Fixes: 462dbc9101ac ("pkt_sched: QFQ Plus: fair-queueing service at DRR c=
ost")
> Cc: stable@vger.kernel.org
> Signed-off-by: pikaball <pikaball@foxmail.com>
> [...]

Looking at this again, I see a case that still causes an oops...

It's essentially the same idea behind your reproducer, but on
agg_dequeue's peek instead.
It needs a qfq as the child. Something like the setup below:

tbf 1: (root, rate 8kbit)
 |
qfq 2:
 |
 +-- class 2:1 (weight 1)
 |    |
 |   qfq 3:
 |    |
 |    +-- class 3:1 (weight 1)
 |    |    |
 |    |   netem 4: (delay 100ms)
 |    |    |
 |    |   bfifo 5: (limit 500)
 |    |
 |    +-- class 3:2 (weight 10)
 |         |
 |        pfifo (default)
 |
 +-- class 2:2 (weight 10)
      |
     pfifo (default)

Now say the inner qfq has two packets left, A and B, both in the netem
class, and B is larger than the bfifo limit, so it gets rejected:

outer qfq_dequeue()
  agg_dequeue()
    qdisc_peek_len()
      inner qfq_dequeue()
        qdisc_qlen_dec()                qlen 2 -> 1
        agg_dequeue()                   takes A
          qdisc_peek_len()
            netem drops B               qlen 1 -> 0
              outer qfq_qlen_notify()   class and agg deactivated
      A is requeued in gso_skb          qlen 0 -> 1
      returns the length of A
    list_move_tail()

If the deficit is smaller than the length of A, list_move_tail() puts
the class back on agg->active, but agg is no longer in service or in a
group slot.
After that cl_is_active() is true, so new packets don't schedule the
class and it stalls. Deleting its child qdisc then calls hlist_del()
on agg a second time and causes the same oops you reported.

To be clear, the idea behind your patch looks fine and is not the one
introducing this issue, but since you are already touching this area
you could fix this one as well.
What fixes it, on top of your patch, is decrementing the qlen after
agg_dequeue returns a packet:

skb =3D agg_dequeue(in_serv_agg, cl, len);
if (!skb)
        return NULL;

qdisc_qlen_dec(sch);

That way, the inner qlen doesn't reach 0 while it still holds A, so
the outer class isn't deactivated by mistake. hfsc_dequeue() already
does it in this order. WDYT?

cheers,
Victor
