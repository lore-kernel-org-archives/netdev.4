Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739202;
	b=mvFW7S65LBzEY4hrl18bfN7mt9Wv+DNNWs1x7NhEx4oWQgC0KfZIroYMWxC2+3xnlQcR
	 8T9I+xMPLnW0PE04WcgMIf6IMExEKd/C2xYa7xEyGzALHB5vskCPpF3yGSlTzFaO+DQO4
	 jjqRh0Ps9xtLGEZgtsS/mua41kWuNRSNHPXmD766RWbD/lSMmp0XVN3hkH/2oyJbry6Mi
	 4aKA1xL/UcsJYHli65gyAaQBftRI3akmshLDkyhq8LXxoxYH0uKe/QIMSYDaFd782s67o
	 CGWN8lAlXK23YZRR7/p9nB3of/j72GBMD094W0dde0zPh0xUHoG3c1CAgppdVdMTiPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EMPjvkxmPNg5nUXebjQQ/pOVltu43f1VY0MISjBujvw=;
	b=c8eksKJkKsA476c4WT/jYXAIZoAYclvIDG/AurYjHcYyt+XWFwYlsx8FmfIZ6/r8ENHW
	 5sNeYedSIcD/yZxjiJ4RB79gTe73RZ7eWTE1oIse3IP4jR7eQcUirbAZA3XoHFHQQUU6V
	 kWy4QNPsy1Yb+816FSms7UD9tfZnN/pvNI0y6VwszLb0JNN7jR+udTPDGvjnSVO/9aMUq
	 uAWWRxLaSP+KjxQALxErJBob3LqZJ2tnKvSMOS/LQx5P2B87EENFr3w2XRctaSp1qbRB1
	 4coBcG2yxC9xFOzLJ9GtQwHt9vDMadnqR8tLDSmsvlW+Yp8aQgx8hW7FFDi9xcVPzDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ib68i52v;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D06C606A685
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 17:46:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D06C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ib68i52v
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so67756765e9.2
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739200; x=1799344000; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EMPjvkxmPNg5nUXebjQQ/pOVltu43f1VY0MISjBujvw=;
        b=Ib68i52vyr4abuAfCfZHSujb7txwwhmJg+ibn1eNgs/MIbO7C56TOD/O0QFRuPrEgc
         u6sIa+IUeLPwabg0X/TFptlXWppzPSJXSfUkXWLHx2n1fP5ogmuqv92SRNeRs3ogigcR
         Q8PYZxbJ+EtwfTVnwdJuhO/EoP8DtNql4mrdAKiaH0Qaf5Hyqx5ouMDjSqvnSEMiQkYA
         pZelK3EuwECvTBRGqbllNtaXSd5n0jogVPENczDvTSJUwlJwaSN1nBriXY/JpULiucd7
         rK00x4Ny2ywTdiCrmw3rtZhujhaycppQUqNO9gRAR3rAnOkLPjvF87TV4kLBIavOFNXR
         zJ7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739200; x=1799344000;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EMPjvkxmPNg5nUXebjQQ/pOVltu43f1VY0MISjBujvw=;
        b=YQMP5zrogH5S4gD3uuMLp1Imty1H2SPg6yV1TIXYHJShViuEKX6RXt4FqVAIJmiENc
         MGLGodaOHMOG2joEgiOZO1DLJSF/V/weoqiFxgBEL5IysoldiD0T1waUVxowUZ3SWN95
         TCUa3OB4AfwDU26Mn5Bcyb3rZUj1SPWGcP155sE+LCxyVNl6n4id3m96UWMjokd9HVkS
         EFcqJ10mVTHkliQxXRBzd2mFM8lzqvrVz0FR0XX+rcWmWfjVlns2lHe8RLpSaiV/pDHY
         yDL4hU9ihMi9p5MLmMJfAMuhnidEuHghhfdUd0MW0mQSInFgTTyRxu7cf3/u+qtimMfB
         wbHA==
X-Forwarded-Encrypted: i=1; AL+hErHyZ9HyZU7c5mDDeIXhIRTkaUuCeh/86CgW7cB2EHZuEEg6y9TtnjbkpHu6/gjBzDtNXYA3M0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEH3CVp6vKrbtHtGmu4xxnhH8D6ryxDHHYF+84/VyP5dDHiogIf
	mqdJS3YVYOJVednXY1BZVT2COqMLXKG10cKCz6wpE6MaZ5Cy1xm6V70Q
X-Gm-Gg: AZFdTZfR2jw/5OsZ0yqw7620+Cv8cnxbJ5STjnj4rtA8Qdmjye/ARYJBODOGgduKiSk
	LOEVW77FFqK+eJtiTKoj8d0ZvsBn8GjXorOSIBYuOTiywzVtGcoE+7QaZsdxOfT44JpK1V/sZ/m
	VcHHPaMTx00i1KAvxxoRuIKvXwucPa+Zqr8y43DMX0nO2vnMwzAFIGYqm21+B2RmOtSNm8iD+yt
	JYD/4NshnnE1NpBmk1C62g0+23bhaF0DTHWUGQqvMA+OxNkDTgavCnLmpKB44kgalMfgfQsbOta
	avYjYEjOQAgqhg9GblVfk48gvgcauGteusgEfK1kyqq2285PxvxOrIZXwtmQso6ncZijlrRjkEV
	9095CsHlNhsOqkG/+j+aCd47qjnCO2RkdhEh3xrNcsn0nbM6i/s0x4jISp2xoFC58lYLhaFVGyE
	11jyjt6GgJyrpAdGD4TDNEImNuOIipaZmFQw32IUohrNRONEXpTLbvklEmlxcloYxf3x/Cd9ssa
	XJDkolSXtIVVlRfEZr/40ieC879XAYo4pD3HrkcUgpLMVs433ZbCix+yyNOnPFrdWQyUb2v3Dsh
	prhF4Rm62jJKqvzLC7h3vzOVw3sYJISka5M/lHQBtim4v2YgZxPSycLJUVpDBMPrHiHdbGyz/g2
	U8KLqgA==
