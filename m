Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174397;
	b=g8yJcdWSZux9sLchmYxPKJm0dIKZYkeCCB9to2iX3G6LTPqYZegfaYtAP4c61Uv9CItz
	 dMCrhpPuZPUazJavYpZO7ljQOih2F5yWJtTfbY3HuDiEk5XkBecz4g67EP2uxCsrLGhiq
	 MeknWA3HL29lEiZnqp/HJNHAopvlPb+Uw6w+HFGrLF06h6/X1R9xXNLybLOa07OaSZNoB
	 LL796FjF8eBL/alGlSGlhQ2Un8aIGrysm0avXbKXsWF2KCLM2qk9Xa0TibX9HI0XYBHz2
	 i4LGACvHUInGqyB37aBaSY+KTIR4/6qnIxNaNg/U62mLn/mxDvIKXQGJmWh1Y8AHKJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174397;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cPSAqqEv7Plb7M3iI6iKN/atC1Dhpg2iDiGzXh0vovE=;
	b=c8S8LilYBd0xmg7b72iY/Lz2qEq2igShN19KU2WhfUK8UWhH42UczONrYBNH5dJ5CItt
	 DCPa0dO0rnDJJUBfmjvmxt46D7jp8ZlUaQF28sIDsuDPa2nt7fNOaNpGlP8/7zcQpWUHZ
	 GWSzdLM30O8Wl/lJE8KHROHJ1w5+4J206zJRwbw2A4Fj2ouHPsPowwnyOfUkf4UORQy42
	 JqD7QmNXFgsThjlWDuw3zgzqFnJ43rmofsNoAv3r0r+O54A0zSZhS/NWx68oUSkXPDhZW
	 zxCV+2zvEYkVbTOIt3Qdq3wL1SQXXGP6hEYwFpx2Gkxh56hlaMeebhgmVbtZF8c/8aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ifFxYHFh;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fkycpmiI;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C44606A32E
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9C44606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ifFxYHFh;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fkycpmiI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797174396;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cPSAqqEv7Plb7M3iI6iKN/atC1Dhpg2iDiGzXh0vovE=;
	b=ifFxYHFhChpv45J3DAuo+wAeEChqIGKNaEqqypmsCa4KvSufUt5GM/IfL66WtkPZtJctJ1
	43bbJqQTfg5m8Hb8i7pJFdTSUN8IaBezHm6/kn7RDPZFESFS21foQEVegzaXEb92XyUC+h
	iXLpji0OUX8ZoBLRCM44xK0endIjTCc=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-144-cNjc9sBbORqhIFsW7iJCog-1; Sun, 13 Dec 2026 15:06:34 +0000
X-MC-Unique: cNjc9sBbORqhIFsW7iJCog-1
X-Mimecast-MFC-AGG-ID: cNjc9sBbORqhIFsW7iJCog_1797174393
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48e0461e040so1899916f8f.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 07:06:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797174393; x=1797779193; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cPSAqqEv7Plb7M3iI6iKN/atC1Dhpg2iDiGzXh0vovE=;
        b=fkycpmiIVwJMf47U2TLcr2BGbWguOmzzlaLtuepXu5eb4tReKp2cr+uWPdnNeUC2G0
         7BUvOWr/Ti8ktXkFSEhvv8PYBvr7NbAIqd2zE/usYVGjTw9CB1zskSOArn8EqTjTCIVS
         PYCCHCcvnR2uo4uJJbSux0wh9987TtHoCFyVbG8/otJcSV1Vz1Ho4R2PudGiUZNe0Cno
         QBkwBv1chMTC/4omwuIfU07/kA5obLVRn8xazy1mavHqraGZ/lpTXCC7d6wRN6XgklVp
         bofiGOk4JOj3J0FdyEFX68AkjooDsBMtv8nF4V1pPj1iwKQGVYVUoEbzZgVmWTaNjZJN
         cW0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174393; x=1797779193;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cPSAqqEv7Plb7M3iI6iKN/atC1Dhpg2iDiGzXh0vovE=;
        b=DGYzSl8POFNJG4MnEEgfEitvXYh41GKnX7bGC88G0hPQDMbzFVDmBn/lH2WNJwvc/q
         3NiXibTqpWpyXRvfI2AgrT4hDpshSvh6ab1E0TWbHYSOV/LGkyUX61u/pMybX8Pn8iso
         k0bx89QRebWoNcsX7XFZK+2mPGoWbzSrogtmzJNpaK9zyJJ7LU1+DhZE/rfmSLscpxvA
         plAbWynURe8eL26JauHfpfmaoABGmNi4H3bowtSZaTvC7icJyxe1dEHVVRbcX0irev5R
         UccszyKL+WVbySB7NC5PWeah7YdPDg/opqjZCjuTKhyUf0ZHqNwwHkutcXu25qhKsVdd
         whGw==
