Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070542;
	b=PkBM4m5L31sEgq43MSyk+m8SbEyLaU3i25FDp3qXsOjm+x1NjlXGcYx2I+hju2PIpbou
	 QJKYTw8Ee+GcBewahz5zven7VbvR0DzmOYed545bDVV0ZneE0bEKcf+y2+hinDMO+lpdh
	 lAaMXdMHATtusaCBAFhIjiGYGzksUx53gXkHtS7wHQSEYZIZVJsV9+ND6cmfvAf6wBKor
	 EE0VuGje+n9ExwWR3rylowf24aoqEf5Z5sfVb3IHX4Al1cxgdeyTEM96/PW4qUzoVxsKL
	 fSHXSGsNfGyeim84RhnrdUwiZnaXzXmmkgsIDeYBT0VdqUSabD5RfKdFpQxBtojHeYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5r1A3Rv1ZoqDHlTG36Yovq1kq9MtAeVY/lDDj03Pqmk=;
	b=ylPRNsHERKvXdyc5GaYJDDGNepJ66JLtutlJjI2RcJVcEZC3pofOUKhAfCnNEjeX0ohP
	 2rOe/j1mfjGapco+7UlXQppylzow3elso3WXn7vbX+lclFAGdx3w5lPXAtdRHyFio6M/5
	 r5DjYgr5+iDSJK8JC1RCrrmHffOduE1Pmu3JkJL+d4gEBbg317WIxR+RcnUaHnpBqcAEb
	 aPF3bWt0OqVXjHl0IF3Gj9k8zvur+m5dKqTkalQG8pVZib6LDNsLpgqLm5H50mVd4t74x
	 zDu1mM4QhPMhBdGpnR+hPK+L+Z3rGgeXv65w9WqIu/kOqEMfB2KkhhzmEtJ+AeMV0Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=fUNbEos1;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B71606A325
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 10:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B71606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=fUNbEos1
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so15127025e9.2
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 02:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797070541; x=1797675341; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5r1A3Rv1ZoqDHlTG36Yovq1kq9MtAeVY/lDDj03Pqmk=;
        b=fUNbEos1qsQte2jN03f0TpkFBWTl++eTEb2IJBYXdDwDkXfnPvGvgADpJ2yfWT/DLA
         u10mHEiaaVT9kRRrY0DTu3KSfWniWn+zKwIZvAnS7/BBq7JWx5biOzQdUFHqhjmZQ3S5
         BVm001Bbdh8pu401CRdMi7YWzeKpYRgBNSQlQMLCpYAdLAlx7MQFUocnbhQdBXYU7GMy
         U60RXWRukoNfyfRAi5v9ZFir8c9urZ9OLCv2vGn8W2Lt/V/AO90B8dXinTCkKejH7lmR
         XNN8I8a+VABqBDZ1rrQA1httQl443MW3w0o+Wt5ugmNACvvvyNDsz1Cca3tP2wS3101Y
         1v8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070541; x=1797675341;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5r1A3Rv1ZoqDHlTG36Yovq1kq9MtAeVY/lDDj03Pqmk=;
        b=tjmt1Wg1nfQ90RU+LNTzfH3PJ7iMvCU64hO5ddMqdnYG0ii7JD0rJd4JBvjw7zCboH
         yuiKcV+wb+Zy1Yp8dFwvYD3y7QunLyD2l/guPZrsGAcwAF95Eqij13Ac1BDZQuH0vXY/
         8BKncwag7nA+AEUo6s7wfn+m6s3DkREcVf4qAfNB4/rPjQ2/IH3Qq+unq3bauZZeU+0e
         wAsxv49tfHtWKKQHNdjGtVPFun78GLXxGZKj8NzqzTsjsYfsbP5gkOzLMP7nEpuRnso8
         Rw8plMxYGzay4ZxZNjFhI64O3HbAXTgiRVchF4WSgLWcLQcOwBaP6vqfx+NzjuhAkKLX
         0ZFw==
X-Forwarded-Encrypted: i=1; AL+hErEfuyuS1i1JvizAUcT5M84haNzuKm0R0OIrYVGoa3AANF61eejBSFFfa+mih3D43h6QqaVyFrM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tcZiNO65LjLxzAmd0usB19pnEJvLXoJ1zRN1PsmBSV85NqxUA
	hK1Jhapc7ZIOtUO0TVwPKJ+2nlgXbON4UJ6WtuVZIoy3VmNxdiM06vOqzaD7/eQd2Rx9Yyc+npZ
	vkbcatNY=
