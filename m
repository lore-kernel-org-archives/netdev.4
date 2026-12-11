Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796964125;
	b=mWbi7RWlFbvJHzbhu+MKO1FCxCRal18g//yPpP3IByHmbpe/0w6dJk+CpOq2wQh2etDQ
	 2qS1FyzKLLrFasZg1MJsYPbUkErwsqPf8pafyWKvJmVk42NVNzKHckfn8Fnpubcihr3ZX
	 QeXYT5UqLm+9WY2N5jaILbkMG1WYee3TFZbskoN8Txv4wKsJYMeKgfvZMDeayvVN5gHmZ
	 mKTDWLTGQPjf+emCc7qTXXzthzKWQQRuSpK/zyrB8AKgP9iz49YZK4cekSZR9j+JAlmqq
	 Se2aVjTe9PIKzbNz8VRUUfUXVQOYYBCvebs4+937MHQ404iLIyXZvFsuHt0dgvDKEbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=iZ4m72XOi69yZFq7BO0lA5BhHAuE1IHpe3+ekJJfv10=;
	b=vG7Mnx7jrcOq6PKImBmGJXHSnhWL2O+P63DyElq+5nvXG5TVYvOO07/50ppV7Zf61b12
	 Ym+B+5xTr+AY7+Mm4Pu5wdWCdQgfr7ouhBDg6oCMTiQeAC549VUV/zAp8lSfhmiJAdZm9
	 M0bKIHGcVezg4y1F3LG+hUfH8O4wK0rbdUWwvj2dimWEV4qoyOzozcru0hQ/jHxZy/pcm
	 i/y+NOSFnM2KRcVuHlZgfg+bsU7wSihjrWq1LnJGEW52rjp2vvlG/MUGzct9dyKEee41x
	 L2pcHIqg1/Jg8W2U6pHDsOF49RlSdOgW6Hl7MitsGB1wxdAzVr0CF0InG0WgZUe3kgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qNJI1tga;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E663A606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E663A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qNJI1tga
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so7099a12.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:42:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796964123; cv=none;
        d=google.com; s=arc-20260327;
        b=Q+bXPdUnQCUpOTTNoDd801OyNjtOitDqzX/nDha99jaRSPKpxqD5hzY9HzQveU3INs
         oXrp/zvvmMNBQPpTV9aD4xyH37zZbciSxqT/eoI4LZla8GmxqPSSFjdvnAoGyeSEM3eS
         1RZ3LD0XqMqIohOKUkmj+/Lt5ACmCO5FOZfJpeNxdY9dp5tiiaFW0Hg4tN25QGsSPoum
         N3qHW4yrAjzQUmLdoEh4waxx5Ezonr3HUlBxrHoT4XVQzo00UhIdslsPqfAjWykvRLAm
         E7Itv0gvT/IXyJnkMM5SRZ97A2UxITrNTwGSL5rsIav8MN/6wPxe17JX91Fa+cK7XDSn
         snWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=iZ4m72XOi69yZFq7BO0lA5BhHAuE1IHpe3+ekJJfv10=;
        fh=CqiGJN84/QEBveFE3/zouDJDf9L9T0IRcAwsdE4L/xQ=;
        b=hAQHaA1xxhGSaxU0cg+DBN23RhEhhIw1P768orRcYnN5IkZtxaJVl0+zRzGL1ABd5O
         1coYaSUfsg/fqsWn1p2bdyzdVjc12a9e+8Mv5lQGNIQhcAyIsSjcTf0UhX/GPqhX3PXK
         cd9J0CrXSUNFyMcB0Shs5/0BxXUfhkw+fLp9wVFJW4J3mny3mHjA+Efh9SoCxOOb1Nj+
         7RY1hHfba1ubI/j7OcNxR8YEhQJlpLSCJpffk+BRjq8wNJLoqQxL9eQoGhw25HxIPGzZ
         T1alnO+jCCED7tLCJe7m9I3SluJkcLeq8xGCv/hNl6CfNcBiPPnf+5x9xXLRyjQWTcOt
         60QA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796964123; x=1797568923; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iZ4m72XOi69yZFq7BO0lA5BhHAuE1IHpe3+ekJJfv10=;
        b=qNJI1tgaQ7FDutgmUcbzMH8VJlC11I8yM6/n8MBcBwXsIJVlTabnE7qTpXcqc8uj81
         bQtGwWCcpn2+wSSlj8AaG3xG9zVpC+DtpGtAY3PhnPXHIegemVkOgl0d5zunPzdkVrZE
         CjEp5TrdAdtkwlMalN3yhMvdZ2cUh5qLq0/dVUpYgK1ME2Y8NxVo+b5tRpoUcyNOmKBG
         gKHesJS3gR2iDPl8A1v9CwMyQy8vCVkDec2TdY/r13aWyNmAUXwbAR+D56gGjb34Vz6O
         ZRUhMxE1tSWdB3Py7bT8GVkGP4H2VWd+uhTjcS6f3JP4eGAYrTcrN1ocwxSFlTKQWlio
         vihA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964123; x=1797568923;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iZ4m72XOi69yZFq7BO0lA5BhHAuE1IHpe3+ekJJfv10=;
        b=BM0EDFBdXkQFawxCjcZDBR/daZ9wWm5Tq7s9JLDdnLeFFWGhbfS/uJ6lzOLBn6S/my
         Q9Y4dC/Rfn2H3W9SRMj0ZMScZeiOUSq6xDcImbavDhSlCGpKqMAtFd0Ur35oSsDPGv55
         BghSr/rRWG6//ZyxBFtVD3F8EX3UXKE6SZUuP1fF2mDByulQYuiFZWiXhYjguNi0pWqy
         Fe14bn4agmDIlqjp3absBAi6pZM1A05TmLkgXyKpfBnJQ0/32eIOCPRuMU5s4FoWJEJr
         /FsPAV3+SSbeVUamTZWtjcZsweVUX/ZzTk/6/5LjUkZtlnJfOix4textH58tVsAV34oq
         +ogA==
