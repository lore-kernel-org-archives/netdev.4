Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431445;
	b=YQXEM01+g+Vxce8KZf3YHlAnBm2X4xTlktiizucyhXRBxZFmNYW3TMbjFP9s5H31XEPx
	 SauJMwC7ZjjWn0FDLMAtCGtLGDsGwY91bOXpVMpZv8MJiqtrjPpHDQ0VI2U694jLm7zCQ
	 gz/16wWP41+wcpdNrE7GpSOwpj7a4QMdvsWuJ0ZLCXWuI0B51vUj3pnT/0xY+gLKpqxF7
	 KiPZ4IQ1znme1TnX8Ph2QYDPSX3ixxuwZcOuTSj90axZ5PUuKJHJ24le+8Xgj9Vtt8yfF
	 77pWtNmrrUzKilfmzJnwxBBDbfsTGS/vE2IhwHTkU17z5pNRZCw8t3J152MvSq5kMKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=wAhQwQkVgvy13vNvhm35smTsu8IY5QQEbsfpGdxSYYQ=;
	b=eDsyNe/UEyyfiAeeKfhvtCyrqv+03TnltoK4jfzjIn1WU5/5k799ooPXNPVGQFZkWLmU
	 w6CLC4TbGq9lslP1xl7UYD34iiHrftTJDXWCa338Mfw8VXa8rJC6PQ2pdGdAswq0Bth4t
	 YRfDU9AKkN1uG7xCjjOc6hruqC6eSlBFeQP7tlo0E82k7u5pzQxV30eY9Q6UQVdrO2kk2
	 nBUCbpHxe3KbXJeaHVPuJJHsQ/38f4ILvV1emngV7gl6Z/22G1hsgk22lhjsUAEBmEEIb
	 kK59I8yRzfgE9P0QcD17sIxLy5HI6+Cj9QGwiWO2ZyzKuBQWpuepp6iaCF+Uhkk2raw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=iscEOXvk;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA1F606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EA1F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=iscEOXvk
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4eb52069387so21617f8f.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:30:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1797431442; x=1798036242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wAhQwQkVgvy13vNvhm35smTsu8IY5QQEbsfpGdxSYYQ=;
        b=iscEOXvk7VBW/5iZEsaSWp84fWZAZ35b1P0RlPkZA/yg1D6SjgdX2slzwOuxQA1pSk
         aocO2AfaK/os3sOoqQPgssPrDikhYkuEtqbb5JLETjeFju3r8sY9Vb3Sk7wdggXfDxCw
         GNWvdELbq6vgUJifFn/IGwtMho3RY3NDbA5v8hQBGn0h9Vyg0HCgdiRsEKEQoSZPFJpI
         fync1PR9Bx9MAcYmUpcM1hrtLh3eZMxRVkNchrf27M53sqaXzdqu3C0Ie7saBeLm3L08
         /x19xyMkc/9MVIk/lnG6sCRvwCD/6mMIFKD4ZuCR6zwhG+IUYRwmdlvP+fxaZ5KSugE/
         8oBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431442; x=1798036242;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wAhQwQkVgvy13vNvhm35smTsu8IY5QQEbsfpGdxSYYQ=;
        b=KRSmyjhQJSd58NeioTemcneOk7F3CnxPwTGZzUSqiHJVebQkT8AUH9ChSwU0ubaEs7
         BdG/QUrGrSOArgYRtH1UVItPUoeCcQdEYVSk1Kv6gH4kLw5WRSDVTdxXjyGDrIAXsFHv
         XQVZSGR7ttcy8pkiC/ZhsKH2O9t0WbTRfFAW9OY4WdkuE5u6XI75LbHkkfsUXnolR+da
         2XtgqfIJP+8PYTbkIabb5VhAEMMsJXeMYltlYLiPPahurTyQ/ixPqi1yQTuAncqmMQqe
         B2LdF0a/j6YxxH6A+V7/x0Nt+rqhslVqsvohHZ5Ai0Yv5lZWAoRelncTMM4xu0Fu8z3v
         NyFw==
X-Forwarded-Encrypted: i=1; AL+hErFi4x6zbdvaWx3YE0/BW43jg1w70PUl+73zd9LPsQtubzjmETsvXTPVNSOYeqILYdOuu66MrLg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEy7S4IY3F8XQYzqs8zyddY1OklEaL4BQdDyoYwPFC6LSCAt0VR
	JcEmp96mylSMmOVzM48cMAuPLHaUQMPjMru7Ho28rF9CP4ZWOiDFPG62CFCmGXfhVZE=
