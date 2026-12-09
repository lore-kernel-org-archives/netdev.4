Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796809377;
	b=Hvkzr7FgExsrxN0O+4b1qrtor1qcjrZTZSaat38VWbGJBHwwA/VRa5JzzDM0cAi9ezZq
	 AkcflYbjxuj7nJYTxrQxWCfvs5NMTHL3I0Gq9muVWMKUmyEVt20fUH6V+xRdlNeEyP3kk
	 hVk1n+rImpOSymuvXcKFJCvPmjmgcESIQknIQIjAUDvbc7eC2Fu5VJ7TcQ8krF1C18USr
	 Y6pislIpWxrKmEG760w5tlz/tTVzta5IEF+n6DypImn0DQjB6KzLSIdvHSojirJwisEsy
	 iLzS7+/QWMJ+Y+zHtSrhfLpbAmDxmDx4QkT/W+E3V/EFfZOzs76vfPXmCT4XXAGqhRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3R09hEwS9QoXwN3WOah2qKqoJF1MTxT0Mb8OXp8ZJqw=;
	b=wDVAuG9/VmeHlQzDc1MOWToHIiccVWTYYsDLSe0x0h8ZhgTdCBGR6C2PwJj545kb/K1i
	 hB0HMU1Y0o8IC4UeRM5tALJ1bT5ynghS7u6kYVB9gn1lcgCy2raSQHvy4XABcZMbvIEXl
	 mAey+mRcHTfzYZLd3inrqpuPrPye/ZPIPNf6xY//z0XHZj2OjKinxUxq5IqA+LCWveM4J
	 FUKC2h4lRJtAf/j16o9G1c6CIHKRu3H4RmWF1Axe0Zvgs09YIWtI52HtSIm6y5gLJlGYC
	 vNq/Sa/QsYDZ38/QZ/P9zrvvXI4DiPgv1WWgl7h52Cj8PvcJUXMxNl0BVVtSdr48zBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYTe529z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8673E606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 09:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8673E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYTe529z
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0458cc9easo8265335ad.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 01:42:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796809377; cv=none;
        d=google.com; s=arc-20260327;
        b=WixyQYDnwTl+SRBf3wDoDh+XnRMfyJtwLfQ41DktMSAo3uawnXdwiQxUt4QfKjW6IA
         /sUgm2rmCTCbzcJVksf0C0yPwmdcBzpVoqWWswJXYYSc4kNZnLyGIq9QSwurRx9vzScK
         uJB9LQGVAK244ZbjqYzuoyREtGLkr/n/1XPRs7DHz3HXkN323l+fDdbjHmt7B4Y1sRP3
         HJhowTezCbYf0AWYoxdhoHDpbkjxdENFVAeqjEc3YCEueCVukJy29rvVICRzrYy0XwOI
         IstN0tRAO3ky97rNo6HJrdzzKm/QYzIbq782pbhWBGqxPeOxT7/To/INzdrYORSsHe2D
         BuwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3R09hEwS9QoXwN3WOah2qKqoJF1MTxT0Mb8OXp8ZJqw=;
        fh=jYSfmXHmr+ZWMK4ohdaP0jWAz+uCd9lkMCDpF04J0k4=;
        b=K1wxlrWCn1GqcNPiewhTGpDik+q8fz08Bsk8IGMDpAeloE+n+LwG92CkI4Uy1MGZ6R
         igS1687byBaGZVAKpYs4af8SEXa9cOgE2RABnUWr2dAFoc4I6yQA3INJiFecDjel7eu7
         IgIhbSC5aflGV2J7WkMHD59vhSfH5J+B74//y+iaFFg9o3i/hk++66TDUMTR9V73Et9r
         l3HOflMWJhM5siEJkW52D8ZCLowo3VV2G4Q3RWZHzD9z2TIawLzHc8hdva7qeaodD7w6
         0H+IFHihuMJoJvLQMysH3lNpcCeVoG0PQ7/AWXojDtFblC/wL3KBQW6zcgC8bZfwYVpT
         ZLrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796809377; x=1797414177; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3R09hEwS9QoXwN3WOah2qKqoJF1MTxT0Mb8OXp8ZJqw=;
        b=HYTe529zViAcKfhFdFGNVXrAFYmScJAKgv5mhZkwk8VGnPxEG2ON223AuG2O39HWTC
         oJ3SJIwcK5RhSFBUKB0AZuInTOgxX1Ynosn7qiZFdXaD+Q22JC+6bUru0RC2DvuiXZV+
         Vk0WuEriUUwksNeMn7xoohn/P+NMLxQukCq2lNBumh2oA+pINzMH6yK+RSisCBh51RFy
         Z9uvr+ApsdFSzrcfKrsp3ips/sjt9GCvJ2sakgCdF+6rHZt6rN4Q7P5DGUjVjKdOPI/l
         8FrqU6l14hucApGU03MRf3kd4y0t6JmUsjwwbVT6ND95MBT7G7rVooWmUzPdyUbWq8/G
         GUhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809377; x=1797414177;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3R09hEwS9QoXwN3WOah2qKqoJF1MTxT0Mb8OXp8ZJqw=;
        b=IMwIciVQ523RH+gsrPomo35Y9iYDYFCmT33/xo/znIaNPdTLxiOvbYgPP1GnIEolAj
         RuW2oIxheovc+4SueKdgU0KZu9gU4r8YKSRSKpnAP+fGoxpkLOH6l2YiKMRSIoyIhxVm
         sbVOGB9B3BzXSQHh+u+hSWlkWNF5tEWeBOt6nhJu+j+R+RBXHDeuRtvFefUa8GicOeyY
         PxMHPJfgfmMZNvwcUJek3aZSMsaT+orNmlgoeNTPRvQypVHM4UwdDV5+rcHnEsAGi5LZ
         lKIWvzts2U2bOC7qu5neQYIrxfnwihhPcklm07qTcX8WoCWdpeW8yr7TLtwwsQkRkx1C
         rIng==
