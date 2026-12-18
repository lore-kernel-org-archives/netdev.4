Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600035;
	b=uNvDOiCCu52c/t2KjsNQuw1GV7XkwGYq/xHU4QtHFD9qkoM9yIH6n60ecQqW2QQgruTL
	 BeFi27L4Hw9kT87Wv1GNrdkBvugRHNHgsqJZzHfX3LNP4Zfc7LGRcHmzlgbeARfnDEMSz
	 kUoY8c2ZhYjZGe3rS/m69YlyGrzmBUiuFL/KK1wTBqZ/X9CDS1aO5+VdEqd25yhbxv9Ns
	 rcvQEV5fs7QfBsJzAOkD4ToJ4HAjWUhE5V0Kr+Ofc5HfnPHaWqdr3QKF4X5u8R41i1yRN
	 utEQ6VRcupeZ+drgTH9doaUIc/ND5gFYN2vod3jjNaxtxKNynk0hggjvwz9s2XznpYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=3mNZr1R35VWmcQe8ZpvQtfFfndb1DQlIGkD9+HnMY+I=;
	b=z59J5ByCOF9UCSbaLrV7F6JLK//1GeYYMJ9JbJ9IeTGcFLg2VqUi+mIvNztOzs+cy9iw
	 8zEvdvCnCH9krbgVxpxku2d1h9C8SNKy/jBG50WVhiuQa7CfpvSS8e2Rq4YqpV0wFKJfD
	 nbSSWhXh9ltAYr9bDNejIzuNxwO8nEo+TGr2AoslGh8/P4ctwnI3H8tNCOuZsWYF5Vxxp
	 l4LFdIw1KkzeoackoZxwUCKCl5oSVccKlnml1xmf1UN0l0GG3rV51sMhLQ862lzm5zp7X
	 9FUvnxfh6lL3PM6+Mo7YmmGEVgN0vb/+GBajM3wdpNfNBM21vuLDfGVGWqq4y+bx+pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SYD2go36;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C9C606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 13:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C9C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SYD2go36
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1abe80f8bso1837312a12.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 05:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797600034; x=1798204834; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3mNZr1R35VWmcQe8ZpvQtfFfndb1DQlIGkD9+HnMY+I=;
        b=SYD2go36lKTj7if2l76oansr4uAl+c34kSh80Jq/QUIJy5Dxm6LCK8WPcEerZ+vfiM
         E3ZcsU1dLqJIIic2JCI8sh8YS7BkOeB/WnX9ldLVfJk7yWbTdIuKliwd/DEyPm6ijdMm
         bKS1LTcC4iSEWuTvegUe8keOjx/BJMXB3MlzN4swkXZ1a/nJv5+PmCYljTZmn5IhBxGZ
         nWKJ8YzHeQTdeaKDVH91dyddED+hEEi1B/2pHf9405jzmy/czH3nqq+chR4VZ9Xg4JoC
         m2JXljPbpKl/pOU6a+X8FfKuhrRfuDia6MnAE3efJ/CBra1e8OYunULrLtbtqFkQPkD6
         CsQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600034; x=1798204834;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3mNZr1R35VWmcQe8ZpvQtfFfndb1DQlIGkD9+HnMY+I=;
        b=oGeBS4tdA/5phQ7bhyZH2v4rWEEdn8rHLf2D1ZpJw3D7/zgqFi+Y+ZlMhviC5Xh66s
         TbjmJjdoLRWw9ChRNFUJd5kHmbuwemWKtBSQ+NEsEIkb809qtRaPwXseg1Mm3p5ZugeX
         n4CsHdLvjrIZL0IKBu+DswFIP6VWbPUYnKFDEN1b4U9duSfh4A2qKaHZZlPRPSpvTsOA
         IqJhEH8eBjXVzgV1KPMTVDUcsnDVG4uwNecJyvMhEE5jF3AaScwIieG1Vnu78MTbojej
         2e6YqnFj3GpcA/aqEmGB+Q8iEPejYO2nE+hYhei+AEIeiATEP2bnzEbzjXfL2N0CKPyM
         bCJA==
X-Forwarded-Encrypted: i=1; AL+hErGnSuvP/g1j5x7d2ovYVvYkyTlHAJv95ZnYzVJR3X8y3fy663CHj+TPW0JyFh1kgoCC4ONGaXI=@vger.kernel.org
X-Gm-Message-State: AB4q+uExfZPMCk03sL1Cj63b6kCGl9fk5idJi8SPTCy1q2Lo6QeUedrH
	HHoIP9gIkxzzshqBxFMft+SvzUcxscuBd+ZblRO6mrcf0nrhL8sig6zVC8r8wl4cokb+SNR6+4G
	IT9p0JQ==
X-Received: from pgcle5-n1.prod.google.com ([2002:a05:6a02:8b85:10b0:ce1:56db:246c])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:e291:b0:3fc:5183:300c
 with SMTP id adf61e73a8af0-42b422099e6mr2407569637.2.1797600033871; Fri, 18
 Dec 2026 05:20:33 -0800 (PST)
