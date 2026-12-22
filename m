Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920746;
	b=A6pGYiJ/lmGhaAKeF/JhqoKYLtSNxTHwmYoRF6kVJj6OqSv59C5T8alldQE1SvzVkdC+
	 ZS/xXSnT6da7NcBlPnXPb4Iu//brBEANQOnMgaeJNQE1Qh9kLnZN3h4PYe6cKMX5q+yVH
	 VgArrRx6bY7SfxJfarado1H9ZOXwAeGx6ORrVekHO2lSg4UJWqJ/ewL6jNtRA431ISVK9
	 IL6oL/QY0OuAB9PBZurGWeyNhZMZCupPn/4SrzAFV3EqFh82BmCojD8GG2TbsN0XmDLyg
	 8nJ46y8/HYqFE4m4/LfNCY0bm1ZjHBou3dThe4bBj4krSUzTlW0epLM5umxlggv8uCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=M/TfxZDogFYTQUtWqo0GX+oOA2PYhRLat3BHX0FNWQA=;
	b=44nhUO0p9/UCrJXfCFvJNnyx9fh4sBptalRGYRdCrYmE1aQaOiqe9MvBhhFc5iUJR6yC
	 dJlB+LeadIktB4VkMGN5bd4MCmCQyNjI/Byg+7DtKXNKZfLCg4D348h/GBJo1MpBQBwIw
	 hDIPmOBEctqo/qPop18c0ZM1RuoQFUERxPbyd+ZkBWnnNeOqyWVrseeJD87HFfBdsp3eY
	 iVRwMJr0XFKF3kbOhR91XK5CBUL6AM3g0Ha0z23yBNVVWEbfAqa49sfA9Xb3/9NlZfm/4
	 YlTWnPjfY2vYR1e90v0TCZLSLI15pTAtaJXK50X5h/e+BcBGAGS8KbN43Vapq5aSVlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=BUPY5zWV;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B3CF606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 06:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B3CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=BUPY5zWV
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-6820c8356e4so488307d50.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 22:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1797920744; x=1798525544; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/TfxZDogFYTQUtWqo0GX+oOA2PYhRLat3BHX0FNWQA=;
        b=BUPY5zWVlM50hxUqCdUrQdAX4Gnsow9w9ccx+hUEG2pcP5zwbXefbQkX/kjIqSEJp+
         P6vukbNbzvXncK5GyC8kHTsSZCE/1/0yU4t6XFNad3MI0BBzJ21JPNlNTQqlR6khKatT
         3+qdvb/dnjPCqhTJpus1y+AFeM+yyQbglh+Xh+86oi9LL/EQkuii3noGw4qio+hYLZHu
         u06Oa9PtJvqGhqk8vTjKO0D6TrMHOb4NhVGLt3GmFlEuulBDYNc7D3olMgNi0Bbj7uV4
         zIxTdoVXE7JLFtpSCWlfVPOpwH46NEagMtSap1X5kAYBqxWzC+XJAZYXR9RB2GGUUsjQ
         pKCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797920744; x=1798525544;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M/TfxZDogFYTQUtWqo0GX+oOA2PYhRLat3BHX0FNWQA=;
        b=CRclIjADd8ie0MeGd15YtwkvSd0tjJr+9hOTNneP0L1YlgwNDxOGbM0BT3jiu3y4db
         4V34FtySL9slCghRVu3x2it0mTwTL2zHW7wT5fFmFtOpfk3p78XAVqvREMMUKkWPJ7BD
         E+sRQhOIjUJMihbmyv8BCOKo7w4JeM9+bSK4gI3NMnCB6Dl5iBnFuzDQGU881bdWkcPL
         4G6TrJuFYKR8Ej3NgWiIhHArZum3Cy02HPg2GNY6mI9um4SxFG/aS5akIveu4Z5R6Lck
         os0mdgsUU80EHZ+XCxHqczOs7c1WJS/SsMu0uQHn9ZPcYVJpNH6CRNpTyK9CMtq6oNUx
         O25A==
X-Forwarded-Encrypted: i=1; AL+hErFNcxlmsKsm17PIjHMtESYHlOufmYyGmf4/C5bFcaHVnzGEHC02QE+vHGzZX98hRMEhX/oXkh8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH11E/jCRUVchKMiQ4iCTsgiyhMyfFF3DRSNiHC2q8bcTdTsSwr
	ha3jImsTsP5ll2E/esAtueXgCd1aWK7Bt+zndUfzjxsxkUh/0p8yPEBnxOa9oDpHcyte
