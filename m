Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922171;
	b=nqSxQnuWDhAtKC5USo8sTZQ+InHLtRWgRPxupzz4LH5n9Eucxx64zHMA3gpV6ZK2rOHV
	 swANujPDkCCw+pgQL7wh05Ux4/pqmCdmZH9s2JdDhFT4lpQ8HwaqyVLUlAh8zB7HBGdAO
	 8uKiIDTirdNI5DU9IyKxvRVbpKA5qdQN/mgkNduJYUJ5ERhYNqIvuZYtcokQ5CgvPEurE
	 dOJ9uTOILmTKnT4L1xXgxhm5OpAPKbysX6tg7mmcL45Bvz8eOsFQClwKPdUN6c6t/UEmp
	 aknWKUJ1UJCQn2I98efHbbFIbD9S0nHThrmiLGfFMmK+qDsj7WUhDJ+iyk4VxwGxpEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Reply-To:Subject:To:References:From:
	 Content-Language:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZPvYE3NicjfNMPeJ+U7pVQqXEixs03Lp7NkQ3BGGJ7U=;
	b=HtMD//HyKYfoGoZSdGk6T62op8brs3NV4omQNTJIWquFPPYYDMIqB12bjJL/jxghzeu/
	 PQ4qm1o8uuutjNmGDr/gK0h8yHcnqtCcQJ2EAqU5teAUSw6dePvAXZex2SG5ntR429Hvt
	 MLAYRz7I0M5oM8aLFKsssQxkzC7OYcJwecxGHqE3tWxIBNJJd4oLmI2Z0KemENTqFPR92
	 PKB1BY4jnkQ0o+KHQ9zTTK3ZFjrRCVzl0Zrvs24Xx3X15EsFxuTkkvsTbIqi+806HL/Is
	 0A7hZGR96qbMVDcEoW0z8WCnNutsZ0xgxV3XAs+q8kqS9Zf8FuHt0QKYFypbMzw4iPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=eJmDq0cD;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D38606A327
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9D38606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=eJmDq0cD
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-49d611f6938so141762f8f.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:02:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796922169; x=1797526969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZPvYE3NicjfNMPeJ+U7pVQqXEixs03Lp7NkQ3BGGJ7U=;
        b=eJmDq0cDc/aj12R3td0OSimyheAz3O98qsu+5Ne6u2FAbTbHTj56MYx3DQSzUfPlTw
         s0w9quMaWX3NPUW5eZXT9ctpmr5ZMbVGTUqf1ZKkapM6Sd4rjmxTNIbkOy1UXUMLXX9O
         PomjtxPGujH++uLzYKR0m/jmvNUNqRpnbbmqjMcIQeZwgHcSqvrKHJK35G/gpb/JKqkg
         NHY0Onor1NK5F4DnXv9117oTY1atPpgw3E0iPr+0mMh4LEqRw+y9gWspj2U4+EptQv1F
         PmEYgJiwcLtxhkdRjTAfLot9PgGofm7zG0qsUQvi9mNAsT+qYL6ZPhTv+6E2QsMVqK68
         YvRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922169; x=1797526969;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZPvYE3NicjfNMPeJ+U7pVQqXEixs03Lp7NkQ3BGGJ7U=;
        b=vK+dtlL1LoELxFmSxmZ6E8I9CCKZCahk3xAccLSUf492QbbhvuEbDJSxxo4L7aIaqY
         4xbqLnsDrram6mTia4PLdtqRq9aRacmkJdhvSKeJRDjxsAAH8vkYQ2yfm2EG35Uug3qw
         I1tRIWQhtm+uH6rU8JWDKu1koU7IfSNAnsMsTLZ8ON9cfF7iL1/a+JSFbT3CVUWjj6Zw
         DzcF1FOzIgo/982F12YT/Ze/AlUdXxPZOMNRtcEhSGMDZrEoPGqmDSrwY49K+mGhRJ10
         hR7AHmdZddTngxyiVF0HV8TjhF5b8FGxGUI9N8qzlHY74kvdjU38L3X5ihg0MYnD66kK
         b+iA==
