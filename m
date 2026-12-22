Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951493;
	b=B7vG3QBPKK1r5czOzrNAazK/b1OWhODyrIsJDVALCqFGeUKMLZ7uytgs2gmYVLYwmFxe
	 /otmRgoTZ/EFR9K6qQ8zyvr1YOfbUDjb5Eyx/krqIHzAbdcw0RYLJ819FBGLCysDqTToZ
	 619feJcaoR4ga014mF4PzAufWtJx3fscDaD4pTXqTvToR8N8xSGs1JrM0JeWfgT4TSywo
	 CgGd5a2ZVXpoUjGB9NTDO5CQKwC+uSFLfGGAIv0g6ZHQlTUAt17w+ClA/acbsIjrZd5jC
	 YSbFr1nZ9Jtfi1fIdgMqkynRN7HgbHxq61GX58OlUat/CgY8H2hkGUk0tFYSVAMMP8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951493;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=hM38Aga6MKyxy4dc7GV3MynO4O2vElL5rq0VzT8VDQ0=;
	b=Iine76RRTMdZx3kPSI2s5eUCl98u71SVA5u/E/TdzcFczpBk3a7zUqvTH7750xA4JkX1
	 LTQ8XcBsW6J2iK/5UF2fMdfyuDQwm5SQIu3nmd0SKsq5R+KHmU16PC104yE8D2YHaCGnB
	 7jDNn12elfYa2yKyGSFV4JFlWSObOLjDc4q3JGegkFPMQJb4+ITKcisWEHkoyi9ed8w1P
	 Udu1bildV0ucg5fxDMbozeDqr8AUb0RpMZgztnCbYTiwuEeSQTUKvD45++CVW8ezzuvET
	 EETP04IA/RZIG4skDjCnxAxDszsd4VGIc7JEK5omb+s6kkgOdMiKflz6eslObuw3ADA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nnq8mKbx;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=h4jaQLZa;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD047606A337
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 14:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD047606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nnq8mKbx;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=h4jaQLZa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797951491;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hM38Aga6MKyxy4dc7GV3MynO4O2vElL5rq0VzT8VDQ0=;
	b=Nnq8mKbxmdAJOSicVDP6NDX0cFI/hXgloilWbuMgfrJ7RgMI+IrI2OoNj2gyrxogxXse5G
	vBxlFJ95S6aNsakj6OQUTzxywKMJ+NH1dxS3SzCtEKePTISdDeOKqkAjVHrT8dWsCCUk4z
	faSFPZl+B/pAJBXYLRJZxEtWnonYwj4=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-639-boUFrNIQNuSM1-ox871JTQ-1; Tue, 22 Dec 2026 14:58:08 +0000
X-MC-Unique: boUFrNIQNuSM1-ox871JTQ-1
X-Mimecast-MFC-AGG-ID: boUFrNIQNuSM1-ox871JTQ_1797951484
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4eb608d72e0so543424f8f.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 06:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797951484; x=1798556284; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hM38Aga6MKyxy4dc7GV3MynO4O2vElL5rq0VzT8VDQ0=;
        b=h4jaQLZaOhOvViwBLxa4ON2MEHgZ3oEg9telDK44khf8YwHhyFbnzxpoyjn3zKNxxg
         CH5Sepo/Kr7RwBTWENnmDOp9WZnL1RofW7l1KowcTJhgQEJJfYlSbQ6trfQWvDk5E7Lh
         7Nv6uuWStKQip+ww43pX5c5Q+Pe9viIES3EC8Lwq7aVWeeSRhaPUQnP9Fug6XZaC5hUQ
         qE4l6jhghcIkK7/SEd/htmU71ADXMl+XIeMOqFpwVAekHRLLCAaHFT1YJKqll8lDbId0
         ZCUnhc+DejbuBW41r+e/RpBIq0fgJMd0x4YtFExRmAbNJm+Ou3RpsYntmfLqRpkpiDwA
         ZxWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951484; x=1798556284;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hM38Aga6MKyxy4dc7GV3MynO4O2vElL5rq0VzT8VDQ0=;
        b=sMkQMEy87l1e/J7Vq3BkIbB9EUrXG3BCwijIsDqk5oOC/hP8jctaLnyXEQqeB3uRcf
         7JeVORYS9EVOnQHAILN9NTKBTuTETztmeHhzIAKr0FeTAS6MouIn0eC3rfMyyF+da4ZQ
         UmmgcH99RCCS4P/TnREqv33I1WuwdZZSJcrKpyC2ZBT2Q808kERa6hS0tg6KsnPiseOa
         eqTbCEIJkvPZrthSz75Be+XCi05cgZSckSTZUkzNIBxOdIfMJGjpz5PEw45RlS1ITQO1
         CQDnfgF55DtQ4U06Dsbuyrlt5Z5D4VwBNuUtLzQRivZnxx0rf5MLkbk3q5CYXIj19mwy
         LzIw==
