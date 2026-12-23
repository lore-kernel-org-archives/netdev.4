Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045711;
	b=LzHFqn6ZfkK09LY3BK1QTlBHedB9dIDnubifR+VoJbSS0GWKXY6HpiBCdWrDlHEaFNND
	 XrPMKuutF2natdilN+WrQPPgue0vS4lUmbmjClUc94UM3rqHYCskPRHy4DJHh9/x+axRN
	 8dyZ4H0sdJYFs7uePHXdnaye/4G04Bvl/9JkySJv+0KlhiTlAkNhvFfVlvnMJQJykcXVS
	 tCtrd8LasL+wJyZj3EzweQN5tK/m6PHhao5MrpAXwelhjXubj3NZO/RyHzw5MtDkT9BEo
	 YuVQjU5sABO7sx8GzvtbWj+YzMr9pnSK0iFsyDQ8L7U9prggUtp3Tqd25YtTbHenByA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FQDuzhhV1qzhKPHOIjWnE0MI/iWKVfusje/qbqMVmBc=;
	b=xQrXjrZXPA6ScRBZUux4KQSkPhLnFQOtJ6Bto35GRzgamJFuqqeMRJAFSdDagBG8jfUI
	 O2c/cL71iusk/J0R/dr0mCVt8HKttEtXtmQ1VuSSdbRMyewmgoXJ0rwjv/KiCk4FLQzZO
	 E4FYajTQ4ahIL83gZk1VNObv5dxdrJegawUrSsQeckXMotvaAf9RDmC+tEnpxP74+1EBL
	 vCEjJqR9mGAxtER6Uu6PE76/aL4eTqsk3LPDeQt3Oi/irA5LB5qh8Dc4vtGArLdvcjr6X
	 KVjKCekC42nUldXKLC69T99xQcvHUne7Qq+WLUnakfiIQo2mG/6z7HCamLY0DojRHHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACO97NND;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09817606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 17:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09817606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACO97NND
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so1124631f8f.2
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 09:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045709; x=1798650509; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FQDuzhhV1qzhKPHOIjWnE0MI/iWKVfusje/qbqMVmBc=;
        b=ACO97NNDcAiDWZkI1npXCsRD7dMUOMpb0IbI9uk7Q6ecuqs4wtLXvLn5HxfE5yXmOB
         ps9FAvwbru4pndigt+AaopUfkl51/YfJJiwUEVredZLmHux95bx/8ynhLXk6G6pubweW
         pdksEHr1ZbBEFFjhwmIoZtrAug2OKpsFVVtqPaDrn2QZtp9neJUtWgyNs1AqCI3g0lPo
         8yUjGlRSX5Fcnbb3vciROZpV2iQgV7MV1Ygqu3SNnhwIHFaZMzFsDS4/Z9dMgAhLsmo6
         A8A7pUNikAF2hgLhE2zJcgX8F5lB62igihLqlN/+qJc3JdYbu4quYBgcwcUwMAas61Gr
         MwlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045709; x=1798650509;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FQDuzhhV1qzhKPHOIjWnE0MI/iWKVfusje/qbqMVmBc=;
        b=C2sEy6jY6w7Z/rCuIASAvk4Jqf7TGtPeZSlbgAN92a58W9vgpmZo31gthHXEyfFLmk
         +Esbu/Xp+USaVT8EeTA7b1nqMeraClE/afrjOAo1sZVJF1bjZ403BrIbfwlxDi06eaUp
         CKsR6LcM346NASEbobWJzFseAfZIl4uohEy0qxq2EswfjTGdybeG3WhzXE1j8ZX7JIrb
         3CtccK/SX6EY5PEOgTRJ60quP0nGw59Q+oJdRX2JeX0hTVepsz7AcNEfu/OehwQArnAu
         kZeN/VBlHy+Z7y5yZCHcFAP+Lhzxp2uY8NvdwkpG3IvvrQCtHSLympmziDcei8esbjxD
         +zLQ==
X-Gm-Message-State: AB4q+uE2oxVhIciy7wcrMlEXofMzOU+D61u5arjPBCljAe0+34fb69N5
	FDSkoHRnKhXAiWK75J6YjD8fKgCRDHi6b1soqqicGM17gG1N5NlbdKhU