Date: Fri, 18 Dec 2026 22:20:33 +0900
In-Reply-To: <20261216200128.604488-1-edumazet@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216200128.604488-1-edumazet@kernel.org>
Message-ID: <ayUzEhrbTLfB36Ws@google.com>
Subject: Re: [PATCH v2 net] tcp: make tcp_tso_segs() honor sk_gso_max_size
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>
Cc: "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	Neal Cardwell <ncardwell@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	Manas <manas@hacktron.ai>
Content-Type: text/plain; charset="us-ascii"

On Wed, 16 Dec 2026 21:01:28 +0100, Eric Dumazet wrote:
> TCP_SKB_CB(skb)->tcp_gso_segs is a 16bit field. This is fine as long
> as skbs in the write queue are not bigger than GSO_MAX_SIZE, which is
> 65535 * TCP_MIN_GSO_SIZE: Even if MSS shrinks to its minimal value
> after the skb was built, tcp_set_skb_tso_segs() can not compute
> more than 65535 segments.
> 
> tcp_sendmsg() honors this through tcp_xmit_size_goal(), and
> tcp_skb_shift() has an explicit check.
> 
> However, tcp_write_xmit() can call tcp_grow_skb() to grow the skb
> at the head of the write queue up to cwnd_quota * mss_now bytes,
> where cwnd_quota is capped by tcp_tso_segs(). The later is only
> bounded by sk_gso_max_segs: tcp_tso_autosize() returns at least
> sysctl_tcp_min_tso_segs segments, and ca_ops->tso_segs() can return
> anything, regardless of sk_gso_max_size.
> 
> With a big MSS (loopback) and tcp_min_tso_segs set to 10, the head skb
> can thus grow to 524288 bytes. If MSS is then lowered to 8 bytes
> (TCP_REPAIR_OPTIONS setting mss_clamp to 48, timestamps and three
> SACK blocks), tcp_set_skb_tso_segs() computes 65536 segments and
> stores zero in tcp_gso_segs. The next tcp_write_xmit() then hits
> BUG_ON(tcp_skb_pcount(skb) <= 1) in tcp_tso_should_defer(). [1]
> 
> All of this can be done from an unprivileged user namespace,
> tcp_min_tso_segs being a per netns sysctl.
> 
> Even without the overflow, such skbs exceed the device gso_max_size
> (or gso_ipv4_max_size) and have to be segmented in software.
> 
> Fix this in tcp_tso_segs(): lower its result so that
> tso_segs * mss_now does not exceed sk_gso_max_size, with a floor
> of one segment. All users of tcp_tso_segs() get the same limit
> (tcp_grow_skb(), tcp_mss_split_point(), tcp_tso_should_defer(),
> tcp_xmit_retransmit_queue()), and skbs stay MSS aligned.
> 
> No divide is added in the fast path: when tcp_tso_autosize() returns
> bytes / mss_now, bytes was already capped by sk_gso_max_size.
> 
> Note that sk_gso_max_size is smaller than MSS on loopback with default
> settings (65536 - MAX_TCP_HEADER - 1, for a 64KB MTU). tcp_tso_segs()
> now returns 1 there, instead of tcp_min_tso_segs (2): We no longer
> build two-MSS skbs exceeding gso_ipv4_max_size.
> 
> Also add a DEBUG_NET_WARN_ON_ONCE() in tcp_set_skb_tso_segs()
> to catch other offenders.
> 
> The report came with a reproducer, but does not state how the issue
> was discovered. I ran the reproducer in a VM (virtme-ng, unmodified
> kernel, no error injection): without the tcp_tso_segs() change, it
> triggers the new DEBUG_NET_WARN_ON_ONCE() then the BUG below. With
> the full patch, the reproducer completes without any splat.
> 
> [1]
> kernel BUG at net/ipv4/tcp_output.c:2545!
> Oops: invalid opcode: 0000 [#1] SMP NOPTI
> CPU: 5 UID: 1000 PID: 880 Comm: poc Tainted: G        W           7.4.0-rc6+ #4797 PREEMPTLAZY
> RIP: 0010:tcp_write_xmit+0xee2/0x19c0
> Call Trace:
>  <TASK>
>  __tcp_push_pending_frames+0x37/0xd0
>  do_tcp_setsockopt+0xd8f/0xee0
>  do_sock_setsockopt+0xc2/0x1c0
>  __sys_setsockopt+0x8f/0x100
>  __x64_sys_setsockopt+0x1f/0x30
>  do_syscall_64+0x91/0x550
>  entry_SYSCALL_64_after_hwframe+0x76/0x7e
>  </TASK>
> 
> Fixes: 8ee602c63520 ("tcp: try to send bigger TSO packets")
> Reported-by: Manas <manas@hacktron.ai>
> Signed-off-by: Eric Dumazet <edumazet@kernel.org>

Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
