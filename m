Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409993;
	b=aW5GLOv0/GuTfUrEY3b17TDtOppBBWgakY2YXJNSIahigVg17kb0gEseRMfT4dVTVP8r
	 mvhxHTVYt4VeOKVq+KpqZu8zR28Ne209O6i2HfVTFrdJdovGBlQn039uzJ3/Pbqj+1PRR
	 v/qA5hqDUZYmDi1CGR3R52gr6LKaIrKNLc06OsdAJbbQ68NoqjAAsHcgBvBc/BuAvxv5l
	 PfvxDNIUeDzJyUDjF738jl44ABfT9I1d53AlDw4FhQgDMRbE/VXYhtZUCP1eP4D76oRyl
	 xPYU/Lt0DhcAUGDly6FcgMpSSytCNP8ePt/7BPYXPdo537Z1bkXwnsNElKe/44PFFuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=eZ5EOuLqPcVXGRsrsWeAHj8XX+HKpe8p8vuXXw+uvOI=;
	b=Fm0NGwXGANrcOcx0SMfX3+jfeD5KRuVKCtecX3fnDp+rXXngrwcfN8aVQ3jYFGcAn0+u
	 v9p0jK+JHj1iEz2VEW+tj0aAhAxBK+EXfC1lnQ7Y1IJZpopUl6Vi1Ii5guug54p7mpOgV
	 I/EFiaq1Y7t8HPXZD9mD7bB/uqTBj0PV4rkLVgWuNrmDv6lS5g0Fco52QqNYnvtNNu2AP
	 HqVL2L4YRa2fr+EB9G7GiLCGJYr9zvoTALrAD0kzlpGWY8Jfqih7t/p84ED5l/0ziR+Yd
	 hPA6Nuo3umMdIPM1U3fc5Z/ikSIOpiEJyX+z7mbUd8YqHOmiwNCXb7WoA133GN7jw3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RhGYelUT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003CD606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 18:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 003CD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RhGYelUT
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so907a12.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 10:46:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409990; cv=none;
        d=google.com; s=arc-20260327;
        b=XV4bWh6elfnlGp5Si3G6tlYyb1TYPlKBAu7FK9rzs4NSDsXdE3FXc6c5w6X5oUKuST
         Sb3FVE4BrKjw4T2XvrDO5VmokqCKxecykDiTr8XiOR8xz3SY9HzCWmwPkaZnYVygSsIf
         FfZ7DIRR2talt49+JZIong5uPoXkoPcMlmlg2hq0xNkNSRJkMxC0qUtTY1kChHztyjfK
         9N0qRR+4njvnsZGIzqkR0kwUn9RUvItMFvdFZfVBZMdSzuBW0BefIit6jgOdTTVdRmfC
         LBRJuJYgAFyGyIzafBOihW8/1ztB7eBylt+RsMX2FN1DocUBpLiDTgzfDQfW9tAuIGUy
         cb+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eZ5EOuLqPcVXGRsrsWeAHj8XX+HKpe8p8vuXXw+uvOI=;
        fh=11bw4lRRNZ9t72EeX5ACafCpgbysXkIgLqkBoNJtylc=;
        b=CIF1qlKJx/CZPb07mPrdeXNtOtJodghXquxR9J9cpez0SCq+DtAGSxuAPgYtJAoG6P
         ycurcLw4siI+5k5FdOgPcbBtfyKoxe++8LnceTpZ9Tw0E3Ai29EDXB+5g53bMlE0P5Hs
         h+ECW1d7QKI2wu7Fii2bmlqvWT+ZHyNhFW7h7vIclQNkxu0mznrmd1UMFPGIJTePekru
         +qzspLQJZa44/zDMObhJpwMizEAEs4DsorWKuAp76ZskAeQ39R2pP6dibStuxO2KP06a
         g6TfT1TkkY7kjrYV7WeqMyrCOOHyB9upNGle363ptIZKC3dXESHXqg/EdDdIUM/cqvU1
         f3kA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796409990; x=1797014790; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eZ5EOuLqPcVXGRsrsWeAHj8XX+HKpe8p8vuXXw+uvOI=;
        b=RhGYelUTxgdXniEPNWhATBIu/Oflf16xakRkVyoSNu+Bm2kFjWlAd//e50Ji6tMvDt
         MIsOO8nA836CC9XiwrjV8bdyae3+3Z/mIucBKYsTl/FzJqBX7MbQuD7SWYDRfS1majMp
         XvEVibDJ+7L7aFIM5sMMpTXR6/SLapccXp5LtcBFnGOwaYxTH15ynWC5ql1Y9eX5ZeKQ
         OfH/ZbGXj5yxbDvhBb2dsJUZz9CCSVeC7g7r/pU8xK5p5a3CTy41QDSQmayWNmnHaPYP
         SEz8U6siKFqvxJli0arCKaO7UonAYbDOEBYt8gyDzMPdGc4QGtR/vZrYJ3/112rEW9Co
         quWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409990; x=1797014790;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eZ5EOuLqPcVXGRsrsWeAHj8XX+HKpe8p8vuXXw+uvOI=;
        b=tHr4B+49SwIPQhWLHkLkYLftjSl2rMrkM4g2feq5iZX055xiewTKrOLlevd/iMMBnG
         hnz7TvOqt4Xp7a8KtSljrukeWx4JfLLRRPQwD3v/LpPhyo4lewSfRrsrju0jcBrFYwgO
         byJK2KQOxCgvD6K2WK97fNW8n4R9vzidkpHKArBHXFdxpDsvh4AtInKkioaS0jOtxvm+
         C7rGNGIxxSZca99TArE3uGVf7cDjZqnq4sfe6gVHVoqqgWFu4xg3uvMzmXydn82ggEuE
         0PMNOB7+ykb3+imTPZMj1JPuxHM3LfrwRHndIbg4SfPvMfnrwonab85qx9fH/HzNzX8/
         1ajA==
