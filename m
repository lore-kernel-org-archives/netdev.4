Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350135;
	b=3u0thZG4Jfh5Y1Y9BU7f5hmJNDesJf3tRMycIYxkaPckM24wlmTzlW3y5q+2dpR+abWY
	 AqwSfphRIsxIvTl3/Nq/2nurda4bjBup3UMvG/9DO8RXQ7OLxz6rGAJFlE/JmeQJo7wCH
	 2AcYaJj7uZBVfMs+0n17PIQj/8Xdvf62Kr3TrjJbG89QlKKUW8agse4x2DMBJzRTynGvZ
	 YQrWyJPtqxfoHhdSIXXtLll6acVY3ccXoUVMR9B1CuUCJ2qhHEr9hr+esXl/Uv8zDzWsI
	 r5u37/+ziC72nu5XpjSuUdHKd/r734UB4hMi+bp1Bsje7YY3B/Wt1sol/KOVNVbnFiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=RkiTqK39fHmoJQhDEHO+IpRxNbn2cLFTiXh9fvGqNL8=;
	b=iI1cZJc+f3vO2pTZ3ZtPnMVDOhNAQURrUDzeQ2b0q801NR3okUCIdZ0Fj+7xZ0gZp5qU
	 lWtWth3372x8EG8Zav16jLUXE+HWkQnsLCJaRgkG+0qvyAXDdtVCjou3c8WlyFW8JIp74
	 qRFpKaFyembDgTPm0OaiJpc9kogM5I6UDVA3ZxYh52PR9f4Yk2KBVeYaYSVGwSsRvMcxc
	 VhjlMVbrl4GBOyvWuX2WgzSpa0UoBzHWtCYzMVwi4dhAFAW2wgTHfDZMvvFH81AyVHSWZ
	 7RCpUVaKZySUHcVqeHisf5xznuKEbFTyX7TgU7ibc5sRy3eJZ9ehhLGgX9dvvAfvJGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=ONmHazyd;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48425606A33F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 15:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48425606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=ONmHazyd
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a68f888a41so639765e9.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 07:55:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1797350131; x=1797954931; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RkiTqK39fHmoJQhDEHO+IpRxNbn2cLFTiXh9fvGqNL8=;
        b=ONmHazydUR15F9SuLuFhx1pXyV9yjmXdLaBnFQgUP+yNIcZNElbn0iMvcmwaDcTv3A
         gN+FFC/hfPYcjoxJmoUbI52AtAqY/i6XQstEF+rtEqrbMn9SeQ5ywhWbZK2E6vABpg6v
         w25Q5u0NOmOxlZ2crvGsJqdUMeuTbVrbK4UimChEOLSB0r1Bzh1VH7JCSAasdHflsxq9
         4vlAJlMVJn7g7yzQSWGC0goymMrSPbeNfLHcaYbVoJNLdbh66oK3LKZp21WeUaHaeUU7
         hGazCcYi4VhpsW+sHijuVLlnE8GHhK/YjfDJjT1E56NGPjZli2laUjdO4stZECPSr81M
         3o5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350131; x=1797954931;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RkiTqK39fHmoJQhDEHO+IpRxNbn2cLFTiXh9fvGqNL8=;
        b=wM5POH10k5e9cw84UOLsL19zEIvBGdaMizYAYNzGQJOl7CqPAipvN4y+KzIa8j57Xy
         HbYcIo0dS1CQoPZZwBxi4ems0egXfqEvo06ILctF184Wh6b0OsR9v1Uoh8bSrfYFK9Uy
         YzLP+xmZ/xtWCcMHf/qNwDA8AYv5VEgcnB2RpvgL6IyhzZ2my0gFdBMyyK5aSbsA0kJH
         uMkHccOQMN7bRcPCKzGxiO1kFig6jkjb/MQB9vOR33wi71viw5KXc+9/oWFGAztmNAwc
         V1bHfEUO95Fe2k/GiGKS0wdI5E4ZZLKhk6xBPOEAvvwVht7WQUHCNJtoiwSBWXoxQpP6
         ot3A==
X-Forwarded-Encrypted: i=1; AL+hErHF0LmULD3ebGObrZMIJA5Px77M+6R4uPuoFHuySpq4foF/MJ+/zFIeyjdlUgqAXsESrXeatjc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeuOXO2qwmJZJ7jq6dkGxnPpzEmBIQjP4QCPbOS17Oflira8/+
	d4335oyA2kis3apipUKEAy0q2Cktn9xIJGcL0u/YcpopgdkVNCQAV7HWaIgW/S7ELqc=