X-Gm-Gg: AZFdTZcfq96eY9dXJCURNyeaVQPuj1Sa3UIja/RNFeTBbFOhDXeDDEA7xFNby4LG/dA
	vBU5lnqm7dMZfLgYy84pTGxCOSfjx/B7XQFrT1QFojtsDwUOyQxfoUDh87kZnB3kJ69ldEKS3b3
	qHvteGYF9e/DUVl6nYExbRarVHSqedfqpPEnUuh3MTL3b3w4n+UdlcoJtfybo84n0ChCc0tyUL3
	MJTjUo9wE2DZ2DDZSUZpVs7puiNZFz/l+Z4VA1D8HpKonYJgwLK9fAIDeOAeUljOpxBq0utEYNS
	Nkr6itsYri7xPzKommVnhDvyYHQvv9Xzx8HvWMYquc7+/Cs29h5eG9ZMADj/GoFSvKgWjFXlvHi
	f7l6mPG+0xoBMsM4bhjInlS4x+t9mZwOI0ZY8c5vQtYasLmIAGd6R9XS74QjleWu5rMB55Uv766
	835mZJs/TlB4m/fPuj3b/fYb7GtZkh/Hg3y75eXbHjuFMOhklVBRndJMh4wI8T9AXrdqu6zqOut
	Ap7vhKCG4LOB6gUx1SS/KuyUUDp4A6BD4UvNf4dj2hpBKq/jvTZSuSV0+QXM8IASpSozumAi6+T
	ccW0PGIMDU5+gjf9/NzEF2sla5wrGVMrh7dVLymYB1uHPAvmhve04etpNHA=
X-Received: by 2002:a05:600c:310f:b0:4bb:5de1:e90f with SMTP id 5b1f17b1804b1-4bc368b27afmr11343625e9.31.1797070540606;
        Sat, 12 Dec 2026 02:15:40 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a178sm11643939f8f.22.2026.12.12.02.15.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:15:40 -0800 (PST)
Message-ID: <b4bff8f3-143d-428c-9265-0acd6b6b8895@blackwall.org>
Date: Sat, 12 Dec 2026 12:15:39 +0200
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
Subject: Re: [PATCH net-next] netkit: Add software tx timestamping
Content-Language: en-US, bg
To: Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org,
 willemb@google.com
Cc: Daniel Borkmann <daniel@iogearbox.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 bpf@vger.kernel.org
References: <20261212085133.146378-1-jiayuan.chen@linux.dev>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261212085133.146378-1-jiayuan.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/2026 10:51, Jiayuan Chen wrote:
> veth calls skb_tx_timestamp() in its xmit, netkit does not. A socket in
> a netkit pod that asks for SOF_TIMESTAMPING_TX_SOFTWARE gets no
> SCM_TSTAMP_SND for traffic that stays on the node, e.g. pod to pod, as
> no other driver xmit is on that path. Same for the SND callback of BPF
> tx timestamping. Traffic redirected to a NIC still gets one from the
> NIC driver, since skb->sk survives the redirect.
> 
> Do the same as veth: call skb_tx_timestamp() in netkit_xmit() before
> the BPF program runs, and report the capability via ethtool. Traffic
> redirected to a NIC now gets two reports, one per device, same as veth
> with a tc redirect.
> 
> Doing it only for NETKIT_PASS was considered too, to get one report per
> packet, but a redirect with BPF_F_INGRESS would still get none then.
> 
> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
> ---
>   drivers/net/netkit.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/net/netkit.c b/drivers/net/netkit.c
> index 82e608e733d9..f076ab63c82c 100644
> --- a/drivers/net/netkit.c
> +++ b/drivers/net/netkit.c
> @@ -106,6 +106,7 @@ static netdev_tx_t netkit_xmit(struct sk_buff *skb, struct net_device *dev)
>   		     !pskb_may_pull(skb, ETH_HLEN) ||
>   		     skb_orphan_frags(skb, GFP_ATOMIC)))
>   		goto drop;
> +	skb_tx_timestamp(skb);
>   	netkit_prep_forward(skb, !net_eq(dev_net(dev), dev_net(peer)),
>   			    nk->scrub);
>   	eth_skb_pkt_type(skb, peer);
> @@ -353,6 +354,7 @@ static void netkit_get_drvinfo(struct net_device *dev,
>   
>   static const struct ethtool_ops netkit_ethtool_ops = {
>   	.get_drvinfo		= netkit_get_drvinfo,
> +	.get_ts_info		= ethtool_op_get_ts_info,
>   };
>   
>   static int netkit_queue_create(struct net_device *dev,

Do you have a concrete workload in mind with this or actual need for it?
Note that skb_tx_timestamp() is not free, especially if CONFIG_NETWORK_PHY_TIMESTAMPING=y.
But let's first establish for what purpose do you need it and also why measuring via ebpf
wouldn't work for it.