X-Gm-Message-State: AB4q+uHDW2iaUdUl5lTb3VSip7f78sl6+ldV/VoinfaJBh9BgsR0L6fe
	9iyZtyEZFfploBT3aEbhOW4T/G+TD+DMu2ZIc+fhQJsu7EJVHmXWvNSekGE2Oogqsx9DGI5V43b
	U5NY2AQvBXjLTwH7s7KZuMr7cPgSPOff/KJZ1/OB+
X-Gm-Gg: AZFdTZfK4ucjJBzdJuwYXHUHKXgDMohBk6zCXrXc7zG0mUlLHo15leayvZjLNcAbaNw
	S1RB42l7FTt1sixqpg0W7CuKVjjetOhrI2ssTLPAmd9zxM06aXeBl22WpCUG2iGPWqpOehROS1s
	dij8ixn4/9+3kafSg9QE163kuQhlefIhoIYzpbiNgWHHI+Olj1e0Wp/9PlMrCvkb+hkgmMW3K81
	s6sO0bny2M/ycMlNbwx4xhLncpb4zlomp54w4c/Bpi2xZlonoi8QYKMt6sG7xs4OhhifNinQhr0
	7o+mpiRi6EXPY3Rj/K8/qEnPp65flCPTNquu8Z02Gf9QaD3svSWcT1MmMSFwol+VuGsTb4MLIA0
	LDkVVN+hfvVvIJQA30vMJQxpHCDJCbmkoSATV+uxVZzs8MOtU52CcipPuvtJUH7xPy9Oc0oe6S5
	bEH1hKjd2ZajJBULtWME5ry4djYwIUfKr0Vp6IVA==
X-Received: by 2002:a05:6402:4c:b0:6bc:c22b:33b with SMTP id
 4fb4d7f45d1cf-6c22fdf2ffamr105a12.20.1796964122985; Thu, 10 Dec 2026 20:42:02
 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796769075.git.tavip@google.com> <ee3dde496ad3c06ff12c36d822a7f04dc3ee4c71.1796769075.git.tavip@google.com>
 <CAHS8izM_2_0gLsy4k8p_7mKjzi3OGsteafL6TDr8a4k8mOa8cQ@mail.gmail.com>
In-Reply-To: <CAHS8izM_2_0gLsy4k8p_7mKjzi3OGsteafL6TDr8a4k8mOa8cQ@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Thu, 10 Dec 2026 20:41:50 -0800
X-Gm-Features: Aa3M54rJNYr7LfKt8FWgLM52tTVgJ2VNXFRXtmAqjEQHx8vlpvfZbJIZGyRb1iw
Message-ID: <CAGWr4cTrN5gXxT5rtq0TdtcxsYD5Ug1ucGFab_zxDMV=F9uMXA@mail.gmail.com>
Subject: Re: [PATCH net v3 4/8] inet: frag: propagate unreadable flag during
 fragment reassembly