X-Gm-Message-State: AB4q+uFM6j5yJy7Z4SqkI7gtpChAZ9ZR5an65pgHmMUekDNzg12Kc7Wl
	9rWb3U4DKQYyYCCADXG8HnI2yddy2N9S737gIb6Bl5IPrzXjvPOfb66xpqBRYdj6MU9kfS/6fvI
	/7aHrqrAyTgHopoCf4CKfNRPtraw170SsYcs3mGESZgo+aJOsTcKoGYFD9g==
X-Gm-Gg: AZFdTZcJgL+Ch7tXK/HsSNE1KPWAN7s+57Bf57LSDooPHt9dWPqPlG77GPCKfMgb4Li
	y/phII1oC/kCC0MpebVpaRw2qh+sp85QnbLB2z7/t9+qcUQvEpqv14maV/l3j8RmpanpChWDBs4
	sfxcZMg0FK2qWnk+oncPaAzaq3VCoF515W7oBTd+UQPMCndzreB/pHd644cFsQtpKi8XfNLIlyo
	Ov0zktnk/DbfY3oC9TD/5nTupER4yfkS76+LgYxba6LGhDSde40c3SzFw2u01NLvtYQDfE6uKnx
	XQdOtw+k/olf8TeQLhPodgP3EZyJnXhARv5RQzg51ktwCfpgGyVxaqeCqY+9WTyDSDChheJArSJ
	outlpvJWFLYrPmp3DKCXvngGjHMSuOxUAMfUWrgM4y69NCSyueNySV0t4cKfIcNOk7CdiJPiaed
	YA0nO8wecT6oMm/zBK78MkL3KmPdM3mPHd8MtmWiZGJZGu
X-Received: by 2002:a05:6000:188e:b0:4ce:31be:15d with SMTP id ffacd0b85a97d-4e559c4f434mr6350147f8f.11.1797174392824;
        Sun, 13 Dec 2026 07:06:32 -0800 (PST)
X-Received: by 2002:a05:6000:188e:b0:4ce:31be:15d with SMTP id ffacd0b85a97d-4e559c4f434mr6350119f8f.11.1797174392365;
        Sun, 13 Dec 2026 07:06:32 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a1518d3sm4458852f8f.8.2026.12.13.07.06.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 07:06:31 -0800 (PST)