X-Gm-Gg: AZFdTZd22Ij5/jQ+HpLSz9FBC+m/PK0NmvgLPR1L94/1Z+fiFg8eU4VEFgPwr4QhLD0
	Y+qIGwcryVeszdsiK6Fge8imG/Zmu2My3P2AMZtb+BugvwRIyWCMtxlDKzmki0kXybT89qaAv8+
	8iCQQjLtuvyFV0ffWsUsO5AUcLnNtV4FzHUFWrfwUovaC+Zsp3Fx/Bhs6RSUtGXfeTfaBY82qeN
	E2AHq3edUeYe/uBG4/xigz/CNWGhkKti+AgDthrVWfUH7HqfaSwOABfrCEGVSq1P4ac5k/Yq8dl
	jLhSZ077ko6ma4iyxmt9ez/Fm0zyTlKrIT7H3Igh6S8rHPYPuI+CuM3McbwY8XlgC7HJj0F/yj1
	jC/r3KZkngcxcv8vjSDD/q2qpl+3S/FhJlwrK9oacMiHUjhq172wTX6jz2Sy0UCGiWoN4F+RQ60
	3eyPSipnd5PG75ChGtQsb4xOzWakdymAO0Mlh0yl94GsJKx3YIfhnzcNgIBSLDld5yZ2mSuT1B9
	x9yOq/DCa0krl58tDZg38EoekmszJa+qh2cfKCHUhPCbLgEPPfBDx9xEb7q/GxCsznNFeLOFN45
	b9T9Gc3CnwDS64PVaI9Q64oRwhuWu7cyS1XbguwCzBigYQrC4eCM1bFTlpGecPZc9KthYXSe6uu
	EwL6zmw==
X-Received: by 2002:a05:600d:d:b0:4bd:8d8c:26c3 with SMTP id 5b1f17b1804b1-4bd8d8c288dmr30190475e9.1.1797350131609;
        Tue, 15 Dec 2026 07:55:31 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897903dasm83055175e9.6.2026.12.15.07.55.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:55:31 -0800 (PST)
Message-ID: <4ebbea89-b7ea-4555-83f5-7d060961abb9@6wind.com>
Date: Tue, 15 Dec 2026 16:55:30 +0100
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
To: Sabrina Dubroca <sd@queasysnail.net>, Ralf Lici <ralf@mandelbit.com>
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
 <ayFWqb2CbFa7azzv@krikkit>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <ayFWqb2CbFa7azzv@krikkit>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 15/12/2026 à 16:03, Sabrina Dubroca a écrit :> 2026-12-09, 11:37:52 +0100,
Ralf Lici wrote:
>> Only xfrm_policy_insert and xfrm_set_default advance the IPv4 and IPv6
>> route generations. Deleting, flushing or expiring a policy does not, so
>> a route that a socket cached while an allow policy without templates
>> matched its flow keeps validating after that policy is removed, and the
>> socket keeps sending in plaintext although a policy requiring IPsec now
>> matches. xfrm_policy_insert also advances the generation before
>> unlinking the policy that the new one replaces, which can still be
>> matched until then, since the new policy can be linked behind it.
>>
>> Advance the generation once a policy is unlinked by a delete, once after
>> all policies are unlinked by a flush, and after the replaced policy is
>> unlinked by an insert. xfrm_policy_delete also runs from the policy
>> timer, in softirq context, where the IPv6 bump, a walk of the FIB, would
>> run once for each expiring policy, so leave it to a work item, which
>> coalesces the expiries into one walk in process context. Until the work
>> runs, an IPv6 socket can still send through a route cached while the
>> policy was in place. This also applies to a hard XFRM_MSG_POLEXPIRE,
>> which goes through xfrm_policy_delete as well. The IPv4 bump is a plain
>> atomic_inc, so order the unlink before it. Socket policies
>> only apply to their own socket and are left out.
> 
> This looks correct, but some comments:
> 
> 
>> @@ -1589,16 +1608,13 @@ int xfrm_policy_insert(int dir, struct xfrm_policy *policy, int excl)
>>  
>>  	__xfrm_policy_link(policy, dir);
>>  
>> -	/* After previous checking, family can either be AF_INET or AF_INET6 */
>> -	if (policy->family == AF_INET)
>> -		rt_genid_bump_ipv4(net);
>> -	else
>> -		rt_genid_bump_ipv6(net);
>> -
>>  	if (delpol) {
>>  		xfrm_policy_requeue(delpol, policy);
>>  		__xfrm_policy_unlink(delpol, dir);
>>  	}
>> +
>> +	/* Advance the route generation only once the replaced policy is gone */
>> +	xfrm_policy_bump_rt_genid(net, policy->family);
>>  	policy->index = delpol ? delpol->index : xfrm_gen_index(net, dir, policy->index);
>>  	hlist_add_head(&policy->byidx, net->xfrm.policy_byidx+idx_hash(net, policy->index));
>>  	policy->curlft.add_time = ktime_get_real_seconds();
>> @@ -1695,6 +1711,7 @@ xfrm_policy_bysel_ctx(struct net *net, const struct xfrm_mark *mark, u32 if_id,
>>  				return pol;
>>  			}
>>  			__xfrm_policy_unlink(pol, dir);
>> +			xfrm_policy_bump_rt_genid(net, pol->family);
> 
> Depending on developers to add this every time they unlink a policy is
> pretty fragile. We can't simply move it inside __xfrm_policy_unlink
> (at least not in its current form), but we at least need something to
> prevent us from re-introducing the bug because "oops I forgot" (yeah,
> sashiko would probably catch it, but ¯\_(ツ)_/¯).
> 
> It can be in a separate patch, but then there's a 50/50 chance that it
> never gets done.
I agree (I hesitated to say so).

Maybe a third arg (bool bump) to __xfrm_policy_unlink() would do the job, so at
least a new user has to ask himself which value should be put.

Regards,
Nicolas
