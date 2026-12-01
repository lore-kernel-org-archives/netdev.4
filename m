Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144355;
	b=l/w+qXSTikv76QcL8X6aVq39eDbAT74ZtxpBPi8ZIcqCcSwIHevZ7qseerG443ro69qg
	 o4tuY6tPnV3WB6ozMFjOCUXIgJ2x55Bsyx/E+iGEkOe1WuFH8jtgMmeLj8k7/7EMd6EA/
	 wz5NSTBlVYpktkQF3ahy546WcFVmxWLAK1ooYmLwjeabRPNm6FMoWu+Bvm+tB89nSbc3X
	 MOaLlTNpP/aImYAQulBDVCF0Bt0QaRu3sQm+ma5V4pDUV5s/axkyCNvntYHQk5AYOl6XI
	 ixofHXLBj0maPlY+lvIwKneCE5czANt6MzzMiy1G6TtokFQ8gBcWVoi6x30dcsyHGGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=CAkuYcKriMdxTBEfT5dlhckZxWJ6Fd5R+bPaLSyZQhQ=;
	b=0+xfHGdyjdJ05hmeyn9pDg/qaz+0KjLL1Ea6LBOfTXEs3JkAB8OwQ3pDgx4K3VSRE33o
	 Y5T7JHkL36Pr3IudcDMuSs2WGtfGz1tuvu/EG7SQbsXCzM5LUiPsS5CQuP5BaZ/xXQlRp
	 M3KwFc0RXWPOpmpERum2qVMRgMjrUC+kEHRH6egtNmHAo2fbmxuvT+bKC9HA/z/yZd6i3
	 Mzdg/cx6bN19/5IZC/ZhLv4JNA5UA2ZMqnOdMqxPdAhQxHAExH3fFHiEP3oXkpPt92fOI
	 aqcLGy7/KSeJvHXBp+TWKpoz5mLqFgGGIUsz0jhb7BkKIpri1IEaFhWFIF4ku7AOxiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=EJNeQ03f;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87AE7606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 16:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87AE7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=EJNeQ03f
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso27506905e9.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 08:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796144353; x=1796749153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CAkuYcKriMdxTBEfT5dlhckZxWJ6Fd5R+bPaLSyZQhQ=;
        b=EJNeQ03f0ALuHOiPsXkedWP41N4cn80x+/xQA11uXIv+T9oM6AsbdT5NyHuXsBrqFA
         GcOa+0FhSRbB0TjqJTk51Qc/7hk/YQviTJlSlp53MS3xVj2r1licQDsixf4rlPKeWfqf
         PbIlgaCNIzzzmUXTtSLkoOjC7YR0RBSlwLQ59xIh67pRjtAsLqn/iQUUBjLZCTA9UUPr
         8WJqtiM9um5DzRw7eeZHh93vtfDMHduwqe2RW7qu7wF888CYWFGiWy2VBbu6snqpyJVS
         We/PZXSXOh5BucCo6y5WF53YYSLW+lJMq8EgSf4w9I5RMDAcJcyfjs91Upye7Nuf9hTX
         qdqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144353; x=1796749153;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CAkuYcKriMdxTBEfT5dlhckZxWJ6Fd5R+bPaLSyZQhQ=;
        b=ImO5j9W1n5y6Jmno14z+FI4GxF5YghyaaQ7DKLE4zGDZdPS4enf2bPvTSurcnc2OEc
         3Y95549l6+s7oj+oaoAfNgtvII5wydMZdKlSc7N6XYiKdbB7MGIHoPN3AGtq1Ov57294
         vKZfZefhKTafpWApviuO0fBBXVTMm8jdDogfYO0JROkRmp4Bu68L6qdGYIlH7h7p9zuG
         HVCBJS+RYAllE7r390D0vYvFqnHx5rwDTeruvxqFkibnLl+V7IdbEvatzshlu7/ZhlHk
         CACVt5e7Vfs8+HhGVMQzN6rYe+r0f0tJPMVNcV3f37bRBN2oa5ZOOH7qa5EjZNp+e+qP
         XhUw==
