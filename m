Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796888260;
	b=FX4FhLf2SFNI+2Hk4rHy5e+xyAwOBDmDMe4Eyze4MlnVA8p/K/5crzCgeALLHvdv9Lfn
	 IASkQukLQfKYdk4WSHk7k5rtGzeZO4aFuPgYPb/VH8p9Rm4qxNpOlualis/MmGA2qhefz
	 lie+jdDvD7MNstpyASThKrWB3jc+MKTgjud1X3kRKe85P/ilf+TVXMMCqiqwQWTKjg/0h
	 3f3OAGhUWfbuk8ze/1P2/GWPngGPATZcuuIHmP11Y/prGWLhX2trQNSrf1iPUZFYjHPCt
	 SS6AEgoizOksX6U00m8YX+NJrLSiE4sw0fb9pIUmTpQDEZS5rm19x+yCrRuOJGSU+/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=sEwpSXmYDUS7F0Zp6e7l6O2AUaxmnEN40HQClAY7TkI=;
	b=eHgKwrF35zgas4vCaV6mSZZsmGMlz7Xr0iSx4lnnwIm5+zyr+sDqriWmUD1f8/DtRzMJ
	 urscVgm0VO7j3z/LJYqPkSpEIs/2wCG4utTE/OPp6KsfmlKbxPKDjXUmL71bJCMud11Bd
	 SDIQbQX8xyVs+UWxljNCXKGz7rnPHx2oNeq+XkSm2ju/h2tlftugT2V++Ke0UJtS4Q6oX
	 iddV5FYFQLNmwGjhP5dZ1ViojDN8qJyV76qyJ/IwJV43ZLtW3ywx2Zt02jWiy/b23kq4R
	 hSAgdi/4FXoxhkfsNDfQgYDnAbQK/3Tr8KrZBZG7MIr/X0zi9upAmm7Y2tJz9QuOeHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=q8jg80eA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A670D606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 07:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A670D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=q8jg80eA
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8dfd7870927so1131667b3a.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 23:37:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796888259; cv=none;
        d=google.com; s=arc-20260327;
        b=KuYdwloJj9ozpQ3NePk8tySe9gem0E32WjCt1bfJY6BmkHhroS9iUQ/6YBEerFpnu6
         dde3wXs3C9kHreK7sUyu5BOUBMxh9O6uZlNSfACKkBWwo9MSYu+cjBdG7lFFbfEw4eng
         F8KbCM/BOkzb10QcW9YkHjWWl5I9jOKabBcq0cfr4JUlcnIZE7OAM77DNDKe193oY9ce
         PI9CDgg3Dv7YILsz7MHrTEuxsGrKZJr2DZIzzn8Wx21Zad1A4HVmt1pgb5KM+QGBRaPG
         7mhPHv9P2z7OG+8ddmI6xNFK4HMKnTDexCM/6HjtfAtU77BQVXOTYg8DlEBuGvtml8DW
         hVQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sEwpSXmYDUS7F0Zp6e7l6O2AUaxmnEN40HQClAY7TkI=;
        fh=aDUZZ9N6NPmO6DMPx8G1ADwl9DVnQFUvUJ2oivftvxg=;
        b=dOIUJI13xKxYHpbYJd+TDrSMFBC/6JSjJJUDbklfY0zYaLHOf3SqstQmsJi3B+J//p
         ahkfuha4xdL3evPM4za/XQMo9CmeDMTOW/ZW0TrdRaiAepWJ42ynQNBF3qCqsWXvuGSM
         5rSNRsUA2PV/DwXtXc7a83kHlCYfbl6Y6hGNRljzHo+Ltqs/BL99d9FUmRc6HzF1SwNb
         R4CEByT/LvPO4kg1yzV7TqPZTMcBRZ6xbNmoOkuQszAWq8jjowiHh/mzo0SV4TXB+k6J
         UTHFdP+ZyitSRqNLtNfsRBJsMWN2WabdBTojVWUvwxZ9d8RZ1bcX9VCiUrmrmWmRufTE
         fIfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796888259; x=1797493059; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sEwpSXmYDUS7F0Zp6e7l6O2AUaxmnEN40HQClAY7TkI=;
        b=q8jg80eA9taqavdGAh8Rbc516lEsleVbfk4svR1KOpGvniwuwEtt7VQTK44DDsBm3t
         d2pPaOlOU4X86LGZfxMVGEkfjGcEOE72SulNSiQAN9X2O9KJQYnTXTLVcz+18KNhx0RC
         VVSWjqeI+Kkmuz7IbrnbWUrHbBlzr+7HdMYXs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796888259; x=1797493059;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sEwpSXmYDUS7F0Zp6e7l6O2AUaxmnEN40HQClAY7TkI=;
        b=sTteIa+qWjhA3KF8pqIU4TwOZnReZkkYweIIeTet46Cx665vdumB0rWgql3Xp6LEBn
         pXuDPLrc78SpDpl+hT9aLXH1gNalZhDMCaUHjtR0ahvygFNUfaTwO3SIYij0xACVXfg+
         5ZRfieqVk1pyqZCe9E1woyhaW1IZaBP28dqcogbS7ECujIU0kucET0U5PPNBGXFA8lj4
         a/Z8jPq//VI7TbfpTWuup3rbQQ+Gl8WGxx0lD3/41snQEV4TlYk/XbKA72Q8sdqtycwW
         qjzO1cQYQJyjrLP9l4XZzUVw7CJ6XoXiPgwVzYXi47qhl2yiNEjhEWOzMMZMF4XyIo8G
         tM0w==
