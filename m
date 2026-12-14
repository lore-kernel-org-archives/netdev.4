Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797257972;
	b=cQFxS5LN7AAXEJhFE3OpryDLxdtnxhcVWRzpU1OscGKJJqBRgcMYrATCG8WGJuouDHDh
	 6G9IarnlKFhJFF1IGCQlNEhvT4lZP04hiJt+5gcGdE6mBoQxbEfiwPz9zF7OvdPj9YAxf
	 mXcggptVKud7J1oO+L88DG2mE6Ygl4KFqeuDrgfpnwZM03wpXC3qspH6VZUcodWolJQws
	 FPHSk8JcqxaVfFIIghFu+hoDdfh1vEdvoAxYmHXqY7Bl4RahwLznVt0NtRQw0gZ/8w0xT
	 bhsQVp7uCZjhpDQkQ2jX83h81CAIN2/NlJpm9Cggexo6QH1tgI+sA4BgWQXEK8LWJeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bFY1eYHOvnHXxBuvkhPTsTxSFt0ULPokCvDuynUW3BE=;
	b=JkgAR1dfJAJRhYhHOoOJ1BI1Os89UpD2ZrpVXra3gIbIgkLJN44tia0xNUps00Mrxsr3
	 hYAPSjTmjqHmtmA1enFG+pB6Enp8OYqGUXTgavfZq6tjokm+mNpgTe1yjmyIZ/JtJ0e0b
	 6yhgYuZ2ILRbf7ZGiq46LXaO+3k55vD2SR+Poxx/KZFSssHHO90Mv48gcS/CyJ6Ds/hEB
	 GpWYLbGuCu6qftsY7KIPiItFwDxHyEJTFlNtit/xD0K4KQmcWzppcbvzX1J5mNqbxhKUq
	 AdjnAX4zGP6w7/8dLIXExB0RT7W8xoZBXrliqMz0A8vS5ON35UDqkCidAts7O9kE0yA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p/WnHB2J";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA9A606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CA9A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/WnHB2J
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e07f81c279so2293048b3a.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 06:19:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797257971; cv=none;
        d=google.com; s=arc-20260327;
        b=VGEFxdIGalgFpuijpCeg3RErrCyU4WB4uKWftduwn7kOsFL1O4OXF0l2G4ASdEelTo
         +iukI9WXpJ2ZOL4wdMkx96SocP0EZcX0v7iRME2huIV12x3dklf3MM/uMJjygLH8AzzI
         y/2/jrrl4FxLqLApKyTc65QPaeKZEgIY3TNz7aiCJGgeC/DkypNsAMdTAV5QAeusaVOE
         54Iv3M+FdcLCcZwS0AdX1Wkl53+9d4dDt6qDdp7zPtNqGNe9E4z1ba7oEshq4kjKQppM
         Ujt2qTdN7W9SNzUVFYvJhCqs0A1m81AKFjfrefbGRZ6g/IFhJJQywc9dZMUhhdenFhLD
         9SdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bFY1eYHOvnHXxBuvkhPTsTxSFt0ULPokCvDuynUW3BE=;
        fh=jfhYfyJRXzAeiRC03lQvxEg1mJ4AlRA0T2bRtL3vD3w=;
        b=C0Fo7QLv+pWJ/GvVpofOLgTJTwPQRsttQcoUuG6Pox+y6Niwx86ZpykgW6YbM/QNI6
         iWAZbCclSAPUAvxj7lKiJknYw67mg7lATINGC3FJqPkjg0oBZAETVJ9MzHIPZdzI1Rvv
         l81hjMfNSLwyZe+G4EucuJkT90xuFtn7uH8fYq8DhvRTSDAfrSRIXKutQPjlaK5HC5GP
         tm2tgud9NPKsG/Kum2WTk57fU36j70nICfH8UJwW8+h1nJXbHMXV6723Id24j1heFX+O
         5u7szjowd1QrAWKAHLq7FUPkBvRrFbSS9suwpj+2sZA8eEirw7BtSFTkmI5OMUXiORFj
         I0mg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257971; x=1797862771; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bFY1eYHOvnHXxBuvkhPTsTxSFt0ULPokCvDuynUW3BE=;
        b=p/WnHB2JZNjo5Z4KTFtm+xB1QCGHpf9cON7J2tNmhbHOpS1+bDjYmVUVaYsmlZLMiI
         2/ZUgXy46jhmyy/hIFSz8zslG0PZ/b3f8TSW9fbtjt0ryMcmoTJLhkYR6VZYQOPP+wla
         BlNvtg++sVZ9fMKagvQHlyI5u9HOQRKHzr2SfCHGFw8/VCK/oUhAOsPRcxaTVJ3j8XVU
         4Gyxwmu0RhSZNBO5YaonvTc0AhywJbXHDnxo9+MmW6nXUIs0WFJ8xuV6dAEhRuiZ+Sw1
         MDbeM5BDrIAd1B5MbfKTi4S82Bpflmm0tQK/SEqm/d/F7xmtP//1BpmIT7w02CVNPUbh
         j8ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257971; x=1797862771;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bFY1eYHOvnHXxBuvkhPTsTxSFt0ULPokCvDuynUW3BE=;
        b=uyBIjgqbMVOqKBLGxMfTGkfBwOzthsLSBZ1JeI8zctX6aWXpNZdlKxPUw/fDvl1I2+
         terPdua2cjf/OM98/5JXQBbrejbJA8Y/GL9k0OJN4r27BrwdaawBpwiVyWRUzTG4rOwx
         mM8ZX3RQKQeJx+HOMJmNdKi+GD0mErjYLmpjuxcgtG2Rd8jIR0H0wMRg53YB+/K2bico
         dNOs7ypbPI24uk0zi6PuxzJwE7e0/wRNYZdojSYInSt359rti7UuW7xRbwgyaCBUWLFd
         nHAwBqg6uQBX/F4SLFHuTvYYbe3bpN2O3wiV10uo+0PMp9hKUglS9Obou51w6bUYfyFl
         kK1g==
