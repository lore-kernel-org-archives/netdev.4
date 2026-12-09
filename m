Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827991;
	b=isjC7c7xZTqBcChJiWBYgnNNR450TpviScoXnPqbH7vxnzHV4KcFyK9tbySQhChALyyh
	 G+9E3cAGkEyfwcto05+Z8y/hVku8cqe6nMmfdy4S5YcxuiiIhxxXCrDwHI/4KOBusvpHN
	 BylM6LhbOIpta0509VDElQ/GASbfnvO08zaLxrs8BWcpwSMrLFX27eEPXYghNsugFdgVr
	 BxNXLr43HRxRMSUkSBq1Yf8qq+pRyqEY9/m18q0tJqlDlkKB+GxNzQUrDIS35zZcCj6i0
	 BUiU+P1gf4xVcz6AA0osWTuwFbZECO90HaJjgDftyyg+t7SKhhTQJDycd4etk+pvQ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827991;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YNwP1v5s5tPV0XOoeS3yKJavDQedpbLitvbzWAHyifM=;
	b=4T7GFUadn2vICm8nXcKI8C8SUQ3ai6WgXmWUJnuRyBjJZ66jPJSijUSGpzTv3OEVWmUR
	 SekRKWl062YiA5KDuBR3028jtrjTVkyBIBsbni7BXYW04atzH5q72TO+3pgve/FwTsBXv
	 MDFor89/IEn/5+HNPzcN95GW7J+nQo6k3q258RQcyKOyLDTw3jYiVXH2ODUSc7CXwl/y9
	 4Z2NPdqvFtN0z0Bv8IFRTtNAtC7r8PTX6QFiAX6GiPb2FTqC3cB/R09qQPSbnHhD0nZ3Z
	 6tuLGCplc7T3uEN3RAqiI2g4LTavMLi845rzs6cP4licShQLDxbjmBQVzGtxad5t90g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JKzzft5j;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WVCHsvKd;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3186C606A697
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 14:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3186C606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JKzzft5j;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WVCHsvKd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796827990;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YNwP1v5s5tPV0XOoeS3yKJavDQedpbLitvbzWAHyifM=;
	b=JKzzft5jMrRMc/uLJZhMU62Kei75D1fkhKaSEqbH5Np1DKI22EoHpulpO9K9ckMyXfZRDa
	98YiIZHcJT8+gTw3KN34EvcTaW91PGTCDL5KReTriJNt0FokTQZIiEOVRRa3L0z9zrfcPw
	ImV7v2kKPjm9fMriW34pBB536CQrhKI=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-43-a2sR5SJtMreCrnKDHvQ_SA-1; Wed, 9 Dec 2026 14:53:07 +0000
X-MC-Unique: a2sR5SJtMreCrnKDHvQ_SA-1
X-Mimecast-MFC-AGG-ID: a2sR5SJtMreCrnKDHvQ_SA_1796827986
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4cdb04d7ecaso947877f8f.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 06:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796827986; x=1797432786; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YNwP1v5s5tPV0XOoeS3yKJavDQedpbLitvbzWAHyifM=;
        b=WVCHsvKdkjNj1UAdGHQObCtHr97JWXEQ2M1gx5voHm2suNMZ2laBuhbADMYc6yJRLs
         aitvYVJ2bCjiveUaMA68HDV3eQsK8Q0hLJd2I20vYHM0ezXDz7fxSBT6udMN0G1poFxR
         veG1Os895Nt9J9UaLtvLz7iJ/N1SkCYH508en+vEHXM72OXYXmFtkp9y90gq8DnjKSDY
         ZJ18aPcQxdhwc9uROSf4ocQPXxYv7cqPFKLbCik8L5O7fyUZe0V11r57FkCqiilg+MoN
         ZyGhXmMD6WX6hQusHpF4lqUCeJIVMhJ02BEdX+e+6nToJlonRyfLKjKzTQSaeuSQjoPr
         TWng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827986; x=1797432786;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YNwP1v5s5tPV0XOoeS3yKJavDQedpbLitvbzWAHyifM=;
        b=2g8BtJxXEW6lTY7q/mNJqf6lfwjSn9q5RObByZButpy7jKJSBEDrGWfLOqxK0nIUSy
         3JXT0txa5ethq5bAu6cZ+TGC8qu0sv00s1xRhWLcURKN0OR+xiif8FqBB0U3gElp7HvV
         m0INJd0b68Dx1qg88q6Hkon/uxo0i17329uJ4sP2ySAO/QI5Ig9wgrEMXGG8+SXEm9g8
         t+JhU2LoIFUdvTIr8/IAptykJVwix98X4TNDfxcKEzEPt7aJY9j0+4vzkXdfcWCURSDG
         76gLy2ExpULb2Co5CQiz+goTe+v/ZgPCOCrkseW6wfNQfUZR+4lKb0MeOm56dvUQub0D
         fsqg==