X-Gm-Message-State: AB4q+uF1jtDgrjEDG16pX9WfLxOtckISaCvzto/TXEUvU25wcQ75C8aK
	8WP7NAvwHVbWWTT/L9ngM1v8n5YCuOnYV//oCj8kx2yRs9n/UoqYvdfcrKQCrFXCYSiCbyBPALN
	Wwl3PkOk8Ar1TggE1GhrZh4hOVOya5XS8axrtNMCZ9+Miw7JKxQZ7wESu
X-Gm-Gg: AZFdTZd09xVgoCd+FO1kESZhv1hMIViYo10yPLGvAxI1kgf7eirLkYkKh1v9EwjYaUe
	X47XMwNvH28wp1q4svB713JupJCbrHAg/zyZQ119EbYxNpbr5c/OMpAyacpyHUf8Pt4y/hPbKhP
	Vksliz7GBZCaAi/JkaoPAtqvqhfzhwFZwfPudrzd6bpFhkpfPF3uTRvz3Bxb3L/MBNKTYpZUyJo
	VD0efWHXtUBAGFWsVzM4hYkDeSU6qLFVyOmgLx00MBGH6hNhF/cbC0bq6CrkNXHaTVBrsiJuh3s
	/bG0zb18z+6tx7szkArmhVm7Xa2rq0klc1QckaDftavhNUvjO4HGA+YKhgANJEGjrqcSbQAUVzF
	kOzCTYf/1veSZ50Z/xiCYvndm5BYxF5jLhRSlYwT2fIWRnlfR6vy2mSnC8Kx4/ZGEZSWGopfLNY
	eiED49XkVW8TxWt5q4PQ/y9cfbviIZO70CK2i/qBa/v/a3oWzc5z6qfL0eaVq7T6CO+2DMkf0SE
	ONujvcbJUrJzlxrh7pO/+wHmIc3
X-Received: by 2002:a05:6a00:92a7:b0:8e4:d84f:643e with SMTP id
 d2e1a72fcca58-8e4fcf7413amr5174817b3a.9.1796888258815; Wed, 09 Dec 2026
 23:37:38 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <QDISC-R0QC.v1.r0.20261125082538-1@mojatatu.com>
In-Reply-To: <QDISC-R0QC.v1.r0.20261125082538-1@mojatatu.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Thu, 10 Dec 2026 02:37:26 -0500
X-Gm-Features: Aa3M54rP4Q9-yYL5tQM1LLu8d3UVZGz6o7_jaS7_JQhG1QlgQ4Z1nPnxeP6QZDw
Message-ID: <CAM0EoMmDALiVqQhO+GwXG0RTvf7kwUyEmhDcB_Ph_zRY+1q_Cg@mail.gmail.com>
Subject: Re: [PATCH net] net/sched: sch_frag: guard against same-CPU re-entrancy
To: netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 5:33=E2=80=AFAM Jamal Hadi Salim <jhs@mojatatu.com>=
 wrote:
>
> This is a followup of commit 975b5b067f52 ("ipv6: sr: restore network
> header before routing and forwarding") as reported by Sashiko. That chang=
e
> fixed the negative L2 length that could reach sch_fragment(); this patch
> addresses a separate pre-existing bug in the same fragment path.
>
> The issue:
> sch_fragment() holds the per-CPU local_lock_nested_bh across
> ip_do_fragment()/ip6_fragment(). Their sch_frag_xmit() callback calls
> data->xmit(skb), which may re-enter TC egress (cascaded act_mirred
> redirect to a qdisc that calls sch_frag_xmit_hook() again on the same
> CPU). Re-entering re-acquires the per-CPU bh_lock:
>
> - on PREEMPT_RT this is a real spin_lock, so the same-CPU recursion
>   self-deadlocks;
> - on non-RT the inner call overwrites the shared per-CPU sch_frag_data
>   (dst, cb, xmit, l2_data), so when the outer fragment loop resumes it
>   uses the inner call's stale state.
>
> With the lockdep detector built in, the recursion reports itself as:
>
>  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>  WARNING: possible recursive locking detected
>  7.3.0-rc7+ #44 Not tainted
>  --------------------------------------------
>  python3/20084 is trying to acquire lock:
>  ffff8e80bd7b44d0 (bh_lock#2){+.-.}-{3:3}, at: sch_fragment+0x288/0x560
>
>                 but task is already holding lock:
>  ffff8e80bd7b44d0 (bh_lock#2){+.-.}-{3:3}, at: sch_fragment+0x288/0x560
>
>   Possible unsafe locking scenario:
>
>         CPU0
>         ----
>    lock(bh_lock#2);
>    lock(bh_lock#2);
>
>                  *** DEADLOCK ***
>
>  Call Trace:
>   <IRQ>
>   sch_fragment+0x291/0x560
>   sch_frag_xmit_hook+0x74/0x90
>   tcf_dev_queue_xmit+0x1f/0x30
>   tcf_mirred_to_dev+0x2da/0x560
>   ...
>   sch_frag_xmit+0x169/0x260
>   ip6_fragment+0x8dc/0xa70
>   sch_fragment+0x33f/0x560
>   sch_frag_xmit_hook+0x74/0x90
>
> The Fix:
> Prevent same-CPU re-entrancy by recording which task owns the per-CPU
> fragment state. A deeper call must not re-use the outer call's per-CPU
> state, and it must not transmit the skb: sch_frag_xmit_hook() has
> already determined that the skb exceeds its recorded fragment MRU. Drop
> it and return an error instead.
>
> Owner identity, not nesting depth: on PREEMPT_RT a second task that
> reaches sch_fragment() on the same CPU waits for the real spin_lock and
> then works on its own state, so only the task that already owns the
> state is the recursive one. A depth counter would refuse that contender
> too, and reporting -ELOOP for it would be wrong.
>
> Conditions to recreate the bug:
>   # Minimum privilege: CAP_NET_ADMIN in a user-owned network namespace,
>   #   e.g. via `unshare -Urn`; nothing outside that namespace is required=
.
>   # Build with CONFIG_DEBUG_LOCK_ALLOC=3Dy for the recursive-lock splat;
>   # on PREEMPT_RT the same recursion is a hard self-deadlock instead.
>   ip link add vetha type veth peer name vethb
>   ip link add vethc type veth peer name vethd
>   ip link add vethe type veth peer name vethf
>   for i in a b c d e f; do ip link set veth$i up; done
>
>   # outer: reassemble the fragments on ingress, then redirect to vethc
>   tc qdisc add dev vetha clsact
>   tc filter add dev vetha ingress matchall action ct zone 1 \
>       action mirred egress redirect dev vethc
>
>   # inner: the refragmented egress re-enters sch_fragment() on the same
>   # CPU while the outer call still holds the per-CPU lock
>   tc qdisc add dev vethc clsact
>   tc filter add dev vethc egress matchall action ct zone 2 \
>       action mirred egress redirect dev vethe
>
>   # then send a multi-fragment IPv6/UDP datagram out vethb (the zone-1
>   #   ct reassembly sets cb.mru so the redirect enters sch_fragment()).
>
> Fixes: 20d677d389e7 ("net/sched: Use nested-BH locking for sch_frag_data_=
storage")
> Reported-by: Sashiko (gemini) <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/patchset/20260827092345.2301937-1-fouriezha=
ng@tencent.com
> Link: https://lore.kernel.org/netdev/20260827092345.2301937-1-fouriezhang=
@tencent.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>

sashiko nipa found a "medium" issue - i will send a v2.

pw-bot: cr

cheers,
jamal
> ---
>  net/sched/sch_frag.c | 23 ++++++++++++++++++++++-
>  1 file changed, 22 insertions(+), 1 deletion(-)
>
> diff --git a/net/sched/sch_frag.c b/net/sched/sch_frag.c
> index 75ee52750919..980f1490b027 100644
> --- a/net/sched/sch_frag.c
> +++ b/net/sched/sch_frag.c
> @@ -17,6 +17,7 @@ struct sch_frag_data {
>         unsigned int l2_len;
>         u8 l2_data[VLAN_ETH_HLEN];
>         int (*xmit)(struct sk_buff *skb);
> +       struct task_struct *owner;
>         local_lock_t bh_lock;
>  };
>
> @@ -98,10 +99,19 @@ static int sch_fragment(struct net *net, struct sk_bu=
ff *skb,
>
>         if (skb_protocol(skb, true) =3D=3D htons(ETH_P_IP)) {
>                 struct rtable sch_frag_rt =3D { 0 };
> +               struct sch_frag_data *data;
>                 unsigned long orig_dst;
>
> +               data =3D this_cpu_ptr(&sch_frag_data_storage);
> +               if (READ_ONCE(data->owner) =3D=3D current) {
> +                       kfree_skb(skb);
> +                       return -ELOOP;
> +               }
> +
>                 local_lock_nested_bh(&sch_frag_data_storage.bh_lock);
> +               data =3D this_cpu_ptr(&sch_frag_data_storage);
>                 sch_frag_prepare_frag(skb, xmit);
> +               WRITE_ONCE(data->owner, current);
>                 dst_init(&sch_frag_rt.dst, &sch_frag_dst_ops, NULL,
>                          DST_OBSOLETE_NONE, DST_NOCOUNT);
>                 sch_frag_rt.dst.dev =3D skb->dev;
> @@ -111,14 +121,24 @@ static int sch_fragment(struct net *net, struct sk_=
buff *skb,
>                 IPCB(skb)->frag_max_size =3D mru;
>
>                 ret =3D ip_do_fragment(net, skb->sk, skb, sch_frag_xmit);
> +               WRITE_ONCE(data->owner, NULL);
>                 local_unlock_nested_bh(&sch_frag_data_storage.bh_lock);
>                 refdst_drop(orig_dst);
>         } else if (skb_protocol(skb, true) =3D=3D htons(ETH_P_IPV6)) {
> -               unsigned long orig_dst;
>                 struct rt6_info sch_frag_rt;
> +               struct sch_frag_data *data;
> +               unsigned long orig_dst;
> +
> +               data =3D this_cpu_ptr(&sch_frag_data_storage);
> +               if (READ_ONCE(data->owner) =3D=3D current) {
> +                       kfree_skb(skb);
> +                       return -ELOOP;
> +               }
>
>                 local_lock_nested_bh(&sch_frag_data_storage.bh_lock);
> +               data =3D this_cpu_ptr(&sch_frag_data_storage);
>                 sch_frag_prepare_frag(skb, xmit);
> +               WRITE_ONCE(data->owner, current);
>                 memset(&sch_frag_rt, 0, sizeof(sch_frag_rt));
>                 dst_init(&sch_frag_rt.dst, &sch_frag_dst_ops, NULL,
>                          DST_OBSOLETE_NONE, DST_NOCOUNT);
> @@ -129,6 +149,7 @@ static int sch_fragment(struct net *net, struct sk_bu=
ff *skb,
>                 IP6CB(skb)->frag_max_size =3D mru;
>
>                 ret =3D ip6_fragment(net, skb->sk, skb, sch_frag_xmit);
> +               WRITE_ONCE(data->owner, NULL);
>                 local_unlock_nested_bh(&sch_frag_data_storage.bh_lock);
>                 refdst_drop(orig_dst);
>         } else {
> --
> 2.43.0
>