X-Gm-Gg: AZFdTZf30mytpf8ttOiffHs1iwOSoXkWOulV9YC2DpF57A+b3mdyX5gN0cyWb6lc4ej
	paTwcbB5iTCmjL9FDrPdkkafrw/HKyKro2p1tM/u58kU9QIqGij7i1SRkEVGPKN7aXPKuXpwv0A
	1Ek/+CguQ9g5gJwremLXFwx4rIOLzhAbMowL5dqycnij23rnF2iegu/YLqEDsJ6S8GKmM7wVds+
	ad99/Mzo3WTgJYVrPtQHY2UI06l93JXbSR2CZZYDQ6j0GakrFNjASBQ2ek2OztK7Ad2wznmBRuR
	DpMMunCj1XBvjnAuf1GaFUmIC+1du6s24845SCpzgPBZf8S6FZYaCotuIr8w1H566EHvVZAKwRB
	hDCtJY3sjQ2m3gUsMr02RMN7rYb0pS2f6k+pqqaTDJC63IzHPRb/Ja9BulNAa81IIPJt8ukUX+c
	y7SkOQ2yb6eR3HLu7qzQ6Iho7WjCMSp9ho3JtWaqjukiU+jZPSP+0ATx+SFAHGq1nRHWpkOwm0r
	G1x1ZzTcQZ2ABm1n6tlZ5DLvjNJZCPD/c9LH40l1+x/ny7QWEuOLHHOo5aFB9rthj3iXEN9Aqi3
	U4DuS/SRnTfZ47YS8xkNIwLw2kAqSjBB4Fjly7g9qTStt+ZASansiza1TzrqObtrRPp8bIgKtal
	VLUefm6gx3iyTNkpRxMt5Qm3meGc=
X-Received: by 2002:a05:600c:c096:b0:4bd:9169:cfd4 with SMTP id 5b1f17b1804b1-4bd92bfdae0mr43224485e9.0.1797431442426;
        Wed, 16 Dec 2026 06:30:42 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b546fsm169213565e9.12.2026.12.16.06.30.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:30:42 -0800 (PST)
Message-ID: <a0f49fc1-8d80-41ba-a6e5-4e998bfc541b@6wind.com>
Date: Wed, 16 Dec 2026 15:30:41 +0100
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
Subject: Re: [PATCH ipsec v4 1/2] xfrm: advance the route generation when
 policies are removed
To: Ralf Lici <ralf@mandelbit.com>, Sabrina Dubroca <sd@queasysnail.net>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Antonio Quartulli <antonio@mandelbit.com>
References: <cover.1796810617.git.ralf@mandelbit.com>
 <6e2fa09f775662abfd36f301c1946fd8dba1ad61.1796810617.git.ralf@mandelbit.com>
 <ayFWqb2CbFa7azzv@krikkit> <20261215163012.1029849-1-ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <20261215163012.1029849-1-ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



Le 15/12/2026 à 17:30, Ralf Lici a écrit :
> Hi Sabrina,
> 
> On Tue, 15 Dec 2026 16:03:05 +0100, Sabrina Dubroca <sd@queasysnail.net> wrote:
>> 2026-12-09, 11:37:52 +0100, Ralf Lici wrote:
>>> @@ -1695,6 +1711,7 @@ xfrm_policy_bysel_ctx(struct net *net, const struct xfrm_mark *mark, u32 if_id,
>>>  				return pol;
>>>  			}
>>>  			__xfrm_policy_unlink(pol, dir);
>>> +			xfrm_policy_bump_rt_genid(net, pol->family);
>>
>> Depending on developers to add this every time they unlink a policy is
>> pretty fragile. We can't simply move it inside __xfrm_policy_unlink
>> (at least not in its current form), but we at least need something to
>> prevent us from re-introducing the bug because "oops I forgot" (yeah,
>> sashiko would probably catch it, but ¯\_(ツ)_/¯).
> 
> Agreed, I tried to keep the patch contained initially (given this is a
> bugfix) but it grew with revisions and now the unlink+bump pattern is
> indeed a hidden contract and is also duplicated all around.
> 
>> It can be in a separate patch, but then there's a 50/50 chance that it
>> never gets done.
> 
> Sure, this also lets me address some of Sashiko's findings.
> 
> So for v5 my plan is: __xfrm_policy_unlink itself advances the
> generation when it unlinks an output policy, as only output policies
> decide which routes get cached. The IPv4 bump is a plain atomic
> increment, so it stays inline, and the IPv6 one always goes through the
> work item, which can be queued under the policy lock and from the timer.
> Insert does the same for the policy it links. The callers in process
> context then flush the work after dropping the lock, so that IPv6 routes
> are still invalidated by the time they return.
> 
> Nicolas, with that, there is nothing left for a caller to choose, so I'd
> rather not add the bool. A caller that forgets to flush the work only
> delays the invalidation until the work runs, as for the timer, instead
> of losing it. I'll state this in the __xfrm_policy_unlink's kdoc.
That seems good to me.

Thanks,
Nicolas
