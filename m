Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996112;
	b=aiGJGyPQdEOEiGTwK5MJ6Yy0kgsGPIGG6ZZ16CpMmLMBjjggCNbDUcmqomQVLeSp4r5R
	 U3DYRICJyE7KV9nwQP4H7tQwQ0r80YliOpRfnW2+9T7FNlZL8AiO1HtvRyj7lG08OfPxw
	 VejBNRB4jGngi6oawvRIJwXSwIGCbfMynxnFebScheXMz+kFuo6hn8URFf1KGbOCpmqUH
	 Sb8V4Dm3cIa9xp+oTnkqfgeaAVoT25nUohntNPQ2qhh5YwCj3xa6/nrmgVqA6gf6jm5Q5
	 srkr9nBX70y3yPwrt6zz7XhQyB5VwGGFiFCt0fSlfY4H4jMoFCo3OK9MfzBSTO3PcCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FVoZxNA6VpobTPycmpzsQjeNMPacQa0eutgkhGThbRU=;
	b=i1w7QD5NtkC5PTkGxg2eBcwAhQMV3Qusf5+dBAUJROQ4v8NHx2/ZZZLi5wnR2I9xOTvg
	 NvWs6YU+aj2YEg2Bz67hFJxtQnSvvXbqH+ZbWda5Uo4djRUgFyblFsfHGtVHyMiLDYRnH
	 HQdz2A4MWunRQyJR1R2tVp8fEOwHG9z4dr9MINCEXZ7+0qvDig7x7laT9E2E5R/xWZ6kX
	 fckUJ0cNULel76qF5Yv/yEULeQBH9ETQEPegLIzvNz4nPMwLqN7kuklYU+ByVLL8K0/G2
	 3+9o555oB5Q6LkafdSWipbLkgohFHCmEERKKV+sTmjqWCDCZp//gcn6nDrezEs/RmuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pGRtItCY;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83875606A325
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 23:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83875606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pGRtItCY
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cddc4bde4adso5564455a12.2
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 15:48:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795996111; x=1796600911; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FVoZxNA6VpobTPycmpzsQjeNMPacQa0eutgkhGThbRU=;
        b=pGRtItCYyftkYvV2SVfa94cM2+z7LVP1gS51WxicPC5DGxOsb6lBAl9Go1A0SRCWgi
         JEdCKaqWLRYFnRnhDnf/7X5wuOtlXm7DeF2EKV1Kys2oQimy89gdJgjnCqL4IOWoCuqr
         H7AJYFR+WuoVWWG3sR11diyn0I8Ot8k1jvIWYGOuyL7ZSP89pQOkYZ17nB0rCUFot+PB
         ES/94c30LHr8nA2PHCxFJr6y7k0UaqpqqNTLg+k1mvnJ9AaxUJ2iMaPbV98PXnb8+Xnw
         TYXWVblIdha6C3ETvzSCarPa4AmP9Jga+0XfUIwabweJzK47fLWrtQ7w6xsqm2AFvkva
         qRcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795996111; x=1796600911;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FVoZxNA6VpobTPycmpzsQjeNMPacQa0eutgkhGThbRU=;
        b=DTO/XX1OiZ2YoEN56k0jf3CTc84IBmaAzJYS4gMmSY3zFAPTP24l0/fN3RM8TRB2GO
         ztF+VXyekqPwjXmJDXm5zVXZgrh0K5FLLRc9chfTviiAw+/Chtn007lTZFMq3utGJzrX
         gsEs6drerIcT8kb/OLK6Ax9y4eY0za6J7HhlKOWUoJ8qVmGcNEwsMfy+i2Zi6DcS440f
         cnmRFzWdwBiBOw97rn44XR8jouWnr+QZElbn7hZGTNJhH1mYEyTR+ZJZssK2aKRTYH0e
         fD7z6dfwCWaM5DPCaDK+lIhljjq6JkysftdqlCGhSlM3cyk8t1/iFgXQ8VSwXf0gf5A9
         c1Eg==
