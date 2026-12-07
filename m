Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653333;
	b=4RSBcvccIrTMdhAJs1r6w4Hozht9PABB1t3YoCOk2Hd7leXiTyQlJMNFOZajui+F+lzO
	 dggTByqsbTuzKIeJ/3+nECPMXRE0ZGJ9HOXmGpzd3RkG0xXZur3daWKSiQTca/Ijb3AHZ
	 QGxzU1c6XOn/iRSRVw3ir77s6tc+e8dfZ0gZpwLnsz2QLH+iK+RwirFJQxaE1vM/QOfyy
	 RO7QXmDr8xSWQ2MyIYoOPqLKCmGGoZjvk77+gPvOzsfnwnua4+qaLICgAweH+yadZHBEs
	 F/C0KJ5/Oh5Yz8ixoxRMiGmanOtSjmImVXQQxauUZB5TUcd5HnZm6GDoyu/2sXkVqdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653333;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=gDipj6OJ5EiwTbL6Bc+GS3CdN3o/z9RU5SrDwC6TVCs=;
	b=FTqGYpROs/l7WYW/FfSHX+MAWF+jRAJMW5T5htfmoI7VA5k1JqQigGfg0Hq8Z8wXHxpw
	 kCDYVidiEzU4w6tIxek7iA3djPdpdE2Kaid12xmAyzSvpw3F/WtwkG9m6sg93nyxCtL6I
	 3DoOX4YWLPq6Ti17afvzHsKVWjFGw+x11xq4Yx7dfiRb1aDtA8xkCxn+4HA9oo1qZRt/3
	 ZaqQC5BQKqkn2bmp9Kanjrf93q5EMbguR/+RCTNITqiRWdv1gXaXAqad5pRQ8g1OSTkQm
	 FHKjB5mv38L3f2JbtcbqqIM8u7ey2e4bGInxVBs6Wdydo8fn5BbWQN9GE1e6f6gLpPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cZKPb1Ir;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Y+lwUHtr;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC7B606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 14:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC7B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cZKPb1Ir;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Y+lwUHtr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796653331;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gDipj6OJ5EiwTbL6Bc+GS3CdN3o/z9RU5SrDwC6TVCs=;
	b=cZKPb1Ir7JwRY91X3LXIdAqYrQkJZWAJ/vayWa9Pp9Y4RKteQ4rEinA/uZZGuiwv4cMaeI
	gpJIg1mnxKCMBJ5mU1k+/Wex2Hlf+vHWDQ5e5Dns6UEnttl3086mcYDmWpPuA49fNE2l+7
	vWXwP9H4TNsye1Wb3DmO74/9pROpqFo=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-6-exYMZfIYMMClBeoSQ_yYGA-1; Mon, 7 Dec 2026 14:22:09 +0000
X-MC-Unique: exYMZfIYMMClBeoSQ_yYGA-1
X-Mimecast-MFC-AGG-ID: exYMZfIYMMClBeoSQ_yYGA_1796653328
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-490c1867460so1790177f8f.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 06:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796653328; x=1797258128; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gDipj6OJ5EiwTbL6Bc+GS3CdN3o/z9RU5SrDwC6TVCs=;
        b=Y+lwUHtrHA9eSNcjnH+jAxyhuasRf6SyhytkbmKXPim831USjJ8+yMsV3JrJy5Ij7T
         +zZNycLcqempW8w1LQBb88ebB1I6A78YM0u9TkzsNJvLHnZjsbN9f5cc6AEqBU5Vaz8G
         +IoNe2iDj+5Z6xwfUjqDdiLm8MTLY0agLdIUr32difxAHM/Qj4LmgJq2RXTgI8WKkIQZ
         av0XtclRUZXFjgIiEd7GJh49zjYszg1nKVS/EmMMWXOauFZIh+vclu7Dg6of2JCpGD5S
         ACuosp6GhLaztbbrGj9rivG1GEbtIeToBlCVTqTGBrwjCKhO/Jlmz+1Xs1r6l/2dlobP
         iM9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653328; x=1797258128;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gDipj6OJ5EiwTbL6Bc+GS3CdN3o/z9RU5SrDwC6TVCs=;
        b=kXZ5Lz0ngLymMtqFBCnQ0qmnzJLo5ahuT2bqrM4M73Ff8A1Wu6OZie3DML00JQjWbP
         7wUJAWTp9z/6EO8ymAAo3GUVLKf+Qd15yTtsng02EW9YZw/er8iWcmfKVJf/9AYlz3vI
         0xzd86vuLFXQAhMs5I/9STvNERvaokEb4kZBUxUaPiteDCJuiQMTTrNHE3emk0bX16iH
         NAGvitqU4gOIufs1x23l5M6rH8zU+18WlO3PHRVNDo/Nms34P6+xoKKhjmPdTyEDl1TG
         0LTZdxejx9wKl0eYq5INa83h39OVbrz+lYElvF/W6D5tj0Lt6Bpbb/1NHcFNC8RJuwae
         PY/g==