X-Gm-Message-State: APuU4Z9ni79KkiTi+ulSvfQybgsY46f9I+9yG19sg5tWkncvaQEynXMy
	NloUZnQmwbRYChQ2UmOxiEZ/n6WN8lh6moyRkQoFuDP9m3VV/dSlJ+40qDQ7eR9vtApq9q3E/T6
	XyHoJizImJc5epiux9rtidZtSN7jTPLSeE3HuMNAU
X-Gm-Gg: AZFdTZemgneKyVimTdZ3L0DD7NpgKHE24NvYhyDWGToXP7SbC8RRQAyMRj2c4e7ZOmF
	5XVwk0FR/r24K7q9cQJFkZNSA+ac0TuMrUkMdiQ9T/XEUo6pWMtEtjo+Rxeysdxje8aMdqofLE1
	W3Md4GxiWZfgBTniAJT/xzoJ3fxFmdHFmseJcnPstz0WNx1JfNHOLfU9CHCGS73ud2ddQdawR3n
	OfzTA6veawDSp3+dYYiSNytnlUmY7VPvOrxMPR12vckkjBd+inzTuZpuxk/qPFfGdvDzIQ9fjB8
	gPtgv+AaF+nI4WQWZfOFkraq/hIa1Ciy5MtS8rlbxgzSepV7+j/O2T9MiYtvkfWOnm1iQOXAR6s
	oWs+P0IqVxCuUev8hd04dd9WBpjDnixc9dQLc9bYazzWB+2oecrqrItD6UaJqJYx0m5QKuLqzzM
	/MdNGxIdor5IevOP1F0Tg67gO29zcG2EUYtgVVEswYGg5Yn3I/
X-Received: by 2002:a05:6402:3719:b0:6bc:c275:3deb with SMTP id
 4fb4d7f45d1cf-6bcd86074c0mr7239a12.33.1796409989908; Fri, 04 Dec 2026
 10:46:29 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <961d3d81ff49e8dd5829a298c8d3a1a11a1e9bfc.1796329894.git.tavip@google.com>