X-Gm-Message-State: APuU4Z8qL8XfLBvM654ZJ9n5yrB+WUf5wr+EoZ17XxumwDs5BQbhxeSI
	N+jGChzBeVRu37iZEV16pLZpEqYJVHe5vwoaDT8A9B6jyU+B09SrGfu22KbxEI29mlbp5PqfH+O
	TvEQDog==
X-Received: from pjbem21.prod.google.com ([2002:a17:90b:155:b0:3b1:cd53:86de])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4a48:b0:3b3:c675:d923
 with SMTP id 98e67ed59e1d1-3b41c908109mr29021434a91.28.1795996110632; Sun, 29
 Nov 2026 15:48:30 -0800 (PST)
Date: Sun, 29 Nov 2026 23:48:30 +0000
In-Reply-To: <20261124062625.264148-1-jiayuan.chen@linux.dev>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261124062625.264148-1-jiayuan.chen@linux.dev>
Message-ID: <awy5xVKOqlxeucEY@google.com>
Subject: Re: [PATCH net] tcp: fix CA module refcount underflow in tcp_v4_syn_recv_sock()
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	Neal Cardwell <ncardwell@google.com>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Florian Westphal <fw@strlen.de>, Daniel Borkmann <daniel@iogearbox.net>, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Tue, 24 Nov 2026 14:26:24 +0800, Jiayuan Chen wrote:
> Issue found by sashiko [1].
> 
> tcp_v4_syn_recv_sock() creates the child with tcp_create_openreq_child(),
> which inherits icsk->icsk_ca_ops from the listener without taking a
> reference. The reference is only taken later in tcp_ca_openreq_child().
> If inet_csk_route_child_sock() fails in between, we go to put_and_exit
> and tcp_done() ends up in tcp_cleanup_congestion_control(), which puts
> the reference unconditionally. The one dropped belongs to the listener.
> 
> Seen with a listener using bbr (built as a module) and TCP_DEFER_ACCEPT:
> make the route to the client prohibited once the handshake is done, then
> let the client send data.
> 
>   WARNING: kernel/module/main.c:969 at module_put.part.0+0x97/0x160, CPU#1: swapper/1/0
>   Modules linked in: tcp_bbr(OE)
>   RIP: 0010:module_put.part.0+0x97/0x160
>   Call Trace:
>    <IRQ>
>    module_put+0x13/0x30
>    tcp_cleanup_congestion_control+0xae/0xe0
>    tcp_v4_destroy_sock+0x103/0x360
>    inet_csk_destroy_sock+0xb7/0x1e0
>    tcp_done+0x146/0x1e0
>    tcp_v4_syn_recv_sock+0x73a/0x9f0
>    tcp_check_req+0x351/0x1130
>    tcp_v4_rcv+0xe82/0x22e0
>    ip_protocol_deliver_rcu+0x5f/0x340
>    ip_local_deliver_finish+0x19f/0x3a0
>    ip_local_deliver+0xc9/0xf0
>    ip_rcv+0x1b1/0x1c0
>    __netif_receive_skb_one_core+0xc4/0xe0
>    __netif_receive_skb+0x23/0xb0
>    process_backlog+0x27a/0x950
>    __napi_poll.constprop.0+0x61/0x2c0
>    net_rx_action+0x372/0x800
>    handle_softirqs+0x109/0x570
>    </IRQ>
> 
> Options considered:
>  1. Take the reference in tcp_create_openreq_child(), see the diff below
>     the "---". It adds a get/put pair on the passive open path.
>  2. Point the child at tcp_reno (built in, no owner) on this error path,
>     so the put becomes a no-op. It works but looks odd.
> 
> Instead, clear icsk_ca_ops on this error path and make
> tcp_cleanup_congestion_control() skip a socket without a CA.
> 
> [1] https://sashiko.dev/#/message/20260606095014.2531B1F00893%40smtp.kernel.org
> 
> Fixes: 81164413ad09 ("net: tcp: add per route congestion control")
> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>

Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
