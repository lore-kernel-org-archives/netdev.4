Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798733375;
	b=DjSFncN9sexJB2NQ7VHIU8+CUhtD3d2Pco/x1ZPfRcspm7ifMPSQN8njDDuIwwuCUPa+
	 TuWeTMCuNGH+HBv2D6nu793xZ/61mksz9wNNF4OcoIX0P+EdWuf+rjT3rR1g47B5+noFq
	 G6w4uxYjhr/Q8/Lf9EeVCcCTckpvfgWBx0SNwrdhvt9PATo1SAk78OUL7UXM+Idb3cRP5
	 neSTB7w+qbAd81fwW9uTo+p8tbIjVfc7lBSyYpOIO4bS0mTcdgSqMPVyfzvvGKpwMCeY8
	 QKl+QJ46MLzqMRFaJ5u9jArsXrC866OEsYD0Q00NQn8dacViGlBOTq7G+kxTAsSIR/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xTAgqlOdowpyE5oavB/+sD3K+fTNxVEDp1cru4uVOPg=;
	b=iaBoeZkSmJr2i3F8Lj2lQ+coPIqLtye8BRQxiI0zsddbv5QmIpfF4pZTtKwLOwzfNi2x
	 sJqQIO1+VGAbz/drJfF3xk+aUIuWstJsa92bKvWKa4I5CGMQ1sRIz5YexotQncQ7m253W
	 mhjfGHNmrKYuRmol3x0yl8FOT7Myp/iWEUBJhCiYZucU2/+pfgPAjBQ5IFrXTM6WfzUyM
	 LOja9DKql06a1o/NmD6WjERIMV1a7bAEHWL1wUoWAHJHah36bGzjIMoMeRn9VZ8FUZk2R
	 L7Q3mE8YyyTft+ykKZZLOxCxKtlF5exFwopp9E3B5S/xTDuh3Bf++2LjGJaAlRho8XA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEH7w7st;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7B4606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 16:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D7B4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEH7w7st
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f1cecbcc5dso2365277e0c.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 08:09:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798733374; cv=none;
        d=google.com; s=arc-20260327;
        b=okffZgqWrSwZaaKp7SdQY2TLmQN84daY35LsuYzSt977Ix+fWDBHTQbCpFWyR+79lD
         MMjzQLxAAXSjsRAH6ULh83tzdOWdXnlivibWqbx3qVR3bmO2OcUMkvnxiuzGx5Q+h2qL
         Ub3De+pdmKaBaQsNP+b4ITsVul1S9B7eNC5VBdteVJdtd64sd7b4ChtzrBTBMB2Qex62
         6t4MupHqdmtpt7jlJYEQwvN22AY0ylFs613nvHK9ssx6Bvfb1cNImYejRb18tfUSNw9g
         NJEQIbv8iLx/cVjutMYsoZn2JuEYXL7gn9jaG9eDFqK0a4an/n211YigK41CO0iy3Lrn
         mUAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xTAgqlOdowpyE5oavB/+sD3K+fTNxVEDp1cru4uVOPg=;
        fh=a03A7Ql50DLUpYKWdMKU3Yj8D4/4oefl8oc1hx5RAJI=;
        b=FqjxK6mCY8ny8jCBQFfoanPvrWFxKkLS2RpSB3vUSKpI8rf3HWaEhypjx4dYVFeSeP
         ecKYnxTc3jI7Uk4h85vgHQnyD0P2a0jRRAKAamqu36GnsBcZj4/B8PElRPBp9D4vAiBC
         p9yZl0dlNbRZn6gbdAFjLkjle97TT+j7ZYg/K0ExkjyC7wyl+Lg6Df6Kf91YqqbioGiU
         9BsA4+yO5QLSIeD0eqveLGXZhvkgBBRhYr62DrV/tipVu1PiuwYnXjpAJu9CuRRxKxGz
         6LrbLegGYVALZMH00qbfwazwvUwSAn7RaOSuxk1vjVu4AGuaL0xpimbeO2NfL7vDBsFd
         NwcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733374; x=1799338174; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xTAgqlOdowpyE5oavB/+sD3K+fTNxVEDp1cru4uVOPg=;
        b=gEH7w7stL+DdEVzmADoL6FNGuDhzq/4RPXsKohV0AoN65GEopZoEbZMifIuvkehvA0
         MZCeNuMOiOoo9+SPWQGfcOv7nKGVhuA8XQ2O3tMN5efs1OVcxnzhhs8jITXsRIQ5lAr+
         /8Q3HMd9wwFWnrRm8EPf8+zl8YI5Vgnvok0BTjCSlBc7nI1a8RVDzCFyGzP3u+RBQnqy
         Jf8WwKjqFCMZUDXEXwf/Gllde4ReouPHGcI2sjGdZpt30ej7O7W+ahfKgi0jHyRowUbi
         1+k3GhPZBt9XrnlsFKe7gTXdyu6KzdtCHe7jTzPfT9CSsNG6dvDaPAjapO5J4tJ0uqAy
         I0eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733374; x=1799338174;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xTAgqlOdowpyE5oavB/+sD3K+fTNxVEDp1cru4uVOPg=;
        b=hJ3QjTObYgijqsxqZ4vvtJAl5KLMFWdhUhKW97/cSWYnWZNOIFEreCHQ1ZqbDS9o7E
         WMMjxeYlDGjZKVnf1qdoevp0u4dgalSLWZJeXAKGuVd0YGJgyIwPAy2SSC0JWcXDBXh+
         KvvmlQWNOgelI5XxcUxF+IHYZi7eXbyAl4LcU55Ad1YllAbLaamItZ2sb0gglF7TTtVc
         jE5Pn4aQUS5tWQyZsj6sMKYTa8ER+RJIITFqT2KAUuft9RH3PuE0mIn7BakzbZ32yzLm
         B2UJFKZK7LyGLEgOCaLbmREVZEw/Gg4GAY+DaGE8p3Xc+8n0VhxjokXi0oo1A074YhI8
         DBxg==