In-Reply-To: <961d3d81ff49e8dd5829a298c8d3a1a11a1e9bfc.1796329894.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 10:46:18 -0800
X-Gm-Features: Aa3M54rS5U2OsApBrpiPqS2bAfpLk5LEy0wLJJ9MT66xySnc-MNjIBn9s4C1owg
Message-ID: <CAHS8izM6YdE_MTnhE+hp4e97KQozi2sZ5q5zUSpgcPxzkyeR1w@mail.gmail.com>
Subject: Re: [PATCH net 06/10] tcp: reject unreadable skbs on TCP-MD5 and TCP-AO
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com> =
wrote:
>
> Software TCP-MD5 and TCP-AO compute packet digests on the CPU by mapping
> skb fragments via skb_frag_foreach_page() and kmap_local_page(), which
> dereferences NULL page pointers on unreadable net_iov fragments on both
> receive and transmit. In addition, tcp_ao_verify_hash() ignored
> tcp_ao_hash_skb() errors and compared the incoming option against a
> zeroed buffer.
>
> Fail signature payload hashing with -EFAULT on unreadable skbs and
> check hash helper errors across TCP-MD5 and TCP-AO receive and reset
> paths. On transmit, disallow devmem sends in tcp_sendmsg_locked() when
> TCP-MD5 or TCP-AO is active on the socket, reject enabling TCP-MD5 or
> TCP-AO keys while unreadable skbs are queued on the write or retransmit
> queues, and keep a defensive guard in __tcp_transmit_skb().
>
> This issue was found by code inspection while developing per-socket
> devmem RX and reproduced and verified with the accompanying devmem.py
> selftests.
>
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Fixes: bd61848900bf ("net: devmem: Implement TX path")
> Assisted-by: LLM
> Signed-off-by: Octavian Purdila <tavip@google.com>

This patch is too complicated for human review for me tbh. I would say
drop it and post it by itself in its own patch (or even series, yikes
this is complicated).

Or maybe a higher expert than me would be able to review this.

My LLM is pointing to many issues:

```
Wait, there is a TOCTOU race here that lets unreadable devmem skbs still
end up queued on an MD5/AO socket:

tcp_sendmsg_locked() only runs this check once before the send loop.
Inside the loop, wait_for_space calls sk_stream_wait_memory(), which
drops and re-acquires the socket lock. If no unreadable skb is queued
yet during that sleep (e.g. the send buffer held only earlier readable
data, or all prior devmem skbs were ACKed and freed while we slept), a
concurrent setsockopt(TCP_MD5SIG) (or TCP_REPAIR + TCP_AO_ADD_KEY) sees
tcp_tx_has_unreadable_skb(sk) =3D=3D false and installs the key. When
sendmsg wakes up, it loops around and queues new unreadable devmem skbs
without rechecking tcp_get_current_key().

A second path doesn't even go through tcp_md5_do_add():
tcp_v4_md5_lookup() derives l3index from addr_sk->sk_bound_dev_if, so
SO_BINDTODEVICE on an established socket can activate a pre-existing
IFINDEX-scoped MD5 key after devmem skbs are already queued.

And once an unreadable skb is queued on an MD5/AO socket, two bad things
happen:

1. On the normal xmit path, __tcp_transmit_skb() returns -EOPNOTSUPP,
which tcp_write_xmit() treats like a transient error (just `break;`).
sendmsg() already reported success for those bytes, so the unreadable
skb sits stuck at the head of sk_write_queue and stalls the connection
until timeout (or forever if ACKs keep resetting probe0).

2. Worse, on current `net` (90ae4042bd9f), if MTU probing runs
(tcp_mtu_probing=3D2, or =3D1 after blackhole), tcp_clone_payload() copies
net_iov frags from the devmem skbs (which have skb_headlen =3D=3D 0) into
the freshly allocated probe skb via skb_frag_page_copy() WITHOUT setting
to->unreadable =3D 1. (My tcp_clone_payload() unreadable fix hasn't hit
`net` yet.) That probe skb then has unreadable =3D=3D 0 with net_iov frags,
so it bypasses BOTH the __tcp_transmit_skb() guard AND the
skb_frags_readable() check in tcp_md5_hash_skb_data() /
tcp_ao_hash_skb_data(), and crashes with a NULL page dereference in
skb_frag_foreach_page() / kmap_local_page().

Rechecking tcp_get_current_key() after sk_stream_wait_memory() (or on
new devmem segment allocation) closes the sendmsg race, and checking
skb_frag_is_net_iov(f) in the hashers (or fixing tcp_clone_payload()
here / as a prereq) closes the probe bypass.
```
--=20
Thanks,
Mina
