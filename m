Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650359;
	b=dIHCVbuorayRHY3J1CaYX3V4upIXRZ2x4ijw+Fk6FBq9MNmpq038FoLRSqopvF+dukGI
	 VrxKiY9nUeJECGHI7XP/s1WF9M+Z6uXcVOkP4QR6ZMGINit2u3P9cNOayleDacgHMdzLK
	 D/Np6RF6s541Ir/dCZhltL5DeN7hGL3yeW3Su09Q4cU3yp8wacQaw9GEpM9+TNuDHJghQ
	 aP8QGvbC3qIMTXkkaRA1cswNv1sui1wccHi3pbJ4IckauFUBA0LSGsEoeqz/QMlrWa/7/
	 oynAAUvL7jJ+Bx6q1EBslaX6uJwRUJpMxLbE0OxLzjbRJfwq6phoyRgLV6/qagTOLHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=2O+aNwz/hGbVx/2rn/pVSK7b7p0sCY+Tt5qD4J9el+w=;
	b=hQC186EBNreWvD3PK/4si7DEqot0usCCOAu++7SLK635URKdKRqtNRQX7caqqkc/frZf
	 rlQd+rqELNAvvNdLxPEdVZgZ7J8SrZNMHXN0atjiKLkdWrbAnLcc5Fhpx0/X12LXSIb+/
	 WCps2eQaFfTsxQb+Oes4DDQ9c8W2lavyYl8hpD33rYJrqQaiDT4wNCILQz8xDthV79MI4
	 LBwvVT78nY8pExe6vovdYWmc1OzXGblXiAt3cTe0j5wJT3qPCxogip2T6F4LsKggdY2oc
	 uiNPHlUYt/B7uVBvyACK5dz2frSQPT4sBHQo5UT1lZqJx2aU2hGmOtnQ//Rxvz0BbCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b="S1fVUpo/";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B1D606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 13:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B1D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=S1fVUpo/
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a7a3b29c11so1259925e9.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 05:32:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796650357; x=1797255157; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2O+aNwz/hGbVx/2rn/pVSK7b7p0sCY+Tt5qD4J9el+w=;
        b=S1fVUpo/TZw73P6L53OhOPbQiBMiCIOF+dSwBsEhYD+e7mGHPCwke+oYhj4h3Kkb2i
         BWxOg8+QEfXOhTajcQgUfRZpUSLnvK/fDR7FndUJ/BHHMSxs/FhKkUeEphh9IX6urd+H
         tkBembMGlwH9f2RHVSXyYVVkcGVPNjT5nnbdokBqpXKHXtiuzp1KBecuIQIUpO5UkMZM
         AbrtbvfkC29Q7UfNIKCwmzPKVmBIX/yaHPC96ShjzOBQhoaCALnsUjAHbCdauG+urJfP
         chW5mawTksXT6PTIuFdriKPsc53nARGVNtdUWjzwV7g6HplFkRZvd0M62bILP2KzfiVi
         FFbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650357; x=1797255157;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2O+aNwz/hGbVx/2rn/pVSK7b7p0sCY+Tt5qD4J9el+w=;
        b=wfDnliKfr1iPek6yAhuUboIERCNTVvefbmBqprY/BqtFe3jY8aNTlhGg6/ArKd5R7E
         ydanWWZdP4QEnNhc+emXFOHipmHhcX25Y+fyYDI9MsoJfQ9ehDZr1AWj0+kdQVBNBXSH
         d/8f/GRlnXMpwEMR2ZsdWe69PQGHQCqBmwqXO2DfZW1sxaaRWsTTfZw3F7x/tyyaBTQ7
         dXs4iJ+MHdpKETNr665EE4dILClk5l/+PJ/dBLhbhTRUkzGGg9L9HiI9Kgd364daES/P
         prXUH+k/uVbsiBDLazYzNyNiw8bBKhqP8XZPdwjygxwll4DY0cgupf0MNBeYOVl0hWXS
         kIrw==
X-Forwarded-Encrypted: i=1; AL+hErHUbEc2iWRwp3OT73U1jD9n42EJwMscP8qfqhocJICd9eU+kkwXI+7PLPH6bVczQp9rgs95x1Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BuxSgjMJZ15g63mbSYn1Bdbnx+KMFAvhZCtuNO0IMLEOj/X1l
	VUasaEl1xtEMj3zu5MZKV2ro1TvkV6IV97PsDqUVMTGafd4KzmNej588jCE2ZGUNk9Y=