X-Gm-Message-State: AB4q+uFvpvzw7rLXTONZFYZCAiwE+YkCG3k8j3j3WnCD8k3rolsi3oTs
	ttUjmklBMFLdVPhlLjvYlCoNDY63vWTVQcbmv5r9AENvmcDQiYgeQPeQumxfECzfgQ6vkZJNvAK
	mBMuI1WvnXF35jzQIGmFhuiIgheFf7grMPxwDMkKC0hmBHrKyIO/SZ8JKvg==
X-Gm-Gg: AZFdTZc2uPtex+D+hHPBpxI5nKBPLtRxcAxGglbR5JaLuYrKdVTrjTiJQKYd1GrDMiH
	pbUaZogjcZBgDM593kbW/SLu8WqJDub+jYfckDpV0+h9NiyW3PFbmSlBJVfO4wjNygvlWIy3ePC
	rLvJ23VY8QV/xBYwZ42WxgDK8YRto0QVgWLXV4bGxr/9K5J1lDpwrRK547Ekegw8wYwHufcLHoj
	TdaXnck6Q64K6umAW6VYQ6mHUyT3HqhJwbF/wAqaGYpd1s9MT7/Q5Trf9Dr1TNt6b+6n1gXqLNe
	lp3+0+JrrygvqCCZ8hDru0X768V8P3CB8zcmsHMyBmgXUmoTd6DE8sJKHAX7VHCGCCs+nFIfHRd
	X803kC32A6tZ+pPSwy5HmfvdCivrWocHGBk+qcpJJY9rcAQboC44LWqokm2N3xkfn1bzCL4EDLD
	aM9b+Bhqy+2UDKJ9/SC+qbK0+qaLEk2osNKxpl7NLzet8=
X-Received: by 2002:a05:6000:2282:b0:4a6:7781:b064 with SMTP id ffacd0b85a97d-4d1ea3be884mr23713560f8f.31.1796653328216;
        Mon, 07 Dec 2026 06:22:08 -0800 (PST)
X-Received: by 2002:a05:6000:2282:b0:4a6:7781:b064 with SMTP id ffacd0b85a97d-4d1ea3be884mr23713505f8f.31.1796653327757;
        Mon, 07 Dec 2026 06:22:07 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm25416446f8f.51.2026.12.07.06.22.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 06:22:07 -0800 (PST)
Message-ID: <103c2665-a145-4a5a-b742-605aed352cdb@redhat.com>
Date: Mon, 7 Dec 2026 15:22:06 +0100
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
Subject: Re: [PATCH v1] net: amt: store tunnel->key before adding tunnel to
 tunnel_list
To: Binbin Deng <18983559317@163.com>, ap420073@gmail.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130085814.152931-1-18983559317@163.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261130085814.152931-1-18983559317@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/30/26 09:58, Binbin Deng wrote:
> amt_request_handler() publishes a newly created tunnel with
> list_add_tail_rcu(&tunnel->list, &amt->tunnel_list) and only afterwards
> stores tunnel->key = amt->key.
> 
> The lockless lookup at the top of the same function walks
> amt->tunnel_list without holding amt->lock, so a concurrent Request
> from the same source address can find the just-published tunnel, jump
> to the send label and read tunnel->key through siphash_3u32() while the
> creating CPU is still storing it. The Membership Query response is then
> MACed with a partially stored (e.g. all zero) key, and the plain
> 16-byte store races the lockless 8-byte load.
> 
> BUG: KCSAN: data-race in amt_rcv / siphash_3u32
> write to 0xffff888102618098 of 16 bytes by interrupt on cpu 0:
>   amt_rcv+0x2218/0x3ca0
>   udp_queue_rcv_one_skb+0x48c/0x640
>   udp_queue_rcv_skb+0x112/0x4e0
>   udp_rcv+0x900/0x1020
>   ip_protocol_deliver_rcu+0x104/0x220
>   ip_local_deliver+0xad/0x1c0
>   ip_rcv+0x1aa/0x1d0
>   __netif_receive_skb+0x19/0xa0
> read to 0xffff8881026270a0 of 8 bytes by interrupt on cpu 1:
>   siphash_3u32+0x24/0x220
>   amt_rcv+0x1812/0x3c90
>   udp_queue_rcv_one_skb+0x48c/0x640
>   udp_rcv+0x900/0x1020 ...
> 
> Trigger environment: x86_64 QEMU/KVM guest, -smp 4, kernel built with
> CONFIG_KCSAN=y. An AMT relay (amt0, mode relay, local 10.1.0.1, UDP
> port 2268) with a veth uplink, and two sender threads on different CPUs
> emitting 8-byte AMT Request datagrams (type 3) to UDP port 2268 while
> rotating through the same set of source addresses, so that the request
> creating a new tunnel always races concurrent requests matching it.
> 
> Fix by storing tunnel->key before the RCU publication.
> 
> Fixes: cbc21dc1cfe9 ("amt: add data plane of amt interface")
> Signed-off-by: Binbin Deng <18983559317@163.com>
Patch does not apply. Please rebase and repost. Also this is net-next
material at this point of the cycle.

/P