X-Gm-Gg: AZFdTZdjnYH56JILpy0DgVL6X8iFLN1rEykerGPQhjfHJR+zqENaSIuD9lwewYfOfA7
	aVveA6juFuLfH/YBjf/bXIsIUGfed6rAc6peBRERXYVQlGFM2y+AL9XVvXQA7VEy5lwFwwogNJr
	mlgpN0UAD0EbMbNNGtiVFB05gcIkzWlmgyWv52Vqh8AjPR3jhzmZanMtF207FgApuw7SS+uInWc
	HRd5u0qZYPiYCJnkp+nlYtNfAk0Y++iHRAmH8D1wIIMsLX8rKcUp/RtmSh/INc9uYK7l8KVs8xf
	otjewWIKqpso+cueVHWDdFAJvKpFegxWxIUMOnL/NZU/RW20ml7mRnMFnkMjkUJ0zUeqglg2jfj
	Xa4MBqdxiKy299+l+OfI9PaqFaUyB70+FfBM94VAuOGcacwH9f79JAZRb6J+Ve+SUzS0sMDMLCE
	zPlCUcfGZeJSSCOPOCcHGm20nYKIseRwmiXZQq8g2Ur4rRR74H9AM9Txurg15Flq650nr6YHC1x
	B3rsgBpw2txmvTzZVcVlDTz3oFBZGNjHObciB12Vp0O5yjQeGw9/etp6NjBis9wDIhyIoO7Fiil
	S7Fow8A3V5FGHB0gnSPAWWEgQ/5RMVPe87cMOTzw+P8fnjFc7qNJmZgNrPeGKzGX3jHmottNJVR
	fXZODQvXGpx34IJeZPTMWZfiqeA8zMz03/kM8cBB2J5ifXlBOfA==
X-Received: by 2002:a05:690e:118a:b0:680:cdc7:b7e0 with SMTP id 956f58d0204a3-6820eb84163mr291234d50.87.1797920744387;
        Mon, 21 Dec 2026 22:25:44 -0800 (PST)
Received: from [10.147.101.252] ([63.195.233.244])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e9f0865fsm2678686d50.11.2026.12.21.22.25.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 22:25:43 -0800 (PST)
Message-ID: <5bec0a2a-8bce-4377-896b-9d75d0159d48@nebusec.ai>
Date: Mon, 21 Dec 2026 22:25:41 -0800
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
Subject: Re: [PATCH net 1/1] ipv6: validate prefix lengths in
 rtm_to_fib6_config()
To: Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Ren Wei <weir@nebusec.ai>, netdev@vger.kernel.org, dsahern@kernel.org,
 idosch@nvidia.com, davem@davemloft.net, edumazet@kernel.org,
 willemb@google.com, horms@kernel.org, x24n8t@gmail.com,
 Jason Xing <kerneljasonxing@gmail.com>
References: <cover.1796818005.git.x24n8t@gmail.com>
 <8468be3cf8e303e39beda19b0f35e43aa40c8747.1796818005.git.x24n8t@gmail.com>
 <a2ff251b-292b-4517-8203-c934b4c7ce7f@redhat.com>
 <20261219072006.116a4691@kernel.org>
Content-Language: en-US
From: Yuan Tan <yuant@nebusec.ai>
In-Reply-To: <20261219072006.116a4691@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/19/26 07:20, Jakub Kicinski wrote:
> On Tue, 15 Dec 2026 09:48:34 +0100 Paolo Abeni wrote:
>>> rtm_to_fib6_config() computes plen as (rtm->rtm_dst_len + 7) >> 3 and
>>> (rtm->rtm_src_len + 7) >> 3 before validating prefix lengths. Because
>>> rtm_ipv6_policy does not cap RTA_DST or RTA_SRC, an attacker-controlled
>>> prefix length > 128 causes nla_memcpy() into the 16-byte struct
>>> in6_addr fields (fc_dst and fc_src) to copy up to 32 bytes, triggering
>>> a stack out-of-bounds write into adjacent fields of struct fib6_config.
>>> In particular, rtm_src_len > 128 overwrites from fc_src into fc_prefsrc
>>> regardless of whether CONFIG_IPV6_SUBTREES is enabled.
>>>
>>> In addition, inet6_rtm_delroute() does not invoke
>>> fib6_config_validate() at all. Reject rtm_dst_len > 128 and
>>> rtm_src_len > 128 in rtm_to_fib6_config() before copying RTA_DST and
>>> RTA_SRC. With this check in place, RTM_DELROUTE with a prefix length
>>> over 128 returns -EINVAL early instead of -ESRCH, matching IPv4
>>> rtm_to_fib_config().  
>> Please do not send reproducers directly to netdev.
> We may want to discuss this sort of policy more between maintainers.
> People started emailing us the repros off list which is super messy.
> I think we can assume people are clever enough not to share exploits
> for serious bugs?

lol, I doubt anyone would post an actual exploit directly to a public
mailing list. Our practice so far has been to share only reproducers
(i.e., ones that just trigger KASAN, without actually escalating
privileges). I figured having a reproducer might help maintainers better
understand how the bug is triggered.

I recall there were some discussion at LPC that reported bugs should
ideally come with a reproducer, since a working reproducer serves as
proof that the bug is real. To be honest, I'm not really sure how
helpful it is to include reproducers in the cover letter, and I'm quite
torn about it. 

Our volunteers also often ask me what to include in the cover letter and
whether they should still include reproducers in v2. Some maintainers
explicitly ask us for reproducers, while others aren't particularly fond
of this practice.

We'd be happy to follow whatever approach the maintainers agree on.