X-Gm-Gg: AZFdTZdBJdOPmwALEKrJYGshOB2zPAj5VFUox1oxjpkGjkKQoZPAssOw4COQ3avXLUJ
	8th4H5TAGI28Z/uyKiIBnGLXkAekR0oqsGp9tdXFPnBWOu89rlTWclSb9Bm/2IJgZ/uk3k6iFex
	VYw1xSJQWOPB0tTwzFt75k/bc2Nq9hAqJdSkou8DNEEsnq2rvyJxWvM/w835Xx7JJ/ReTuot9sY
	qCWI3jF8T/tiFv8D7CmfK556mbtbQwVbFKAFCpRjcBwE4Ov91TsV91wQTwip3DV4hTUS6JN2nV2
	r72lkDPwxHVAndOvpF1qCYcWbnU3YfloGkH9WmtM0SvvPgHjQgDbQPObQTulizXNIzyWNDmGhE1
	c5xy5VTmJ0bxbnb4hCXDtUUcZKukt3QgTyWS/5EhlalwO11syr1pRtNvFeYF71+CMe55+zxIN9y
	1n51ekEG4+H0+pEfUtAAw2aSDiaP55kxPnE2/Gii8IRao1p1Rv3wuSjJau0aFd4IfDKGGLjohLA
	eZI4dQtuxGwzLk5dvuFl9lPvXA7CKNIdajEILfz6VsdSTRGSGY7qkMql0fqTrdax/Di/PPV7+xo
	9LXMu1lS4ncx/aoVeueujFRDgH6lwDAIoMiivRObXIC8p8/0Beg0+x3sN/CXHBY/zzBYfWSILN9
	nOY0x
X-Received: by 2002:a05:600c:8a6:b0:4bb:e1df:7a9a with SMTP id 5b1f17b1804b1-4bbf109d60bmr100933495e9.1.1796650356569;
        Mon, 07 Dec 2026 05:32:36 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17d428asm218290135e9.4.2026.12.07.05.32.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 05:32:36 -0800 (PST)
Message-ID: <5cdec21a-b5df-4234-9500-77bece297c68@6wind.com>
Date: Mon, 7 Dec 2026 14:32:35 +0100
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
Reply-To: nicolas.dichtel@6wind.com
Subject: Re: [PATCH net v3] pppox: drop queued packets on channel handoff
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, willemb@google.com, andrew+netdev@lunn.ch,
 jchapman@katalix.com, horms@kernel.org, qingfang.deng@linux.dev,
 netdev@vger.kernel.org, stable@vger.kernel.org
References: <20261201173520.3359805-1-nicolas.dichtel@6wind.com>
 <179649328278.3146.6698236366190635617@kernel.org>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <179649328278.3146.6698236366190635617@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 05/12/2026 à 18:54, netdev-bot+sashiko@kernel.org a écrit :> Thank you for
your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] A deferred purge callback from an earlier binding can empty
>   the receive queue of a later, still-readable PPPoE connection.
> - [Medium] `po->purge_pending` is the only signal that `po->purge_rcu`
>   may be passed to call_rcu() again, but it is published without…
> 
> --
> 
> pppox: drop queued packets on channel handoff
> 
> This patch removes the synchronize_net() and the drain to ppp_input()
> from PPPIOCGCHAN. In their place it takes a socket reference and queues
> an RCU callback that purges the receive queue. If a purge from an
> earlier binding is still pending, PPPIOCGCHAN waits for a grace period
> and purges synchronously, and pppox_exit() now calls rcu_barrier().
> 
>> diff --git a/drivers/net/ppp/pppox.c b/drivers/net/ppp/pppox.c
>> index a6f72c813bef9..605054013a34d 100644
>> --- a/drivers/net/ppp/pppox.c
>> +++ b/drivers/net/ppp/pppox.c
>> @@ -64,6 +64,17 @@ EXPORT_SYMBOL(register_pppox_proto);
>>  EXPORT_SYMBOL(unregister_pppox_proto);
>>  EXPORT_SYMBOL(pppox_unbind_sock);
>>  
>> +static void pppox_purge_rcv_queue(struct rcu_head *head)
>> +{
>> +	struct pppox_sock *po = container_of(head, struct pppox_sock,
>> +					     purge_rcu);
>> +	struct sock *sk = &po->sk;
>> +
>> +	skb_queue_purge(&sk->sk_receive_queue);
> 
> [Severity: Medium]
> Can this callback drop frames that belong to a later connection on the
> same socket?

Right, only PPPoE allows reconnecting a bound socket. I will wait for a pending
purge in the reconnect path of pppoe_connect().

> 
> [Severity: Medium]
> Is purge_pending ordered strongly enough to make reusing purge_rcu
> safe?
> 
> rcu_do_batch() clears the callback pointer just before calling the
> callback:
> 
> kernel/rcu/tree.c:rcu_do_batch() {
>     ...
> 		f = rhp->func;
> 		debug_rcu_head_callback(rhp);
> 		WRITE_ONCE(rhp->func, (rcu_callback_t)0L);
> 		f(rhp);
>     ...
> }
> 
> When the queue is empty, skb_queue_purge() in pppox_purge_rcv_queue()
> returns with no barrier at all. When it is not empty, the spin_lock and
> spin_unlock pair does not order an earlier store before a later one. So
> the func = 0 store and the purge_pending = false store are unordered.

Right, I will use smp_store_release()/smp_load_acquire().

pw-bot: cr
