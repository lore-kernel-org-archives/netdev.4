Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922253;
	b=KjUGldK7UCp7/3MaWUyEXMq2W7O/9QClAZrm/zjiDS2W2yI6e1+jZ2JGzVNqSS3jlP3k
	 ylzyRrPFY3Th4nu66wWynK4ib1fA8vsFoXeL0yfEO/6vZJXb6a4yTKwjStuEKnd689C3Y
	 YSlw/ZWlQA/5GIsS5N6qxC2IIKIHdGwvX9cmtmYe8dFM1xF1Md1Tals2Rm/2TrfsrCC7X
	 4IkcOnsKPYda5gXxTkOt10Mecwkm8r7aVgBpZHT5n9AjkeUISV0d6VMWR4m7+54k1TjW+
	 2X4S8vLQG4h8+E+yovFyw7kHaZNLsC5O9q/lcORIHkywCXETZTuAtN6e59a1AJkbWzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=5FK0PhShBreRel4cFJuCYMwhKtbchB3+z9ZKpMGYJWI=;
	b=NHzZ1HCbqAsG+lcSgPu8Ct6Mg25mEwmMQABZCug5EfWlUIN9RfnRrpBJvrqzhW8h1t9r
	 RLBCTed3GIRDI+Gljvb5wvIV4WutkcivvnxzWPGXSiPZObuu3L7bjqecLG9s3w/mf5fMs
	 BRs8PT7SQO7JP2vFPT0274MoZ2lwZ5tdql86miZ/QshkhFpjDarbZwPgybWZE4LbyrtCe
	 BPmOGb968SU+MfuXGpEqwxeNMtPxWGRiEhDuG+qHkhUscl2mJD+02vcOJc0wO2CgKpF78
	 fc9ZwAeYZA/VPZ1hfdKGB6XxXBWFz1idH9YG+54tC0NwEgdN86CUE5zPd1RuDucpwWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=hEtmbAAA;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29803606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29803606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=hEtmbAAA
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb995ade6cso21005e9.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796922251; x=1797527051; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5FK0PhShBreRel4cFJuCYMwhKtbchB3+z9ZKpMGYJWI=;
        b=hEtmbAAAFtN0VVAvrg/Jr90f34PtgJL/xoZxFxyAyeeXRjS4lGrfQyLa4EyC/goMzp
         SfCZwnb/biLdVavKQUwBzzUadSP9tK0SvbqckqEOsTADs122HfZ3VeSCyAfW9R2+6StA
         fnQKRCV6S/M4jJzLKgLEXX7ICEHg2F7gk1MuAEC2iGY9Q8J7LfZChSwrwew+eO5y8AUM
         2hkPsM2JjI6C0XLbmgcjcNOZFeLWFwU3fQSdnmNQeyI6HtOjsf/uHSkcfRL6z5fYnYR+
         Smv+f6GIxLtPRuR1ab/kARH3bv0GTZfkSw7UU5wBhrVJXTGRTKdTsmi6qGuunoHK2GWn
         puvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922251; x=1797527051;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5FK0PhShBreRel4cFJuCYMwhKtbchB3+z9ZKpMGYJWI=;
        b=XsRtK9pN77JD7nDB84DEIp/xnM7twSV20Gxk0KstgAvSg046hiLjrHkVoWPZk6AEU8
         8Y0PXfyC3nIMKHsE/s3hG2KQM/7bCR9WUFp3ejYO7hN4tLy1r2XODJMtTXTrTUWnKiDJ
         WUv8gs3lQ0YF5+7PRFu8REKGOVFCxlQF+mEfitsUQpHU+mJ7rcwLwDJjqN3fcGr+zXJY
         C6voLkEe93WpMaEHUeaEXOrs4idxXTklwVe/976eYD4cVwFlAfnjyZSFhwtwWuNqSkkA
         Ewpv2o+yBlds2esBPGBP8/nIHFHnVn++9GFCtGktSdp/t5afBdgoId1MvlW2KBxxv2rA
         yRuA==
X-Forwarded-Encrypted: i=1; AL+hErF8XOo/73bvpmKa5uB4JgqfzYVCR6AYeUVNghMmAgVAjsWWxq7iZFaPC1VxN9eAcQj7k7U1sb0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uueYSptkcKTXFnuxk2UdQMh21Gr5AzmGOJg+gNtf2CqWSU4jl
	UkJKs/mOCIbh1ugslZdojsGg542vnVEfKKP1UOCVQ8tKL6nQe1PuLs0Kw1ApydzNPMQ=
X-Gm-Gg: AZFdTZdS9nW1gmLy+7Pg0lWdYkn7dzHcSOHkLQod0n949kPHg/8lkGSAU1B8Fd4tv7F
	uy5JpKzOi80cxL6igLaEHBLbuSfg7hbqncCMkISvFPgpHq9hDt8f6IubtmahE7wwBKjnY7gBUAD
	sXQydJvKbXJrZKvKVCOkE3PkRHqbZlT4qiz2JUtXJSerURQs8B7tk8GUjB+G0wrVoYIdn+RBbS4
	j1yniBs0jcyL1bUnjnvpUX73kZ7BOV5MQeOakis7m1oYZLrtrA7lv4q2d09htbP/m7YI3LUm7wy
	vI7Fha/fxAvJSrAX7aQdBzpku+4S5Z5TnOOab+z6jxl2eDBI+d8NfIuIsa/7Ww1u9PrNby5Rqql
	qXFAG7TLkbONnL1PnTSrJiS3D28E3baEbBv1K1l0IliHhbzU/S8YPZsNZ+QsedUqWrIjFZoRPIf
	jSqNgM5PGW58h+J5ojnCfnfTvcJvDWumqkP4nGBTgJT1KB4JQoCFho8EEV+PfogzEp//LsmETlZ
	i/pKPoVyFM4bIDAfQv0IGurCEum2uRYggIc9tuFJw/JOrlY4jPzqWn21eyMQ5E/hKkjgbwq7IUu
	WBi1++xu2cLZJFloT5d5ZftnBkMqPk0ZarWM0jSepewacSbW4fd8RCvAx4gXzYOBuJlAaCD/rdo
	OvreiUy6qjq/bJMhYCyShaMrJqgo=
X-Received: by 2002:a05:600c:5909:b0:4bb:7ad8:99f2 with SMTP id 5b1f17b1804b1-4bc277f7bf1mr405975e9.0.1796922251492;
        Thu, 10 Dec 2026 09:04:11 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc26e64346sm2973835e9.0.2026.12.10.09.04.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 09:04:11 -0800 (PST)
Message-ID: <b1864d32-e2af-496f-9526-131547dbc554@6wind.com>
Date: Thu, 10 Dec 2026 18:04:10 +0100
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
To: Ido Schimmel <idosch@nvidia.com>, netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, willemb@google.com, dsahern@kernel.org,
 horms@kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org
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

(resend, CC are missing in the first mail ...)
Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