X-Forwarded-Encrypted: i=1; AL+hErFR6obRI92IntWGm66+5/2M4+qPLWUTu53ttVVt7SDqkegnavv+iEmRAMPUjK6iQ1vyHkJrw0s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVbISjQ6+fXOv23ey+69g1up4D00m9GtyewegmfM+QRw/xhFv8
	nnTDxe53fGNCPXZnuAT59StS70xqGX0QAALgAEYPq9dBizBOXCOaMTez99dyanWPWq5tQ1CySqW
	hRNcoK/mqOPqFZvHa79aA+JhmbGUSQj4=
X-Gm-Gg: AZFdTZf6HmAL8TaEi4OIMjwsz/w9GE0Z6Xc45E4OQ5MCNOnih2nPjRvZa1LeJ3dMMDk
	NDKotPdf+pzgWfPwspbzWxEIhLiNnLb/hahcNY0Ec9R3lBM96xhGteS6W85uvmnHhYDuAq/LeH8
	3Td8fdmq58SH/vEXUg+Q80UJmNdlv0qELdXm4B9E5ISSv5Ktxz0ux+DlcNS1+8iqS8jv3/gyozQ
	iqetcLIsM4VBig2T2oXGdio+jCj+c1EnJs18B7damKJr+l2ig7VlCLjNb+GFuxo7fD1Q4xEWSvC
	gT0hJl+eXnNooGfMyCSQGIUyFbXhRljP2iudt10x7hnRqu14C0WB3G0bC/Fp59Y65v8fb7D7Vli
	0pPW3IrunPYdcKyX5YOrYvtxLpXnvGr2RlZe665Kixy39fXxtbWbqCFt0pJPpQA==
X-Received: by 2002:a05:6a00:1707:b0:8c9:1d91:9815 with SMTP id
 d2e1a72fcca58-8e9e6de62d0mr4637043b3a.8.1797257970644; Mon, 14 Dec 2026
 06:19:30 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209062415.1395606-1-bjorn@kernel.org>
In-Reply-To: <20261209062415.1395606-1-bjorn@kernel.org>
From: Magnus Karlsson <magnus.karlsson@gmail.com>
Date: Mon, 14 Dec 2026 15:19:18 +0100
X-Gm-Features: Aa3M54pvPQxawlIziYDG44NC94xB9mi6rdHe1lcOMOu6UD_-WDsXwjzT2I6dZ0I
Message-ID: <CAJ8uoz318Yc5RkTrzjpxHY=Vt9A=29p5v_gPdr2Oeabacir3bw@mail.gmail.com>
Subject: Re: [PATCH net v2] xsk: Annotate the lockless accesses of cached_need_wakeup
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: Magnus Karlsson <magnus.karlsson@intel.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, netdev@vger.kernel.org, bpf@vger.kernel.org, 
	Stanislav Fomichev <sdf@fomichev.me>, Simon Horman <horms@kernel.org>, 
	Jonathan Lemon <jonathan.lemon@gmail.com>, Jason Xing <kerneljasonxing@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 9 Dec 2026 at 07:24, Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org> wrote=