To: Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Narcisa Vasile <narcisav.kernel@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Sabrina Dubroca <sd@queasysnail.net>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 10, 2026 at 12:32 PM Mina Almasry <almasrymina@google.com> wrote:
>
> First, I think you're combining 2 unrelated fixes in 1 patch.
> skb_recompute_unreadable and its fixes (for skb->unreadable
> inconsistency) and the other for dev-xmit ok. Break them please.

Agreed, I'll split it into its own patch.

> So everytime we do any of these skb modifying funcitons, we do a full
> skb list walk? Wow.

I think that in practice frag_list walks are edge cases or cold paths
(here and in 5/8). But I agree with you that a single skb->unreadable
across the full frag_list is a cleaner design and invariant.

For v4, I'll adopt your suggestion from 5/8 and reject mixed-readability
fragments in inet_frag_queue_insert() right next to the existing
IPFRAG_MIXED_SECPATH check:

    if (last && skb_frags_readable(last) != skb_frags_readable(skb))
        return IPFRAG_MIXED_READABILITY;

> Also, what if the skb is on the skb->frag_list of a 'parent' skb.
> Don't we need to go to the parent - and all the siblings - and make
> them unreadable too?
>
> I think we need something more efficient here. And before any of that
> is done. I'm not completely sure this is not a hallunication. Is this
> actually triggable with a real world scenario? The AI says it
> reproduced it via kunit tests, but that doesn't necesarrily mean a
> real world scenario is possible or likely, no?

I reproduced it end-to-end on unmodified net using fbnic_qemu +
fbnic-mock-fw + the upstream fbnic driver + ncdevmem (/dev/udmabuf):

- Single fbnic NIC with 2 combined queues: queue 0 readable, queue 1
  bound to devmem (`ethtool -G eth1 tcp-data-split on hds-thresh 0`,
  `ncdevmem -l -f eth1 -s 10.99.0.2 -p 5201 -t 1 -q 1 -n`).
- Remote sender transmits a 2-fragment IPv4/TCP packet splitting a
  32-byte TCP header (doff=8):
  - Frag 0 (58 B: Eth + 20 B IPv4 + first 24 B of TCP header, MF=1)
    lands on readable queue 0 -> frag0->unreadable == 0.
  - RSS is updated (`ethtool -X`) as happens when devmem queues are
    configured/reconfigured.
  - Frag 1 (1442 B: Eth + 20 B IPv4 + remaining 8 B TCP options +
    1400 B payload, off=3, MF=0) lands on devmem queue 1 ->
    frag1->unreadable == 1.

On unpatched net, the first fragment pair immediately panics in
softirq:

  [   12.126802] kernel BUG at net/core/skbuff.c:2918!
  [   12.126961] Oops: invalid opcode: 0000 [#1] SMP NOPTI
  [   12.141607] RIP: 0010:__pskb_pull_tail+0x414/0x4f0
  [   12.151478] RAX: 00000000fffffff2
  [   12.170863] Call Trace:
  [   12.171755]  <IRQ>
  [   12.175390]  tcp_v4_rcv+0xb17/0x1720
  [   12.178216]  ip_protocol_deliver_rcu+0x45/0x1e0
  [   12.179810]  ip_local_deliver_finish+0xd5/0x220
  [   12.181404]  ip_sublist_rcv+0x327/0x530
  [   12.184150]  ip_list_rcv+0x14d/0x180
  [   12.185430]  __netif_receive_skb_list_core+0x2a3/0x2d0
  [   12.187210]  netif_receive_skb_list_internal+0x1ed/0x3f0
  [   12.189029]  napi_complete_done+0x7f/0x1c0
  [   12.190436]  fbnic_poll+0x118a/0x1230
  ...
  [   12.251564] Kernel panic - not syncing: Fatal exception in interrupt

(RAX = -14 = -EFAULT from skb_copy_bits() hitting frag1 on frag_list.)

I haven't tested this, but on bnxt, looks like this can also happen
statically on a single devmem queue: bnxt enables JUMBO_PLACEMENT with
jumbo_thresh >= BNXT_MIN_RX_HDR_BUF (256 B) even when hds_thresh == 0,
so a small unsplit frag 0 fits entirely in the readable rx_buf_ring
(agg_bufs == 0, unreadable == 0) while a larger frag 1 spills into the
unreadable rx_agg_ring (unreadable == 1).