X-Forwarded-Encrypted: i=1; AL+hErEUO8QKHyVV+20bTSXGVSbUBLeSs6Gzyz4HXp07ZSoxg1EPovtkxBh8i05Ru1bjxQP7oJOkAuA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRgkvsxd0f+CQxNgKAJxS3VJiy09Xmppbtn7R0jhCN7dFtqmHv
	krvG65I7Xflt8u8Bu22bza7to5cYDeKYQ72Y/rpUMq0llFa3Epd/puMxV/emz0gb3IE0XVNUmi/
	kPR7un0g2m6tttuEGG4ZE2TKWIBbf+eA=
X-Gm-Gg: AZFdTZeDsSW/PIRcONSr159W85MeT3wNfhW/uTBY1ZMtCUUathEDszdPvT8bjNSv+tJ
	W7Dn+jTbjaT758MlkZiiFMPypaO56kQH44JjdiR0QoGovF0dJJkBxv44NLQ05YTWMn67QJ2/pBJ
	fZqPkQSIK2QXYjoO+pad5mHDMk0SzrpXCFjO8eM2FIM3QWm4mWOG3lqdIcni7MzyrWRXGIYppPv
	e9Ge2pS6lLfxhBMOaGIAif6Ar++2ETB9jizXyUf/Y+mmf7LX6jrzW6G4vy1TpkuVr9kGvL2lltH
	o8e6wtIydXzrZhK+4friEFFdP14ZMT/rfkz3msTU5t3v5TKPw81Rbkw88aZIjRJV+DTD52bBzh/
	80VnO3Aa67CJ4TKIzLR5Nw6BtNet4kSSqTa2/DZ0=
X-Received: by 2002:a17:903:4410:b0:2e9:5714:6079 with SMTP id
 d9443c01a7336-2f42c43a86bmr23942115ad.31.1796809376733; Wed, 09 Dec 2026
 01:42:56 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209090933.58563-1-kerneljasonxing@gmail.com>
In-Reply-To: <20261209090933.58563-1-kerneljasonxing@gmail.com>
From: Magnus Karlsson <magnus.karlsson@gmail.com>
Date: Wed, 9 Dec 2026 10:42:43 +0100
X-Gm-Features: Aa3M54oJeIiH73zQwb_NoyyitDFY-uNjN-o1hwN1VrtLaBpObS1eukxMZpLhhLY
Message-ID: <CAJ8uoz1iSK5EWRr5+0d-bm2nB+ZwLz2yJmw8eiiq92ryw-ts8Q@mail.gmail.com>
Subject: Re: [PATCH net-next 0/8] xsk: reorganize struct xsk_buff_pool
To: Jason Xing <kerneljasonxing@gmail.com>
Cc: willemb@google.com, magnus.karlsson@intel.com, 
	maciej.fijalkowski@intel.com, sdf@fomichev.me, bjorn@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, netdev@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 at 10:09, Jason Xing <kerneljasonxing@gmail.com> wrote:
>
> struct xsk_buff_pool is shared by the application thread calling
> sendmsg()/recvmsg() and the NAPI thread doing the Tx completion and Rx
> processing, but its members are laid out in the order they were added.
> As a result, read-mostly geometry fields that every packet needs sit
> on the same cache line as fields that the other CPU writes.
>
> The worst case is cq_prod_lock. In copy mode the skb destructor on the
> NAPI CPU takes it for every completed packet, while the sending CPU
> reads unaligned, tx_sw_csum, tx_metadata_len and addrs from the same
> 64 bytes in xp_raw_get_data() and __xsk_generic_xmit().
>
> perf c2c on net-next shows this line as the hottest shared line of
> the whole xdpsock txonly -S run:
>
>   cache line            : xsk_buff_pool bytes 256-319
>   local HITM            : 2476 (15.9% of all local HITM)
>   loads (sending CPU)   : +0x27 unaligned     69.2%
>                           +0x28 tx_sw_csum    28.0%
>                           +0x24 tx_metadata_len, +0x25 cached_need_wakeup,
>                           +0x30 addrs, +0x08 chunk_size   <3%
>   stores (NAPI CPU)     : +0x38 cq_prod_lock, _raw_spin_lock_irqsave 99.99%
>
> With the application thread on the other NUMA node the same line shows
> 1394 remote HITM at roughly 380 cycles each.
>
> After the series the pool no longer appears in the perf c2c HITM table
> in either mode: the cq_prod_lock line is only touched by the NAPI CPU
> and the read-mostly lines are only read.
>
> This series is derived from the previous work[1] that was discovered
> when implementing batch xmit. The whole idea was originally from tcp[2]
> which is beneficial for different workloads.
>
> [1]: https://lore.kernel.org/all/20260415082654.21026-13-kerneljasonxing@gmail.com/
> [2]: commit d5fed5addb2b ("tcp: reorganize tcp_sock fast path variables")
>
> Benchmark
> ---------
>
>   Host      : 2 x Xeon Gold 6330 (Ice Lake), 2 NUMA nodes
>   NIC       : ConnectX-6 (mlx5), 100G, rx/tx ring 4096, queue 0
>   Workload  : xdpsock -i $IF -t {-S|-z} -s 64 -q 0, 5 s per round,
>               10 rounds, mean pps over the 10 rounds
>
>   copy mode (-S), application on cpu2 (remote NUMA node 0)
>     before : 1189320 pps
>     after  : 1265621 pps
>     delta  : +6.4%
>
>   copy mode (-S), application on cpu30 (same NUMA node as NAPI)
>     before : 2263538 pps
>     after  : 2289144 pps
>     delta  : +1.1%
>
>   zero-copy (-z), application on cpu2 (remote NUMA node 0)
>     before : 16.82 M pps
>     after  : 17.50 M pps
>     delta  : +4.0%
>
>   zero-copy (-z), application on cpu30 (same NUMA node as NAPI)
>     before : 19.99 M pps
>     after  : 20.38 M pps
>     delta  : +2.0%

Thanks for working on this Jason. Yes, this separation might have been
correct at some point, but it sure is not today. So good that you
clean it up.

One question though: what would the performance be if you used
__cacheline_group_begin_aligned() everywhere? If it does not matter,
then it is better to keep it like you suggested and save some memory.

For the series:

Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>

> Jason Xing (8):
>   xsk: drop unused control buffer fill helpers
>   xsk: group control path only members of xsk_buff_pool together
>   xsk: group the read-mostly members shared by Tx and Rx in
>     xsk_buff_pool
>   xsk: group the Tx read-mostly members of xsk_buff_pool
>   xsk: group the Rx read-mostly members of xsk_buff_pool
>   xsk: group the members of xsk_buff_pool written by the zero-copy NAPI
>     threads
>   xsk: put cq_prod_lock of xsk_buff_pool on its own cacheline
>   xsk: group the Rx read-write members of xsk_buff_pool
>
>  include/net/xdp_sock_drv.h  | 17 ---------
>  include/net/xsk_buff_pool.h | 70 +++++++++++++++++++++++--------------
>  net/xdp/xsk.c               | 50 ++++++++++++++++++++++++++
>  net/xdp/xsk_buff_pool.c     | 12 -------
>  4 files changed, 94 insertions(+), 55 deletions(-)
>
> --
> 2.43.7
>
>