X-Forwarded-Encrypted: i=1; AL+hErHS59Nl2fhm5q6jxWlX5ffrbXEQ8TiCrOU8pJFzvmZfrWCxFxZzNO5xr2HIBdekjtbxVbXRmEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsclyaIrB6UEwbxOykt8pe2x1+yANCe5TdQAIEyOwpTFnUptth
	HJ0omYRHswfalEzugxZN6ilK822yHEHwxzV2mAqOC1v4WMVCFsYJPpgalIHHp8i7smAsPoRKpR3
	AVZljChQd3ib61c3gEWzkIqrN2VHK76RgCtqSSrBZAc55BDqpeHugoJAR4g==
X-Gm-Gg: AZFdTZeDIGV+i+wJNqlKOvcP8kSiy/4FuOrJboHYxBnCbx+snFkgPnuCn+XeX/v2o37
	PE6K2cr+3ilxXCpE1F8N6u93YLcf8mNMp91jXG9voVhWmv1+2OeP4zHaVRTDEVcXegcBgJBqqSp
	Vg9QPu+vX6OjYvBcEdruReIa0KgQY37zXbvzJOPahITy3cI+tJdSXwN0ce04fa44nWgQ4S7YPmO
	ODLVn5mvBxHRBUiBHj8WTC/gRyobq/KyBHat1Bl5mpUCGUmBSoaRBvpyk8SqFSaT/PwiU7UpHvu
	hajDhLFaEmu4n8h3cKhKR+urZjSRUKXs4u12E5gyKQfxEXjcHaEItuMEJXD+FaAJ1qJUvDkNM6O
	0bM2ZqnqLTqHTX1HNfKBrNuh8rJ3hHxyr7sDGNAQo6uHprh0v89jDAAfZQtVLTd3c4g+RmNDV5E
	kiuZXNnQoqGD5W4vnsP9xohULsbkVp4hwXWNfiRbO0Vnfu4eeTEZ6xxvo=
X-Received: by 2002:a05:6000:1861:b0:4ef:fa42:667f with SMTP id ffacd0b85a97d-4effbcc8ffcmr4609210f8f.9.1797951484007;
        Tue, 22 Dec 2026 06:58:04 -0800 (PST)
X-Received: by 2002:a05:6000:1861:b0:4ef:fa42:667f with SMTP id ffacd0b85a97d-4effbcc8ffcmr4609164f8f.9.1797951483546;
        Tue, 22 Dec 2026 06:58:03 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm15270531f8f.46.2026.12.22.06.58.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 06:58:03 -0800 (PST)
Message-ID: <e81168bb-7726-42c9-b467-c39fee22b15e@redhat.com>
Date: Tue, 22 Dec 2026 15:58:02 +0100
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
Subject: Re: [PATCH net] openvswitch: limit IPv6 extension-header parsing
To: netdev-bot+sashiko@kernel.org, shawnq1@163.com
Cc: aconole@ovn.org, echaudro@ovn.org, netdev@vger.kernel.org,
 dev@openvswitch.org, i.maximets@ovn.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, willemb@google.com, horms@kernel.org
References: <20261215080326.1617342-1-shawnq1@163.com>
 <179753798214.3147.3538216903558952326@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179753798214.3147.3538216903558952326@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 21:06, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] get_ipv6_ext_hdrs() (net/openvswitch/flow.c:281-283) now stops