:
>
> Drivers set and clear the need_wakeup flags of a buffer pool from
> their NAPI, while sendmsg, recvmsg and poll read them without a lock.
> Currently, the RX and TX flags share one byte, and all accesses are
> plain. RX and TX may run in different NAPIs, as on igb with separate
> RX and TX vectors. Then the helpers of one direction read the byte
> while the other changes it, and two updates at once could lose one.
>
> KCSAN reports the race with igb in zero-copy mode:
>
>   BUG: KCSAN: data-race in xsk_clear_rx_need_wakeup / xsk_poll
>
>   read-write to 0xffff0000ca569ba5 of 1 bytes by interrupt on cpu 0:
>    xsk_clear_rx_need_wakeup+0x6c/0x90
>    igb_clean_rx_irq_zc+0xac0/0xb28
>    igb_poll+0x7ac/0x20c8
>    __napi_poll+0x64/0x218
>    net_rx_action+0x2c4/0x670
>
>   read to 0xffff0000ca569ba5 of 1 bytes by task 328 on cpu 2:
>    xsk_poll+0x14c/0x2e8
>    sock_poll+0x158/0x180
>    do_sys_poll+0x520/0x8a8
>
>   value changed: 0x03 -> 0x02
>
> Keep each direction in a field of its own, with a single writer, and
> access the fields with READ_ONCE() and WRITE_ONCE(). Poll reads each
> field once. The TX flag still starts set at bind, also in copy mode
> and for drivers that never clear it. The ring flags are still set
> before the cached flags, as before.
>
> Found with KCSAN on igb in QEMU, with a zero-copy socket whose FILL
> ring runs dry. Without this patch, a run gives 103 reports, or 257
> with RX and TX vectors on different CPUs. An AI review of v1 found the
> plain reads it left, which still give 3 reports there. With this patch
> there are none, and the AF_XDP selftests on igb and veth are
> unchanged. Not tested on hardware.

Thanks Bj=C3=B6rn!

Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>