X-Forwarded-Encrypted: i=1; AL+hErH0rn/NqJkpAlLIhubxCrQeUGKQHovqMe63YtYU7T00PLSo7v4nvL1rhGyJQKxZDo0lHU+MSCE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XscCBxuHogm5uUR7VCzda5X9CudkS9TBTz0UI6K2bg7iMnGn6
	w25H0wC3bRELkr9DZX6yhmOfM++XFJPX3UbvwnfWHAD6OSc+wMZkiAZjTnfl8gTND0AJOjGthnb
	DAy8Jve1EqUgXsxcFu4+zSoxLkiaMm6s94h6V4xA+pn99Zhgf2x1xbcIHSg==
X-Gm-Gg: AZFdTZcalB4unXqJrMqeaX4CuXSt+Wu5O1/y0gvkFzlJzEyrL3EDMoMbYEtUg/Qg3oX
	PnTRfHn2NRvQc3rkhPBt8yJr4lJZrUpPm5htdIqe2pSIpQG5ZmRtZ9dq7S5r8m3Vm1oUpYzC3j2
	NG+R4CpnqjLtpnzL4WhebicKrS0CJStPQlri2cBTBzXNVH5lPXcv0mNtgH63WqoaySFOZ3xYzyM
	SoLyDiUwZ5/gWztnYEj/mYL7UXSLzDFCopCy35XaoDdFEfRfOy2vHA6c5CZ0bbjdtGFnRQvNwpT
	URC97VhmkwkaEb2mfjDHvKhJ5Y+KXgCQ+mTRwWT1ANlKL9B1mX2xwD/1NQhOsER9c/CJSES5Vli
	QoccvsAx3iTW0QNRjLadh62FEanptthJ1O8oRsCB1oPkvmWf09ELC/6EDVOgSRa1p2U65n5v34M
	8/SVdLphxKUOuhBTcKi8avCYwlp9wt5JZSAEkMgPot+3M=
X-Received: by 2002:a05:600c:46cd:b0:4bc:8f7:5e5f with SMTP id 5b1f17b1804b1-4bc0ed5198cmr58871315e9.29.1796827985735;
        Wed, 09 Dec 2026 06:53:05 -0800 (PST)
X-Received: by 2002:a05:600c:46cd:b0:4bc:8f7:5e5f with SMTP id 5b1f17b1804b1-4bc0ed5198cmr58870875e9.29.1796827985282;
        Wed, 09 Dec 2026 06:53:05 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11cda21esm66462105e9.3.2026.12.09.06.53.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:53:04 -0800 (PST)
Message-ID: <09e854d9-9c20-460f-843b-dfb257a416db@redhat.com>
Date: Wed, 9 Dec 2026 15:53:03 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 net-next 08/10] tcp: Introduce Generic PLB.
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>,
 "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Yuchung Cheng <ycheng@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>,
 netdev@vger.kernel.org
References: <20261209030745.2198852-1-kuniyu@google.com>
 <20261209030745.2198852-9-kuniyu@google.com>
 <6745baa2-0d47-4301-8225-b4ea2b22ca46@redhat.com>
 <axkW3gp9IQBOgd3e@google.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <axkW3gp9IQBOgd3e@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 10:32, Kuniyuki Iwashima wrote:
> On Wed, 09 Dec 2026 09:24:52 +0100, Paolo Abeni wrote:
>> On 12/9/26 04:07, Kuniyuki Iwashima wrote:
>>> diff --git a/include/net/netns/ipv4.h b/include/net/netns/ipv4.h
>>> index 3efbc7f4b4f7..b225f30580f9 100644
>>> --- a/include/net/netns/ipv4.h
>>> +++ b/include/net/netns/ipv4.h
>>> @@ -83,7 +83,8 @@ struct netns_ipv4 {
>>>    	u8 sysctl_ip_early_demux;
>>>    	u8 sysctl_tcp_early_demux;
>>>    	u8 sysctl_tcp_l3mdev_accept;
>>> -	/* 3 bytes hole, try to pack */
>>> +	u8 sysctl_tcp_plb_loss_rehash_prob;
>>> +	/* 1 bytes hole, try to pack */
>>
>> Minor question here: either the old or the new comment are wrong,
>> which one?
> 
> The old one was wrong.
> 
> ---8<---
> $ pahole -C netns_ipv4 vmlinux_after
> struct netns_ipv4 {
> ...
> 	u8                         sysctl_tcp_plb_loss_rehash_prob; /*    38     1 */
> 
> 	/* XXX 1 byte hole, try to pack */
> 
> 	int                        sysctl_tcp_reordering; /*    40     4 */
> ---8<---
> 
>> Also overall this adds 16 bytes to struct tcp_sock, am
>> I correct? could you please share pahole delta?
> 
> Yes, but the alloc size does not change (2432).

If a repost is needed for some other reason, it would be good
to include the above info somewhere.

> 
> The only field added in the hot cacheline is plb_max_rate
> (/* End of Hot Path */ after __cacheline_group_end(tcp_sock_write_rx)),
> and the rest are added at the cold cacheline.
> 
> ---8<---
> $ diff -y --width=200 tcp_sock_before.txt tcp_sock_after.txt
> ...
> 	__u8                       __cacheline_group_end__tcp_sock_write_rx[0]; /*  1936     0 *   |		u64                        plb_max_rate;         /*  1936     8 */
> 	u32                        dsack_dups;           /*  1936     4 */			   |		__u8                       __cacheline_group_end__tcp_sock_write_rx[0]; /*  1944     0 *
> 	u32                        compressed_ack_rcv_nxt; /*  1940     4 */			   |		u32                        dsack_dups;           /*  1944     4 */
> 	struct list_head           tsq_node;             /*  1944    16 */			   |		u32                        compressed_ack_rcv_nxt; /*  1948     4 */
> 	struct tcp_rack            rack;                 /*  1960    24 */			   |		struct list_head           tsq_node;             /*  1952    16 */
> 												   >		struct tcp_rack            rack;                 /*  1968    24 */
> 
> 	/* XXX last struct has 2 bytes of padding, 1 bit of padding */						/* XXX last struct has 2 bytes of padding, 1 bit of padding */
> 
> 	/* --- cacheline 31 boundary (1984 bytes) --- */					   |		/* --- cacheline 31 boundary (1984 bytes) was 8 bytes ago --- */
> 	u8                         compressed_ack;       /*  1984     1 */			   |		u8                         compressed_ack;       /*  1992     1 */
> ...
> 
> 	u8                         bpf_chg_cc_inprogress:1; /*  2337: 0  1 */			   |		u8                         bpf_sock_ops_cb_flags; /*  2344     1 */
> 												   >		u8                         bpf_chg_cc_inprogress:1; /*  2345: 0  1 */
> 
> 	/* XXX 7 bits hole, try to pack */									/* XXX 7 bits hole, try to pack */
> 
> 	u16                        timeout_rehash;       /*  2338     2 */			   |		u16                        timeout_rehash;       /*  2346     2 */
> 	u32                        rcv_ooopack;          /*  2340     4 */			   |		u8                         plb_consec_cong_rounds; /*  2348     1 */
> 												   >		u8                         plb_loss_recoveries;  /*  2349     1 */
> 												   >		u8                         plb_stale_hops;       /*  2350     1 */
> 												   >
> 												   >		/* XXX 1 byte hole, try to pack */
> 												   >
> 												   >		u32                        plb_pause_until;      /*  2352     4 */
> 												   >		u32                        rcv_ooopack;          /*  2356     4 */
> ...
> 	/* size: 2432, cachelines: 38, members: 178 */						   |		/* size: 2432, cachelines: 38, members: 183 */
> 	/* sum members: 2337, holes: 8, sum holes: 54 */					   |		/* sum members: 2352, holes: 9, sum holes: 55 */
> 	/* sum bitfield members: 55 bits, bit holes: 5, sum bit holes: 17 bits */				/* sum bitfield members: 55 bits, bit holes: 5, sum bit holes: 17 bits */
> 	/* padding: 32 */									   |		/* padding: 16 */
> 	/* member types with holes: 3, total: 3, bit paddings: 1, total: 1 bit */				/* member types with holes: 3, total: 3, bit paddings: 1, total: 1 bit */
> 	/* paddings: 1, sum paddings: 2 */									/* paddings: 1, sum paddings: 2 */
> 	/* forced alignments: 2, forced holes: 2, sum forced holes: 36 */					/* forced alignments: 2, forced holes: 2, sum forced holes: 36 */
> };													};
> ---8<---
> 
> 
> 
>>
>>> diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
>>> index c1d2acb8b7b4..85abbf6d58b9 100644
>>> --- a/net/ipv4/tcp_ipv4.c
>>> +++ b/net/ipv4/tcp_ipv4.c
>>> @@ -3534,6 +3534,7 @@ static int __net_init tcp_sk_init(struct net *net)
>>>    	net->ipv4.sysctl_tcp_plb_suspend_rto_sec = 5;
>>>    	/* Default congestion threshold for PLB to mark a round is 50% */
>>>    	net->ipv4.sysctl_tcp_plb_cong_thresh = (1 << TCP_PLB_SCALE) / 2;
>>> +	net->ipv4.sysctl_tcp_plb_loss_rehash_prob = 128;
>>
>> Meaning GPLB is enabled by default, right? could this be source of
>> regressions? Worth considering opt-in?
> 
> I think users who could be affected by rehash should have turned
> off net.core.txrehash or SO_TXREHASH because that was the motivation
> of the knob/option.
> 
> Initially, net.core.txrehash was only enabled on the server side
> by default, but since 2023 (c11204c78d69), it has been enabled on
> both sides by default.
> 
> There is no regression report for more than 3 years, so I think
> it's unlikely that this change causes a new regression.

Out of sheer ignorance, and just skimming over it, patch 10/10 hints
at one such possible regression?

/P