X-Forwarded-Encrypted: i=1; AL+hErFW7RQtiTUMXdopkCnpP4dAKqbemDQ6T51Lgk1L+Rkbv+LZv8/mCMnsoCpBvWs+HkC1M76WgFE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+hNYfoPBJewnVefWknVr2+Jp+nuHODSpeG14HNDNMYoffyrhA
	DyT5heFGgOH70WGAbxGPvUsEwevLva+7tcoh8CL8p0FZM0DizERSeFeuy2bt4G91tDuNDYu3yzS
	DxJFpc8hfSE7KQzxD2A3h4F2EQFbh+fM=
X-Gm-Gg: AZFdTZe8FjPXFnNjoeTAykwFSe7Bnyr2a6DSe4HH4/JACIj6I7LeUQ9ZPsQMry4C/jR
	73c/kpjGT+iBS21+ZxIe96x7naNuLJadw9NnJcARxWGn//a6qj9DxoTBZfkpnKVE2t1mLpbNPxZ
	WWnc9RR9ro85JQyE29mB4odo0eOXst38V5FqrSj8PIRgl1Aehjz9zyBnjkb0DafQe3PkGkNkMQU
	sFRpME8I5CCU+GGTShub3Kyi1wbqSa/4c3HhMkVQFXkFsMYA0gcrQFVMOAdQTvdxxuFoxsvjRkN
	E4GKQMWPvLuYB2WexrwhHgDXW82buC37Bg/0H9NkG22NXxQeuLZL2CSqIuXOm/Grl+xfA634AOd
	2s77MZkdQ4FtLvyOLBpIIBaHnVf3kwUuX+yo6Mnzc36Dk4KZ77j7UFUaQFx0=
X-Received: by 2002:a05:6122:489c:b0:5f0:d45:476 with SMTP id
 71dfb90a1353d-5f1f4b07854mr7748120e0c.1.1798733374327; Thu, 31 Dec 2026
 08:09:34 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231152445.263047-1-kwl3434@gmail.com> <179873103789.3287.16457145043844584247@kernel.org>