> Fixes: 77cd0d7b3f25 ("xsk: add support for need_wakeup flag in AF_XDP rin=
gs")
> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> ---
> Changes in v2:
> - Keep RX and TX in separate fields, so that the helpers of one
>   direction do not read or write the other's, and no update can be
>   lost. Read them with READ_ONCE() in the helpers too (Sashiko).
> - Say how the race was found and how the patch was tested.
> - v1: https://lore.kernel.org/netdev/20261207160128.3797634-1-bjorn@kerne=
l.org/
>
>  include/net/xsk_buff_pool.h |  3 ++-
>  net/xdp/xsk.c               | 27 +++++++++++++++------------
>  net/xdp/xsk_buff_pool.c     |  2 +-
>  3 files changed, 18 insertions(+), 14 deletions(-)
>
> diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
> index 02e89350faf9..cc2bb8aaff45 100644
> --- a/include/net/xsk_buff_pool.h
> +++ b/include/net/xsk_buff_pool.h
> @@ -85,7 +85,8 @@ struct xsk_buff_pool {
>         u32 tx_zc_pending_descs;
>         u32 xdp_zc_max_segs;
>         u8 tx_metadata_len; /* inherited from umem */
> -       u8 cached_need_wakeup;
> +       u8 cached_rx_need_wakeup;
> +       u8 cached_tx_need_wakeup;
>         bool uses_need_wakeup;
>         bool unaligned;
>         bool tx_sw_csum;
> diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> index c01e7087020f..0318e02e8e0c 100644
> --- a/net/xdp/xsk.c
> +++ b/net/xdp/xsk.c
> @@ -56,11 +56,11 @@ static struct kmem_cache *xsk_tx_generic_cache;
>
>  void xsk_set_rx_need_wakeup(struct xsk_buff_pool *pool)
>  {
> -       if (pool->cached_need_wakeup & XDP_WAKEUP_RX)
> +       if (READ_ONCE(pool->cached_rx_need_wakeup))
>                 return;
>
>         pool->fq->ring->flags |=3D XDP_RING_NEED_WAKEUP;
> -       pool->cached_need_wakeup |=3D XDP_WAKEUP_RX;
> +       WRITE_ONCE(pool->cached_rx_need_wakeup, XDP_WAKEUP_RX);
>  }
>  EXPORT_SYMBOL(xsk_set_rx_need_wakeup);
>
> @@ -68,7 +68,7 @@ void xsk_set_tx_need_wakeup(struct xsk_buff_pool *pool)
>  {
>         struct xdp_sock *xs;
>
> -       if (pool->cached_need_wakeup & XDP_WAKEUP_TX)
> +       if (READ_ONCE(pool->cached_tx_need_wakeup))
>                 return;
>
>         rcu_read_lock();
> @@ -77,17 +77,17 @@ void xsk_set_tx_need_wakeup(struct xsk_buff_pool *poo=
l)
>         }
>         rcu_read_unlock();
>
> -       pool->cached_need_wakeup |=3D XDP_WAKEUP_TX;
> +       WRITE_ONCE(pool->cached_tx_need_wakeup, XDP_WAKEUP_TX);
>  }
>  EXPORT_SYMBOL(xsk_set_tx_need_wakeup);
>
>  void xsk_clear_rx_need_wakeup(struct xsk_buff_pool *pool)
>  {
> -       if (!(pool->cached_need_wakeup & XDP_WAKEUP_RX))
> +       if (!READ_ONCE(pool->cached_rx_need_wakeup))
>                 return;
>
>         pool->fq->ring->flags &=3D ~XDP_RING_NEED_WAKEUP;
> -       pool->cached_need_wakeup &=3D ~XDP_WAKEUP_RX;
> +       WRITE_ONCE(pool->cached_rx_need_wakeup, 0);
>  }
>  EXPORT_SYMBOL(xsk_clear_rx_need_wakeup);
>
> @@ -95,7 +95,7 @@ void xsk_clear_tx_need_wakeup(struct xsk_buff_pool *poo=
l)
>  {
>         struct xdp_sock *xs;
>
> -       if (!(pool->cached_need_wakeup & XDP_WAKEUP_TX))
> +       if (!READ_ONCE(pool->cached_tx_need_wakeup))
>                 return;
>
>         rcu_read_lock();
> @@ -104,7 +104,7 @@ void xsk_clear_tx_need_wakeup(struct xsk_buff_pool *p=
ool)
>         }
>         rcu_read_unlock();
>
> -       pool->cached_need_wakeup &=3D ~XDP_WAKEUP_TX;
> +       WRITE_ONCE(pool->cached_tx_need_wakeup, 0);
>  }
>  EXPORT_SYMBOL(xsk_clear_tx_need_wakeup);
>
> @@ -1449,7 +1449,7 @@ static int __xsk_sendmsg(struct socket *sock, struc=
t msghdr *m, size_t total_len
>                 return 0;
>
>         pool =3D xs->pool;
> -       if (pool->cached_need_wakeup & XDP_WAKEUP_TX) {
> +       if (READ_ONCE(pool->cached_tx_need_wakeup)) {
>                 if (xs->zc)
>                         return xsk_wakeup(xs, XDP_WAKEUP_TX);
>                 return xsk_generic_xmit(sk);
> @@ -1489,7 +1489,7 @@ static int __xsk_recvmsg(struct socket *sock, struc=
t msghdr *m, size_t len, int
>         if (xsk_no_wakeup(sk))
>                 return 0;
>
> -       if (xs->pool->cached_need_wakeup & XDP_WAKEUP_RX && xs->zc)
> +       if (READ_ONCE(xs->pool->cached_rx_need_wakeup) && xs->zc)
>                 return xsk_wakeup(xs, XDP_WAKEUP_RX);
>         return 0;
>  }
> @@ -1512,6 +1512,7 @@ static __poll_t xsk_poll(struct file *file, struct =
socket *sock,
>         struct sock *sk =3D sock->sk;
>         struct xdp_sock *xs =3D xdp_sk(sk);
>         struct xsk_buff_pool *pool;
> +       u8 need_wakeup;
>
>         sock_poll_wait(file, sock, wait);
>
> @@ -1520,10 +1521,12 @@ static __poll_t xsk_poll(struct file *file, struc=
t socket *sock,
>                 goto out;
>
>         pool =3D xs->pool;
> +       need_wakeup =3D READ_ONCE(pool->cached_rx_need_wakeup) |
> +                     READ_ONCE(pool->cached_tx_need_wakeup);
>
> -       if (pool->cached_need_wakeup) {
> +       if (need_wakeup) {
>                 if (xs->zc)
> -                       xsk_wakeup(xs, pool->cached_need_wakeup);
> +                       xsk_wakeup(xs, need_wakeup);
>                 else if (xs->tx)
>                         /* Poll needs to drive Tx also in copy mode */
>                         xsk_generic_xmit(sk);
> diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
> index 5ec092f7cb6f..2e8e8891b0f9 100644
> --- a/net/xdp/xsk_buff_pool.c
> +++ b/net/xdp/xsk_buff_pool.c
> @@ -202,7 +202,7 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
>          * for supporting drivers that do not implement this
>          * feature. They will always have to call sendto() or poll().
>          */
> -       pool->cached_need_wakeup =3D XDP_WAKEUP_TX;
> +       pool->cached_tx_need_wakeup =3D XDP_WAKEUP_TX;
>
>         dev_hold(netdev);
>         /*
>
> base-commit: 8a1263432522e04e3e56b2af6925cae8ab271566
> --
> 2.56.1
>
>