X-Received: by 2002:a05:600c:1d01:b0:4bc:39de:955 with SMTP id 5b1f17b1804b1-4bdcf8d6685mr494757745e9.23.1798739200338;
        Thu, 31 Dec 2026 09:46:40 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm73469932f8f.21.2026.12.31.09.46.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 09:46:40 -0800 (PST)
Message-ID: <c7506ae2-85fd-48a0-beb6-528065850fc3@gmail.com>
Date: Thu, 31 Dec 2026 20:46:37 +0300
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
Subject: Re: [PATCH net v2 1/2] virtio_net: do not count XDP queues without
 VIRTIO_NET_F_MQ
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Stanislav Fomichev
 <sdf@fomichev.me>, Andrew Melnychenko <andrew@daynix.com>,
 netdev@vger.kernel.org, virtualization@lists.linux.dev, bpf@vger.kernel.org,
 Dust Li <dust.li@linux.alibaba.com>
References: <20261229175058.577998-1-omermetekaya0@gmail.com>
 <20261229175058.577998-2-omermetekaya0@gmail.com>
 <OS3PR01MB1025123589AF82B6503B4D6E9E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <OS3PR01MB1025123589AF82B6503B4D6E9E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/31/26 18:30, Jiaming Fan wrote:
>> A device can offer VIRTIO_NET_F_RSS and several queue pairs without
>> VIRTIO_NET_F_MQ. virtnet_set_queues() then returns 0 without changing
>> curr_queue_pairs, but virtnet_xdp_set() still sets xdp_queue_pairs.
>>
>> is_xdp_raw_buffer_queue() then takes regular send queues for XDP queues.
>> They are not cleaned from the RX NAPI and stall: attaching XDP and sending
>> regular traffic triggers the netdev watchdog on queue 0. The next patch
>> selects the XDP send queue by xdp_queue_pairs and would then also skip the
>> tx lock or index sq[] out of bounds.
>>
>> Share the regular queues if the number of queues cannot be changed.
>>
>> Pointed out by Jiaming Fan and Sashiko in review. 
> 
> hmmm... What I mean is, that virtnet_set_queues() finds there is no MQ, does nothing, but returns 0.
> 
> Maybe this is the root cause, right ?
> 
Right, the root cause is in virtnet_set_queues(), I can reproduce
the ethtool -L problem too: it returns 0, but only 2 queue pairs are used.
> Why don't we fix it there?
> 
> And even v2 applied, on a mq=off,rss=on, ethtool -L has the same problem
> 
> eg.
> - ethtool -L eth0 combined 8 // succeeds
> - ethtool -l eth0 // combined is still 2
> 

will send v3, thanks.

>> Reproduced in QEMU with
>> mq=off,rss=on, 8 queue pairs and 2 CPUs under XDP_TX, XDP_REDIRECT and
>> regular TX load: the watchdog fires without this patch and stays quiet
>> with it.
>>
>> Fixes: c7114b1249fa ("drivers/net/virtio_net: Added basic RSS support.")
>> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
>> ---
>> New in v2.
>>
>>  drivers/net/virtio_net.c |   10 +++++++---
>>  1 file changed, 7 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
>> index 5eef2c3159..8c805c1f3f 100644
>> --- a/drivers/net/virtio_net.c
>> +++ b/drivers/net/virtio_net.c
>> @@ -6110,7 +6110,7 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
>>  	unsigned int max_sz = PAGE_SIZE - room - ETH_HLEN;
>>  	struct virtnet_info *vi = netdev_priv(dev);
>>  	struct bpf_prog *old_prog;
>> -	u16 xdp_qp = 0, curr_qp;
>> +	u16 xdp_qp = 0, curr_qp, max_qp;
>>  	int i, err;
>>  
>>  	if (!virtio_has_feature(vi->vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS)
>> @@ -6140,10 +6140,14 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
>>  	if (prog)
>>  		xdp_qp = nr_cpu_ids;
>>  
>> +	/* virtnet_set_queues() cannot add queues without VIRTIO_NET_F_MQ */
>> +	max_qp = virtio_has_feature(vi->vdev, VIRTIO_NET_F_MQ) ?
>> +		 vi->max_queue_pairs : curr_qp;
>> +
>>  	/* XDP requires extra queues for XDP_TX */
>> -	if (curr_qp + xdp_qp > vi->max_queue_pairs) {
>> +	if (curr_qp + xdp_qp > max_qp) {
>>  		netdev_warn_once(dev, "XDP request %i queues but max is %i. XDP_TX and XDP_REDIRECT will operate in a slower locked tx mode.\n",
>> -				 curr_qp + xdp_qp, vi->max_queue_pairs);
>> +				 curr_qp + xdp_qp, max_qp);
>>  		xdp_qp = 0;
>>  	}
>>  
>> -- 
>> 2.43.0
>>