In-Reply-To: <179873103789.3287.16457145043844584247@kernel.org>
From: Tree t0 Tree <kwl3434@gmail.com>
Date: Fri, 1 Jan 2027 01:09:21 +0900
X-Gm-Features: Aa3M54qjy2RVGx8rfy-9NNJyhXbzYVc0aiBhspX3SMytT5CW3iu3rOyHCgUfToI
Message-ID: <CANryNw0-9tUA6ZGtJsTtNjS--Cy=PYOCwM9047XJ3a+KqCeH0g@mail.gmail.com>
Subject: Re: [PATCH net] l2tp: prevent connecting socket to a dead PPP session
To: netdev-bot+sinfo@kernel.org
Cc: James Chapman <jchapman@katalix.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 Hi,

    Thanks for the reminder. Here is the missing information:

    1. How the issue was discovered:
       Found via LLM-assisted code audit followed by manual code inspection
       and locking/refcount analysis of net/l2tp/l2tp_ppp.c.

    2. Runtime reproduction and observed symptoms:
       The race was reproduced and verified at runtime in a local QEMU
       (virtme-ng) VM running mainline commit f69035c81d (7.4.0+) with
       CONFIG_L2TP=3Dy, CONFIG_L2TP_V3=3Dy, CONFIG_PPP=3Dy, CONFIG_PPPOL2TP=
=3Dy,
       CONFIG_KASAN=3Dy, CONFIG_DEBUG_KMEMLEAK=3Dy, and booted with slab_no=
merge.

       Because the race window between l2tp_session_get() and
       mutex_lock(&ps->sk_lock) in pppol2tp_connect() is narrow (preemptibl=
e
       sleepable context, racing against l2tp_session_del_work() on l2tp_wq=
),
       we temporarily widened it with
       schedule_timeout_uninterruptible(msecs_to_jiffies(50)) right before
       mutex_lock(&ps->sk_lock) to deterministically verify the leak and th=
e
       fix across 10 unprivileged ("nobody") "unshare -Urn" runs (each
       creating a UDP tunnel and pre-existing PPP session via netlink, then
       racing connect() against L2TP_CMD_SESSION_DELETE and exiting):

       - Unpatched kernel (with the 50ms window widening):
         * All 10 runs returned connect() =3D=3D 0 on the dead session.
         * After all processes and namespaces exited (checked at 8s and 13s
           after writing 1 to /sys/kernel/slab/net_namespace/shrink):
             [BASELINE]           net_namespace objects=3D1
             [AFTER_10_RUNS_8S]   net_namespace objects=3D11
             [AFTER_10_RUNS_13S]  net_namespace objects=3D11
         * kmemleak (after 8s+ wait and two scans) reported 20 unreferenced
           objects (leaked l2tp_tunnel, l2tp_session, and PPPoL2TP sockets)=
:

           unreferenced object 0xffff88800185d000 (size 256):
             comm "ip", pid 252, jiffies 4294697706
             backtrace:
               __kmalloc_cache_noprof+0x34b/0x3b0
               l2tp_tunnel_create+0x88/0x430
               l2tp_nl_cmd_tunnel_create+0x354/0x9a0
               ...

           unreferenced object 0xffff8880064c1400 (size 512):
             comm "l2tp_det_verify", pid 253, jiffies 4294697726
             backtrace:
               __kmalloc_noprof+0x3a1/0x490
               l2tp_session_create+0x66/0xc60
               pppol2tp_session_create+0x54/0x1b0
               l2tp_nl_cmd_session_create+0x712/0xeb0
               ...

           unreferenced object 0xffff88800818d000 (size 1024):
             comm "l2tp_det_verify", pid 254, jiffies 4294697727
             backtrace:
               __kmalloc_noprof+0x3a1/0x490
               sk_prot_alloc.isra.0+0xf1/0x1d0
               sk_alloc+0x2d/0x6d0
               pppol2tp_create+0x29/0x200
               pppox_create+0xdf/0x1f0
               ...

       - Patched kernel (with the exact same 50ms window widening):
         * All 10 runs returned connect() =3D=3D -1 with errno =3D=3D ENODE=
V (19).
         * After exit and shrink:
             [BASELINE]           net_namespace objects=3D1
             [AFTER_10_RUNS_8S]   net_namespace objects=3D1
             [AFTER_10_RUNS_13S]  net_namespace objects=3D1
         * kmemleak reported 0 unreferenced objects.

       - Clean patched kernel (no delay instrumentation):
         * Normal connect/close regression test (100 iterations) passed
           (100/100), and 30 unshare -Urn stress runs left net_namespace
           objects at 1 with 0 kmemleak reports and 0 KASAN/BUG warnings.

    If a v2 is needed for review feedback, I will include these details in
    the commit message.

    Thanks,
    Kiwon Lee


2027=EB=85=84 1=EC=9B=94 1=EC=9D=BC (=EA=B8=88) =EC=98=A4=EC=A0=84 12:30, <=
netdev-bot+sinfo@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
