Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559410;
	b=z7uOt8bAgHrnw4p1vex3N/3Ps+z9T9WlIddTbAWjqxaiGQQPJyvmPf4GQwFwbVIt6Pab
	 Dx40VCvMGTQC2nVZRIpC9BGFUf0shKBtS46j35j4C4razlMTuzGFgBEb8QdTG11ZP5b4r
	 PX5YuYLJU4q24ir7i6rcNKscKEhjcJnAX30d8rg7FfbFBdVM6iPxYuIJuxmGKS5CQjJlh
	 tLuDix7cp/hKBpUKMGLQxv1bz1IMqIloYdYDFVxd4wReDvZAi8QRjdKrj/EjAfoKU4dTj
	 Gf2/oXemn77AEvXXZfDNxNjg8Ou6xxgc1ofC3sUlJjsnFLIdz+3dzilrgWnChihVjyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6451tDhY+0vY4tbYCgQwMeQeC/pZvEz/9E70ShxebUg=;
	b=KSyy+jrqTuljqe5DOUjEQdaUYD+Hn9/gDtX1Q+jdkKihPx4XDlIsmgAcwYeP9CfHyqiE
	 8K2inIg4hoNIkv9jtE0XUymqGGIXtkFqVV7f3peRJHWzVXmSaICyJ7/jWF4wpm4LYSdTy
	 r5TMU+hr7CDZ10pSO0U7JXOi+m1UOs/cuL59Ry5sYpa1WxfD7o73Xc6oSDRHk88DH9XB9
	 cFGJ+DfJsXPzDpN3nQdkL2PO/8dwlM8I2oMnjGSjK4ixN9oywSVZ/shGnHB3yGcmmChiS
	 4JlpJ1t9dAroSDumhC1B1INFjzGPJurovHFavvU8BYDVFNWqm4LSaOZmZUWlMYv8/zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=K5Ol5kZZ;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5175606A686
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 15:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5175606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=K5Ol5kZZ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso5814288f8f.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 07:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798559408; x=1799164208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6451tDhY+0vY4tbYCgQwMeQeC/pZvEz/9E70ShxebUg=;
        b=K5Ol5kZZViqoCiWsd8J6iAXcGeEYGu4XFtJfGhxhvkf1QGim76SY/X05/KpqbhSasY
         RLYDn9DVGsJf8VUcC+8iMNWP5Ru+QTn/kj+XVxzHylJq0gPS3vcOiHalj49v+v9GJvZX
         RZUJNjKQVl5xSGAlFriXUcKj6DdaTpUAF/ZforCHYMKRZJjnQ47gvIUnmDB2bAZyMDN8
         ML7oAkqKfuLeXw6/rkjknEF3sTUSaa7tuPF9/8gZ1lNR5KGx0By2+8nFKjGVuKMa78tX
         KZl590nApilrkIO1kAt7bnY6bw0SPaVm2OK7TIXxjGEXzngout2Svx7jLU/ftOo2JZnZ
         CkQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559408; x=1799164208;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6451tDhY+0vY4tbYCgQwMeQeC/pZvEz/9E70ShxebUg=;
        b=PpT2DMuLDhECjv/SQBU9+FwjXUyXfJUWQ6E34YsC3HsnDNBc4STaMVGc8XB497qwR1
         yNL+lmCpYZPOpLlPDp6FO2cPjnq90eAQuCRnuKHFNG8QpLSxoVeod1sRvm+uw7FP8fQz
         UnMQYBlibJ36E1cO03OyARfEsIlJX82pSLFPg84i9pdByDf6mSYNJmMkUznFox69cuyR
         sSlmGwjD16xljZioYkyXRWic6tNNJhjEjGVmZvXTUcXD6IHs7TYsEpWZnRbx5UHRpSf0
         Q0QvPWiNddFxMvySi59ppdfpMwtag1Uw3gHkhNIisVgo1G4T1C5pROCymE0VZy3k3U3u
         Ihpg==
X-Forwarded-Encrypted: i=1; AL+hErGbbukCr/0Mr2XFXDcJ27/ecg/wtR0jR7/lR1rG0NpifFbcd0gImBj5nwNx+VN/MfEpDTCD32Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7XTf6ftTMQq8EjZy6sZv5wO55mAyX6MQlWRX7YXldhbwltXRt
	9qG8isvNtcw5Cxcbmxf2y6kC5H4xAxSUPiOc7rR2wOIYFujX+PVWv4Tmq0pTD8ozo9Q=
X-Gm-Gg: AZFdTZeKnU2o3LgsM6QmaMvWyMtuxTW34LU4VwZtpzwf5Y/gxC/Zo3BdDL3gveUL50H
	McwBzFbOjawj/t1fEohA0vj43y6zPXYWuFzh4qFhqcMBy4UzQ0NEzuF9xIAE1POjvR09BrI8RB6
	cPYLj3Du9GbtkvBnNZKJBDrvycyr7M1iD/mm3qwCQNTc0D6Bj+s2XAJNU2Slc80+yAIFw+Nc7Jq
	JW2tFBJdc3hoGV1SizAgi9sKDV6jpaZ1ySAyysJ61WC81RLZ2isi13rkhD72aZCL+TFp5I7Uey7
	YI7jeQwuLFqyRPaZW/kZt92oLZMhRVTq8xFwwUI+Z9dC+VykIjb3b2YGu+/F++eghy14Il8HxBV
	T2xuJA33SaBcFULHSqOuYcMz/RUsYZfOIqie1nOf5ttaSfsaxw7B8UWg+kj3kDEvqxOeiarOWyl
	M+z/LwppYcrgkKgKuphUVEwXBAjSknhCSUCeB884bBk8Z5ydTzv31msVzhWIHSiL9izworHmxyY
	jFtRNf/6bNLJXFHKndF4Z+3SaMq4SsClXVAOEPsVoSOhSLx0p5LcdkiwZmpPAe0ccPzgB7psVFT
	lUxPF54LcTCFUIpwdKx3Y+SihbYN3c9bwxJ/Dp2bvMIFK45AXJd2F8QD