X-Forwarded-Encrypted: i=1; AL+hErHlKxfXmcHCXKmvp4zhHA3LsyCSrH/51eCzghW0DRht1dGvKXdwtH1sdOJN3TTxDhm9Ewk9Y8k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sO6EhcRGeDMEzRYPcHIWKNq6E0zytpqR9+zOIySGG9kfBT+Hf
	t3JGBcu1Azv1nG2iINYRvhCAJTqGtsZHDHd7xWeN6Y0626fhGBKfn6MRD/ieNJZseQo=
X-Gm-Gg: AZFdTZdTTLQN/7EYGc115s3JUc1PkOSvQlTB6XNkOkC45+J5OWHVqMxR4xvRKqkum0n
	14lzx5j+fpHsu/G3xk/tzfuqrquJLYrzwWeQK3gaBprWJHTy4E6GH+u7R5Mq/DQCv3jDbjlTgue
	40yhAkr3NnxicfKg/XJFwxzzBNHV+OXw+fhUZGFnOctOCpyGf3C9Uc73huUPyW9ter0wesD1Cbd
	0biQdB5vAYtA5tZDFSZgUJPsj04mVSA2ZNCPrg4FEdthPCLyCX8lYNfUM/kVtKW5w/5uPEA2SoH
	mSqRfLLNW4XYt1E/thlQ/eyBhJiBe85W/9ex+s3l9RDrE/tCg0kgHNjjZfJe0NNZ+DKeFZMtu/S
	8nNabKYP2p6kUPU0QtLUJZEwHzT6R1f3JKWonpzWgJFZxLD/NO7GFdBMVhUlGzlM156C9ZIAqal
	dRpWvW1e1M2GRtr4vY8RpoSKQURdGJm3QNQ3XrLqv7S/ZPqTuEYF6Quz+fhJiVNQyWwz9fU4iUb
	+EzWeA7KRH1nwFPupOnWxtNBkqcSkhWuR4J/sGQsqJuklNeFqt+EzcufyrwkDa1jOrh2mtf8Pkd
	lZ1PyL+aPkwgJUr+N6B0P52ui9uqIaQed5Ip0vcwvo7qdPO6kb1Z16rQHA7hkLYxQJFVX+hj56b
	fgvcn
X-Received: by 2002:a05:600c:34c5:b0:4bb:bf7e:e264 with SMTP id 5b1f17b1804b1-4bbbf7ee3c5mr203063165e9.2.1796144352845;
        Tue, 01 Dec 2026 08:59:12 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853c9170sm1080082225e9.14.2026.12.01.08.59.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:59:12 -0800 (PST)
Message-ID: <8fbd5150-50cb-4092-b28a-3647dba61d11@6wind.com>
Date: Tue, 1 Dec 2026 17:59:11 +0100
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
Subject: Re: [PATCH ipsec v2 1/2] xfrm: advance the route generation when
 policies are removed
To: Ralf Lici <ralf@mandelbit.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <cover.1795797791.git.ralf@mandelbit.com>
 <3c91d1fc49e074fea1e87a7fdb8d4157fc42b342.1795797791.git.ralf@mandelbit.com>
 <2027ff78-c342-4ab2-a289-c343f0c4a457@6wind.com>
 <20261130165103.526794-1-ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <20261130165103.526794-1-ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 30/11/2026 à 17:51, Ralf Lici a écrit :[snip]

> - xfrm_policy_delete also runs from the policy timer, in softirq
>   context, and for IPv6 the bump is fib6_flush_trees, a walk of every
>   route. Policies that expire together would walk the FIB once each in a
>   single softirq, and both policies and routes only need CAP_NET_ADMIN
>   in the netns. [2] turns the IPv6 bump into a counter increment, but
>   that is net-next.
> 
> For the last one I see three options for net:
> 
> a) defer the bump in xfrm_policy_delete to a per-netns work item, like
>    policy_hash_work, so that expiries coalesce into one walk in process
>    context;
> b) keep the bump synchronous, as in this version; or
> c) leave expiry out of this fix.
> 
> The first option seems the right fix to me but let me know if you prefer
> a more "minimalistic" approach for a bugfix commit.
Ok, let's try this option.