X-Gm-Gg: AZFdTZef1fMfPtGp7LwvgRfIFzZ8HqnfUysRSohkGhcYmhdAVsH/k1px5+jY9YPT20G
	wgqbD/p+qefPRNzbdm+KSj8cqlGdpPmDFQuwj9SXNuQuCBp3iuijMiQ1rnkH7SCUZrdvxFCQOvI
	zUYKIeiaIzgiVHA5+OUeW4S13DAQ5+F3Wlj6Nvt9rhHqj6dAshqttqRkOcSGouhiK1gdVMbad6/
	2Ded5GF/aDsnRQyUELZJAaFkzybk8M6b3e/RI83wVqBAUn6UbW/Fo/qUugaV8XcyBwcsCRPnQMe
	iPoHpRpkK2fCFscfAkkRyxwURFVDZLTcPk5zG+ZmeVL4ybv3Hig6RRtwmfwt7hyZIbzp0SN/DNZ
	rKrYdbxQMN/4p+wQH8qp5TbRKkXbTBMCOEAykFvnvpBi1WpHWbC7YXiWVglilHIsA9u4vMThzQQ
	pwTioqmYsLlm7Q/82KW07G9J6qsO8fHj92Ub9QEAeC+squF5Fr4dw6axgOOfehwYr7NUI+sO9ID
	yemQfP6QOE3qXR2wfwpsp1FLA5TBWxGqUErlC4SWRaON/RTouCMaXl3ZmcjoUm9QNy4GMdnvpE4
	SDsAwDgVoJtujyxsnjS90yfOBOB2m+yfE65ArQtozs4kYUxuwIsJIMCXtBAPA+/h4GXBmD+qEyy
	Txk4bUNB2b7UEdoJFZFA7KZzOv/+UN2alkHd9ZRZ91clWWcs=
X-Received: by 2002:a05:6000:26cf:b0:4f1:3c9d:58a with SMTP id ffacd0b85a97d-4f13c9d063amr8748135f8f.15.1798045709245;
        Wed, 23 Dec 2026 09:08:29 -0800 (PST)
Received: from ?IPV6:2a02:a03f:a75e:9a00:698a:72fd:a24:cdd2? ([2a02:a03f:a75e:9a00:698a:72fd:a24:cdd2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm24994691f8f.25.2026.12.23.09.08.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 09:08:29 -0800 (PST)
Message-ID: <4daff01b-a732-4d74-943b-209b749c6fd1@gmail.com>
Date: Wed, 23 Dec 2026 18:08:28 +0100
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
Subject: Re: [PATCH net v3 2/2] seg6: drop the packet if no outer source
 address is available
To: Andrea Mayer <andrea.mayer@uniroma2.it>,
 Hangbin Liu <hangbin.liu@linux.dev>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 liuhangbin@kylinos.cn, stefano.salsano@uniroma2.it
References: <20261218160850.12793-1-justin.iurman@gmail.com>
 <20261218160850.12793-3-justin.iurman@gmail.com> <aysjHkHR42bmDnR1@fedora>
 <20261223161015.36e75421f3bcecbcfc6f4874@uniroma2.it>
Content-Language: en-US
From: Justin Iurman <justin.iurman@gmail.com>
In-Reply-To: <20261223161015.36e75421f3bcecbcfc6f4874@uniroma2.it>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/23/26 16:10, Andrea Mayer wrote:
> On Wed, Dec 23, 2026 at 09:25:50AM +0800, Hangbin Liu wrote:
>> Hi Justin,
>> On Fri, Dec 18, 2026 at 05:08:50PM +0100, Justin Iurman wrote:
>>
>> [snip]
>>
>>> @@ -251,12 +260,18 @@ static int seg6_do_srh_encap_red(struct sk_buff *skb,
>>>   	int hdrlen = ipv6_optlen(osrh);
>>>   	int red_tlv_offset, tlv_offset;
>>>   	struct ipv6_sr_hdr *isrh;
>>> +	struct in6_addr saddr;
>>>   	bool skip_srh = false;
>>>   	__be32 flowlabel;
>>>   	int tot_len, err;
>>>   	int red_hdrlen;
>>>   	int tlvs_len;
>>>   
>>> +	err = set_tun_src(net, dev, &osrh->segments[first_seg], &saddr,
>>> +			  route_tunsrc);
>>> +	if (unlikely(err))
>>> +		return err;
>>> +
>>>   	if (first_seg > 0) {
>>>   		red_hdrlen = hdrlen - sizeof(struct in6_addr);
>>>   	} else {
>>
>> [snip]
>>
>>> @@ -340,7 +354,6 @@ static int seg6_do_srh_encap_red(struct sk_buff *skb,
>>>   
>>>   srcaddr:
>>>   	isrh->nexthdr = proto;
>>> -	set_tun_src(net, dev, &hdr->daddr, &hdr->saddr, route_tunsrc);
>>
>> Nit: The label could be renamed since we have set src addr.
>>
>> [snip]
> 
> Hi Hangbin,
> 
> fair point, thanks. The label used to have the set_tun_src() call
> under it, and this patch moves that call to the top. A better name
> can be picked now.
> 
> Justin, if you agree, it would be nice to have the rename in this
> patch. You can keep my Reviewed-by.
> 
> Many thanks,
> Andrea

Hi Andrea, Hangbin,

Makes sense, I'll do it in v4. I usually tend to avoid renaming labels 
in fixes (unless really necessary), but this one is used only once. So 
be it, thanks for catching.

Cheers,
Justin

pw-bot: cr