>    walking once exthdr_cnt reaches IP6_MAX_EXT_HDRS_CNT (12).
> - [Low] Parts of the permanent commit message are inaccurate or cannot be
>    checked.
> 
> --
> 
> openvswitch: limit IPv6 extension-header parsing
> 
> This patch stops the IPv6 extension-header walk in get_ipv6_ext_hdrs() in
> net/openvswitch/flow.c at IP6_MAX_EXT_HDRS_CNT, the same limit that
> ipv6_find_hdr() enforces. Before this, the OVS walk went through the rest
> of an over-limit chain before the core parser rejected it.
> 
> Link: https://gist.github.com/shaos26/4fefca955c73e9a143225e76600b3a12
> 
>> Stop the OVS walk at the same limit. A KUnit test confirms that the
>> unmodified parser records a late Routing header before returning an error.
>> A live two-port OVS kernel-datapath test forwards a 12-header IPv6/UDP control
>> packet and drops an over-limit chain.
> 
> [Severity: Low]
> Does this patch cause the drop of the over-limit chain? The old and new
> kernels both seem to take the same path for such a chain:
> 
> ipv6_find_hdr() returns -EBADMSG
> parse_ipv6hdr() returns -EPROTO
> key_extract():
>      case -EPROTO:
>          skb->transport_header = skb->network_header;
>          error = 0;
>          break;
> 
> In both cases the packet is classified with ip.proto = NEXTHDR_NONE. The
> notes below the cut line also say the packets were "missed/lost" on each
> kernel. That makes the drop look like existing flow-miss behaviour.
> 
> The ovs-ipv6-exthdr KUnit test is not part of this patch, and there is no
> KUnit code under net/openvswitch/. The only way to find it is the
> external gist.
> 
> The impact statement ("excess packet-processing work, not memory
> corruption or a system-wide denial of service") is below the --- line, so
> it won't be in the commit. Could it go into the changelog for people
> backporting from the Fixes: tag?
> 
> The message also doesn't say that over-limit chains now get a truncated
> exthdrs key, and userspace can see that key (see below).
> 
>> diff --git a/net/openvswitch/flow.c b/net/openvswitch/flow.c
>> index 5fbeb0cca9dce..55e5c09941535 100644
>> --- a/net/openvswitch/flow.c
>> +++ b/net/openvswitch/flow.c
>> @@ -271,12 +271,17 @@ static void get_ipv6_ext_hdrs(struct sk_buff *skb, struct ipv6hdr *nh,
>>   	u8 next_type = nh->nexthdr;
>>   	unsigned int start = skb_network_offset(skb) + sizeof(struct ipv6hdr);
>>   	int dest_options_header_count = 0;
>> +	int exthdr_cnt = 0;
>>   
>>   	*ext_hdrs = 0;
>>   
>>   	while (ipv6_ext_hdr(next_type)) {
>>   		struct ipv6_opt_hdr _hdr, *hp;
>>   
>> +		if (next_type != IPPROTO_NONE &&
>> +		    unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
>> +			return;
> 
> [Severity: Medium]
> Can this early return change which datapath flows an over-limit packet
> matches?
> 
> When the walk stops here, key->ipv6.exthdrs holds only the OFPIEH12_*
> bits from the first 12 headers. Nothing in the key shows that the walk
> stopped early.
> 
> The packet is not dropped later. ipv6_find_hdr() fails with -EBADMSG on
> the same chain and parse_ipv6hdr() returns -EPROTO. key_extract() then
> treats that as success and leaves exthdrs as it is.
> 
> The truncated value is then used in two places:
> 
>    - flow matching, via SW_FLOW_KEY_PUT(match, ipv6.exthdrs, ...) in
>      ovs_key_from_nlattrs()
>    - upcalls to userspace, as OVS_KEY_ATTR_IPV6_EXTHDRS from
>      __ovs_nla_put_key()
> 
> Take 12 Destination Options headers, then a Routing header, then UDP:
> 
>    before: exthdrs = DEST | UNREP | ROUTER | UNSEQ
>    after:  exthdrs = DEST | UNREP
> 
> Would a flow that matches OFPIEH12_ROUTER to drop routing-header traffic
> stop matching this packet? It would then fall through to a lower-priority
> flow. A remote sender could put a header at position 13 or later to keep
> it out of exthdrs-based matching.
> 
> flow.h defines each bit as whole-packet presence ("Router header
> present", ...). That no longer holds for these chains.
> 
> Any chain that reaches this limit already has OFPIEH12_UNREP set, so only
> policies that match on a specific late header or on UNSEQ are affected.
> 
> Should the over-limit case be recorded in the key, or handled some other
> way during key extraction, so the key does not just look like a shorter
> chain?
The above looks relevant, please address it.

/P