X-Received: by 2002:adf:e70b:0:b0:4ef:dfb5:d64a with SMTP id ffacd0b85a97d-4f00def0886mr29798371f8f.43.1798559408244;
        Tue, 29 Dec 2026 07:50:08 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm66708490f8f.57.2026.12.29.07.50.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 07:50:07 -0800 (PST)
Message-ID: <6019f86c-0e05-4bb9-9e02-0c8b41e5e933@blackwall.org>
Date: Tue, 29 Dec 2026 17:50:06 +0200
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
Subject: Re: [PATCH net v2] net/sched: act_mirred: add an Ethernet header for
 Ethernet devices
From: Nikolay Aleksandrov <razor@blackwall.org>
To: Minjun Choi <sbfmt06@gmail.com>, Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>
Cc: Ido Schimmel <idosch@nvidia.com>, Jay Vosburgh <jv@jvosburgh.net>,
 Hangbin Liu <hangbin.liu@linux.dev>,
 Shmulik Ladkani <shmulik.ladkani@gmail.com>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 bridge@lists.linux.dev, bpf@vger.kernel.org, stable@vger.kernel.org
References: <20261229140106.657-1-sbfmt06@gmail.com>
 <36ff76fb-69af-436c-b0a8-40ef190c60f5@blackwall.org>
Content-Language: en-US
In-Reply-To: <36ff76fb-69af-436c-b0a8-40ef190c60f5@blackwall.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 17:18, Nikolay Aleksandrov wrote:
> On 12/29/26 16:01, Minjun Choi wrote:
>> act_mirred can redirect packets from a device without link layer header,
>> for example an ip6gre tunnel, to the ingress of an Ethernet device. The
>> MAC header offset is then the start of the payload. The receive handlers
>> of the Ethernet device take the payload for the Ethernet header, and don't
>> check that it is long enough. Two of them write to it:
>>
>>  - The ebtables targets snat, dnat and redirect, if the device is a bridge
>>    port.
>>  - bond_handle_frame(), if the device belongs to a balance-alb bond that is
>>    a bridge port.
>>
>> With a payload of a few bytes that ends at skb->end, a part of the MAC
>> address is written to struct skb_shared_info. It can overwrite nr_frags,
>> and skb_release_data() then releases whatever is in frags[], which is not
>> initialized:
>>
>>   BUG: kernel NULL pointer dereference, address: 0000000000000008
>>   RIP: 0010:skb_release_data+0xc8/0x200
>>    consume_skb
>>    dummy_xmit
>>    dev_hard_start_xmit
>>    __dev_queue_xmit
>>    br_dev_queue_push_xmit
>>    br_forward_finish
>>    __br_forward
>>    br_flood
>>    br_handle_frame_finish
>>    br_handle_frame
>>    __netif_receive_skb_core
>>    netif_receive_skb
>>    tcf_mirred_to_dev
>>   Kernel panic - not syncing: Fatal exception in interrupt
>>
>> An unprivileged user can do this in a user and network namespace.
>>
>> Add an Ethernet header with zero addresses and the protocol of the packet
>> in this case. The bridge then drops the packet, because zero is not a valid
>> source address.
>>
>> Dropping these packets in act_mirred would break setups that work today:
>> if an L3 tunnel is redirected to the ingress of a dummy device, the packets
>> reach the IP stack.
>>
>> The bug was found, and this fix and changelog were written, with the help
>> of an AI assistant (Claude). It was tested in QEMU on x86-64, with KASAN
>> and with PREEMPT_RT: the reproducers for the bridge and for bonding do not
>> crash the kernel anymore. Ping still works between bridge ports with a
>> redirect to one of them, and from an L3 tunnel that is redirected to a
>> dummy device, with and without a macvlan on it.
>>
>> Fixes: 53592b364001 ("net/sched: act_mirred: Implement ingress actions")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
>> ---
>> v2:
>>  - Fix this in act_mirred instead of the bridge, so that all receive handlers
>>    are covered (Nikolay Aleksandrov)
> 
> I did NOT propose this! Stop trying to fix something you and your bot clearly don't understand.
> Also this only papers over an instance of the real problem, it can still be triggered.
> Perhaps one way is through rx handler registration and the registrar can request packets
> to always have ethernet header before the handler is called, but that adds a check in the fast-path
> and deals only with rx_handler users, there surely are others.
> Also mirred has egress which needs to be audited, I'm pretty sure the same problems will exist there.

What I was trying to say is that it would be good if more people are included in the discussion, there could
be a better solution that doesn't require the fast-path to pay that check or alternatively we
might end up with the scattered checks in each separate driver if we can't come up with anything better.
So I'd stop generating patches about it until some consensus is reached.

 
