Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233706;
	b=LxEIR21lBesneIGKsCx7dngboqTszFnllliF1xkkJ01RpDw5aPVjW9h0DxwlcMl7als7
	 r0QxdMSKAbepTrKz/UdqCediwL5PfdQJdh0ohI+rGKmUQ1+y+FocdDbLDhNO7vCc0FByE
	 K0Kt5HAciQeTQP17WP6AWJQsVr81g/v1JjbVPEu4Vru23uiEgOpn3LDycXBELzEqZ1TQw
	 QFzrgwL4rMMu98JoFRXb3/3tnIrJ5FuWiMUXUxquDQPd5BwDSlaSY3X6qzCYsNBtmXWiS
	 Q0/NIZ88t06FuzRQ7E8p+Yz1NYQmglNwxdXeDJzv5yU+NdmLLZpFbZClVM5W+W9RndQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233706;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EkQxO+HOrvEufKMR2jHC/8jHwZgLsH5etgWppr9k5CI=;
	b=s57qzc4zF/Ci6sx0h7md7h+UBMOXwd8tHvbg58wZi2flC6LZwtgyBmdwX0Ii1gwh2VOr
	 yNUbN73swlvwOr1afZnXyVbatmQSVhkvu8LX+IVuiiLTFCbyFV9Qqh2peIsI0meu31Uv0
	 FObvS5+nHBiylDeTrTghAFdyWDVnRU6Z5Zl7ymE/Wid+GQpNws800r6GslW4qk8J6qfXK
	 jnoYvHwmCIZvm3QW0XM2cuBHQs1rtWvNarF0YfNFGzUXc+S57AJk5rbYMkhQNhigR9GiE
	 2p/8XXN5kQknSa73NWMinXgQJpcbwBD9TbTXoeEKCfEzuZ6D/aYL8p/Lyd+bKLS7hVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jWpDSzwY;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Ued8Y7Jp;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4140606A681
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 17:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4140606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jWpDSzwY;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Ued8Y7Jp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796233704;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EkQxO+HOrvEufKMR2jHC/8jHwZgLsH5etgWppr9k5CI=;
	b=jWpDSzwYq5eR1iBr63FjbAOn4rzqqfFC25N+Ck/sLmrGMR2e4FU5dpKPAJ7bZRRTFjZUqs
	gzS60jaxYutnDJO7x7we/NnjxxdZd7S/u8FGQD2rmzqUQCoChXEjGjz9UmDRkH1h1bPJuB
	EqtV0qbEABA9HxgW8EFwMgAN1bpuNKM=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-8-pTcdkDZbPFeV7u92vC9fwg-1; Wed, 2 Dec 2026 17:48:23 +0000
X-MC-Unique: pTcdkDZbPFeV7u92vC9fwg-1
X-Mimecast-MFC-AGG-ID: pTcdkDZbPFeV7u92vC9fwg_1796233702
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4aae099f5baso6824724f8f.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 09:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796233701; x=1796838501; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EkQxO+HOrvEufKMR2jHC/8jHwZgLsH5etgWppr9k5CI=;
        b=Ued8Y7JpNsKm5sGyiiGCMjLeqvyfz1GfNevs0Z4atdA5ZUeHbKu92CWz6+TmqteNuO
         eYUZ31oMVs5MxJhHf3kS6Vf+IWx6h/KK8U0M9258mL8MOfI7/TfwQW59vrlwcjvChROP
         ZMzqUgsEI5xfnDA0swHogLtZ9YNxhBkij2KOvL9oKapMJeGlyuVyCd161wxmkVvRdd2Q
         jr46KY7QTrQiWPxfOHWsVz7bHHOZZ0blJHUSIODZoNMRvt6wyybOoGesbYNWyWpdD+c5
         aT26eYfU0tkxl5eDSBuHhYU/Z+ziLnePWh6mSd3nNvbrakutjDMYnb3fBD25+e9VQyva
         I49Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233701; x=1796838501;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EkQxO+HOrvEufKMR2jHC/8jHwZgLsH5etgWppr9k5CI=;
        b=kSHMV1z1G2HIjOB/JBRNg7qQoAnA2TYAKf883p/3peIkZCZCj4slDLLhQRDE6Mi0yZ
         4omm5JSeIaZz5U/Lho6rcxTybm8dZtHb0WbAKc5Yw1TSEkva9W40I+/MMG9hGVBXpRlH
         4WDie4ML47Lmq6dcnqVuzcLIJ+7l6xSHwEoukNH8WgxWrNMwfIIWATnHkqzdeAhiIT68
         Wk1V2cMfMHGct/Ru+XtPDsjoQ4W/Hawoas2VTAtLdT8elD30z74bf77Ws5r/Vr5y3LWw
         Itz/2i+DlIUTFAYUQnw7kzxsMVPvyeEj3Uw/qQP1s8r/C4wlGr3+QmYvU5NQSpUftg3R
         n9rw==
X-Gm-Message-State: APuU4Z/K3Evl910r/DtO10yxdYVHXyFHx71bW/vCkZqaGy1SuI354rPg
	3wkAMcaZ63vs7FPSGm/wkq7Wot8aA4DOHwcVE/D+j5zDLlHL8swod1AOCV1+zW8REUXTY8MCoy6
	cdXLq6i80M3SABUiTQTzgYnzLV3cUzVWUmfSd7pBYc/lpv685VgQyKCQpBA==