Message-ID: <3f6a4402-d135-41b7-9f46-e214d7ebf3d1@redhat.com>
Date: Sun, 13 Dec 2026 16:06:30 +0100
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
Subject: Re: [PATCH net v2] l2tp: bound the reorder queue
To: =?UTF-8?B?w5Z6Z8O8biBLw7xsdGVraW4=?= <ozgun@wakefield.co>
Cc: netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Willem de Bruijn <willemb@google.com>
References: <CAAHB2_F_W13KKqPPbCV7NmssSJiOZeLcjTPZog5MoeR7dJZyrg@mail.gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <CAAHB2_F_W13KKqPPbCV7NmssSJiOZeLcjTPZog5MoeR7dJZyrg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/12/26 02:36, Özgün Kültekin wrote:
> A local user with access to unprivileged user namespaces can make the
> kernel do a 4-byte refcount write at offset 64 of a freed rtable (or
> rt6_info for IPv6) through an L2TP session socket. PPPoL2TP sockets
> autoload l2tp_ppp, and pppol2tp_connect() creates the tunnel and
> session with no capability check inside the new user and network
> namespace.
> 
> Received skbs carry NOREF input dsts (nh-cached input routes, UDP
> early demux, every IPv6 input route), valid only inside the receive
> RCU section. l2tp_recv_common() in net/l2tp/l2tp_core.c, with
> reorder_timeout set on the session (PPPOL2TP_SO_REORDERTO,
> owner-settable), parks out-of-sequence data skbs on the session's
> reorder_q through l2tp_recv_queue_skb() without skb_dst_force() or
> skb_dst_drop(). The only skb_dst_drop() in l2tp_core.c is on transmit.
> The route is then freed by a genid bump, which an unprivileged
> IP_ADD_MEMBERSHIP triggers through rt_cache_flush(). The packet that
> fills the gap drains the queue into pppol2tp_recv(). For a session
> socket not bound to a PPP channel that calls sock_queue_rcv_skb(), and
> __sock_queue_rcv_skb() does skb_dst_force(), which is rcuref_get() on
> the freed route.
> 
> KASAN on 2026-12-12, mainline c7e6e95444f8 (7.4.0-rc6) as uid 1000,
> ./l2tp-reorder g 1:
> 
> [ 3.727841] BUG: KASAN: slab-use-after-free in __sock_queue_rcv_skb+0x6f2/0xc00
> [ 3.727872] Write of size 4 at addr ffff8880044da640 by task l2tp-reorder/91
> [ 3.727879] CPU: 3 UID: 1000 PID: 91 Comm: l2tp-reorder Not tainted
> 7.4.0-rc6-gc7e6e95444f8 #4 PREEMPT(lazy)
> [ 3.728298] The buggy address belongs to the object at ffff8880044da600
> [ 3.728298] which belongs to the cache rtable of size 176
> [ 3.728300] The buggy address is located 64 bytes inside of
> [ 3.728300] freed 176-byte region [ffff8880044da600, ffff8880044da6b0)
> 
> On 2026-12-12, the IPv6 variant wrote at offset 64 of a freed
> ip6_dst_cache object. The controls without a route free produced no
> KASAN report. The attached reproducer exercises the user-namespace
> IPv4 and IPv6 paths.
> 
> Affected: IPv4 since v3.14 (9e9cb6221aa7) through mainline
> c7e6e95444f8, reproduced on 2026-12-12 as 7.4.0-rc6. The IPv6 path was
> also reproduced on that build. l2tp_ppp autoloads for uid 1000 on
> kernels that enable unprivileged user namespaces and PPPoL2TP.
> 
> The patch below calls skb_dst_drop() in l2tp_recv_common() right after
> the header pull, before the skb can be queued. I drop instead of force
> because no L2TP receive consumer uses the outer dst. On 2026-12-12,
> c/g/m/6 with the attached patch produced zero KASAN reports while
> preserving delivery.
> 
> Attached: the patch, the current vulnerable and patched kernel
> consoles, and the reproducer. reproducer.txt joins README,
> l2tp-reorder.c and l2tp-netlink.h with ===== filename =====
> separators.
> 
> The NOREF-dst lifetime issue was described publicly on netdev on
> 2026-11-24 in Re: [PATCH net v2] l2tp: bound the reorder queue
> (Message-ID <179553784453.3135.9272758416307793942@kernel.org>). We
> reproduced it on current mainline c7e6e95444f8 on 2026-12-12 and
> tested the patch below.
Please DONT:
- send reproducer to the ML
- send attachment to the ML, unless explicitly asked for
- reply to other, unrelated patches to start a new thread.
- send mangled patches

Please DO:
- read the documentation under Documentation/process/ and
especially the netdev specific bits.
- send a formal proper patch.

/P