X-Gm-Message-State: AB4q+uEjxNKTyg7QkDmpc+r1OxwsXhEI9LlHm55YEo6FKcrlcqWNz9nc
	Rw6YfHQ3aRHWtDRzeFJJ5SjMuy8vdu5BkUV1lcT9GB1wcJUzvAApQq/NwK88v8RCI2gnL2QlnK7
	QZcfRniI=
X-Gm-Gg: AZFdTZdb0oLQLE9YpRZY6nfr2w3NEDCL1VDqdOPMtIxZj2UxgDj9DxgJHJH7OCZGGQ9
	n+0uBurQi2TIGcKhlhTVpHyVFFqOtEIoThglT//C0KYAsNW0i7Wbkkz1Kqn59QCZwOTbmi0e/NM
	Uyide569yIZivmfwmSblPzWFVJhSMOT91Se9Kye50OrtlXFQ3DXSjXZ2YO6240EoEDVsglUp5oY
	7YI4AI1qlLmrsTC9DrM9HsFBU+LGlRv0KFILxaaXU35xy9CTY4FcGGUwV//K66/L2/BOtDj8g96
	qtLVJiuSzlnTkxA8PNerPiPZY67iA6OsEsH4XmwyFtd7iSg4Sco7tZzJg0T3gQMd5Z+SSCfKc8K
	KUnMmVrrvtNXjbGt2ycoU4Vflg8jemlxunzpRHqitKwrIUlK4BOZbijGrX2zR3udJb+0zg8M5ll
	NQc1n6amfaIoVrjE3vekkZivePQ8906OJw/fd7pJb4qECUp3PkPe3TmqQmAD/X0mMR3gRlUDeJI
	9Qd4P2QCbNrYbt5ddWyQM6XWvXHQrSZC8O+AeNKt8f7z8hGyTXIidrK0gn4Tr9UzhhqC2o1kr4H
	m52LqJQtvuKVlKaj4cH/PSlRFlM4Nr7gl1OylVpM7tKmaGY8U6UxWAJn9blf4Hti/2R0ObQnOpZ
	Wtj9pyQ==
X-Received: by 2002:a05:6000:386:b0:48c:698b:502c with SMTP id ffacd0b85a97d-4e0f446afedmr8405414f8f.1.1796922169097;
        Thu, 10 Dec 2026 09:02:49 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f1993sm13866175f8f.41.2026.12.10.09.02.48
        for <netdev@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 09:02:48 -0800 (PST)
Message-ID: <a5234667-75b4-4fae-b368-f78ef320a609@6wind.com>
Date: Thu, 10 Dec 2026 18:02:48 +0100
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
Subject: Re: [PATCH net-next 1/2] selftests: fib_nexthops: Reduce torture
 tests run time
To: netdev@vger.kernel.org
References: <20261210114219.2103883-1-idosch@nvidia.com>
 <20261210114219.2103883-2-idosch@nvidia.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <20261210114219.2103883-2-idosch@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 10/12/2026 à 12:42, Ido Schimmel a écrit :> The four torture tests run for
300 seconds each, yet they do not
> reliably reproduce the bugs they were added for. The control path loops
> spawn an 'ip' process per command, so they only perform a few dozen
> operations per second, and since the loops run concurrently most group
> replacements fail because nexthop 100 was just deleted.
> 
> Instead, use a single 'ip' process in batch mode that replaces the group
> twice and then deletes and re-adds one of its members. The second
> replacement is needed since IPv4 only performs multipath selection when
> the replaced group has more than one member. This increases the rate of
> these operations to thousands per second and allows reducing the run
> time of each test to 5 seconds.
> 
> Tested in a VM with 4 vCPUs (as in the netdev CI) by reintroducing the
> bugs fixed by the following commits and counting the runs that crashed
> the kernel. Both fixes are in common code, so it is enough for one
> address family to reliably reproduce each bug.
> 
> 1. commit 90f33bffa382 ("nexthops: don't modify published nexthop groups")
> 2. commit 563f23b00253 ("nexthop: Fix division by zero while replacing a resilient group")
> 
>   Bug  Test   Before (300s)   After (5s)
>   1    IPv4   10/10           23/23
>   1    IPv6   10/10           23/23
>   2    IPv4    0/8            40/40
>   2    IPv6    3/7            35/39
> 
> Signed-off-by: Ido Schimmel <idosch@nvidia.com>

Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