X-Gm-Gg: AZFdTZd236REAbZF+pMwWypGJLPJZUGEAv+6fkUVm2oiOgLWv6CIQ9xAPGUmDtTtrBb
	Vnr9qJ36RnFB9r/ZcuQK3/t396IDQLABgbd/8ajqS0rB2s9efDGfOGIqaXbqlIh1ajrG01GfmbH
	3LARC0BwIJHkFZLv9fHYW07Z2y0XAdmMG7Ut/M3kChvA7BB7dyjOfGbrVjQQniaBQu+p6mgkQ/f
	wNnIj06vSCe0WeyDZsg0ZFEIavDYzhhpV07zzcDNWgkTZptrO2wlz1qescm3hzFdcX8k0HoQ4i3
	Cg9dBzAWAt+lrD6APnUzFGY9NJ3l/H5PZkd/Y0cffjIsBO64d4867v1zeNYKo7cXonYnnUqw/iL
	gGA/rlD5S1Zj7bQArVWNlptQI1lyBtR3EVo5M1rZ4e6WZLTkCjG29AmheQyIPSV94ByVQ/4LLIL
	tSWE+jfrPEuDB5NpNk4+9zvOIKp1P5gmbmn+T/SGvfZnM=
X-Received: by 2002:a05:6000:3102:b0:4a8:9836:90c3 with SMTP id ffacd0b85a97d-4abaf7401f2mr78160234f8f.16.1796233701436;
        Wed, 02 Dec 2026 09:48:21 -0800 (PST)
X-Received: by 2002:a05:6000:3102:b0:4a8:9836:90c3 with SMTP id ffacd0b85a97d-4abaf7401f2mr78160196f8f.16.1796233700934;
        Wed, 02 Dec 2026 09:48:20 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm90229482f8f.14.2026.12.02.09.48.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 09:48:20 -0800 (PST)
Message-ID: <a5c8b7da-c87f-4f66-80c4-3998d2e4d814@redhat.com>
Date: Wed, 2 Dec 2026 18:48:19 +0100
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
Subject: Re: [PATCH net] net: re-notify tx_queue_len after rolling back a
 failed change
To: SeungJong Ha <engineer.jjhama@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Jason Wang <jasowangio@gmail.com>,
 John Fastabend <john.fastabend@gmail.com>
Cc: netdev@vger.kernel.org
References: <20261125-tc1-txqlen-renotify-v1-1-6c8e9c4d0503@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261125-tc1-txqlen-renotify-v1-1-6c8e9c4d0503@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/25/26 03:54, SeungJong Ha wrote:
> If a NETDEV_CHANGE_TX_QUEUE_LEN notifier or the qdisc resize fails, the
> old tx_queue_len is restored, but notifiers that already saw the new
> one are not told. Notify them again and log if that fails, as
> netif_change_name() does.
> 
> Discovered by a non-AI static analysis tool. The reproducer and the fix
> were written with an AI coding assistant.
> 
> Reproduced on an unmodified kernel with error injection (failslab in
> pfifo_fast_change_tx_queue_len()): "ip link set tun0 txqueuelen 100"
> on a tun device with a pfifo_fast qdisc fails, yet the tun ring keeps
> 100 slots and the last RTM_NEWLINK reports 100, while tx_queue_len is
> back to 500.
> 
> With this patch both are reverted. Selftests were not run.
> 
> Fixes: 08294a26e15d ("net: introduce NETDEV_CHANGE_TX_QUEUE_LEN")
> Signed-off-by: SeungJong Ha <engineer.jjhama@gmail.com>
> ---
> netif_set_mtu_ext() does the same re-notify but ignores the result.
> This follows netif_change_name(), which also logs a failed rollback.
> 
> I found this with a static analysis tool I am developing.
> 
> The reproducer and the fix were written with Claude Code (Claude Opus
> 5.5) from the analyzer report. I reviewed all of it and re-ran the
> reproducer myself.
> ---
>   net/core/dev.c | 7 ++++++-
>   1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/net/core/dev.c b/net/core/dev.c
> index cd0796a1dbfd..56c2bb08a53b 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -10196,7 +10196,7 @@ EXPORT_SYMBOL(netif_set_mtu);
>   int netif_change_tx_queue_len(struct net_device *dev, unsigned long new_len)
>   {
>   	unsigned int orig_len = dev->tx_queue_len;
> -	int res;
> +	int res, err;
>   
>   	if (new_len > S16_MAX)
>   		return -ERANGE;
> @@ -10217,6 +10217,11 @@ int netif_change_tx_queue_len(struct net_device *dev, unsigned long new_len)
>   err_rollback:
>   	netdev_err(dev, "refused to change device tx_queue_len\n");
>   	WRITE_ONCE(dev->tx_queue_len, orig_len);
> +	/* Notify everyone again so that they have a chance to revert. */
> +	err = call_netdevice_notifiers(NETDEV_CHANGE_TX_QUEUE_LEN, dev);
> +	err = notifier_to_errno(err);
> +	if (err)
> +		netdev_err(dev, "tx_queue_len rollback failed: %d\n", err);
Does the above fix anything in practice? If the previous notifier call
failed, we are low on memory, and even this call will fail. If the
the qdisc change failed, it will leave the queue with unreverted
partial changes applied.

This change does not looks worthy to me.

/P
