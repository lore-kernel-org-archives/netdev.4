Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892590;
	b=2fSfu5N7p4jMnR4o/5NCXOvh40R8vhMIE1RRUrmuXCOLNLwLtFIobwMGV+WNNSqx4895
	 0THdkNJ6Xugn4QxVwbjR/neFAlQ4ibqlqyq+nsl3BJZ4wCR83dbsMJRps2IVed+NZedic
	 3msAy5HTEII1UVzujA2M+QfawiOzIncj/mon3NHSRmbdFYw31Ug/vbHnFLfaqcKCKeziU
	 57aEuG++Zk2ZQZZmcB3AqOSnfGutv3J1bGmhcWZvjR6BHKDrvrnlaZh2w5JEJsejSvQXE
	 HnDAF+82+xHoVZ+DlX0I+qSDAe9wX/RcwdlLPSK5XLSLXOkYhOzoKaj7mUaPws7Mq5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ODM6qyLmfRVuZt4tgIFQtUv+EtRIxnwKckSKYvE2i6Q=;
	b=GbYHscaYi5KYJG5o4XrXAeSsEjNqY1gASNbfS9m9PaiO4gqCtx8mtIyJHywbN3pPj8kh
	 D8TDhsJAkNFshTF/yaBrYmIA4ypTZ6B1HqRhud6zGt+PeKYa7l+8QyK5QB8jXGiMP8JCh
	 dKP1zE7oOHobGwdcsJwHpT0O+cu+C8yY3CDUZaGtoqO6OBzxvW/FBp1mrFs2qtQlHAMHc
	 LujnvZs6Nm58hnsto5RQPF5W9STLl4LPZSWAVPgXi0ExkT78O23CHrfHSxXbCm1Y9sKNh
	 wfrMTh0V8qYxZVvpsskcCNcr0KnatqVeEYHKj1aPy1wfi2WfoX99DtYe6V+MQdlGpQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bvg50QdX;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8030E606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8030E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bvg50QdX
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1569983c88.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796892589; x=1797497389; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ODM6qyLmfRVuZt4tgIFQtUv+EtRIxnwKckSKYvE2i6Q=;
        b=Bvg50QdXORGxKh0B2eSlVHXtEi1FpxyjkW57FbhAnZq8k2PfPHfN+3FgJ4dfXaxvzJ
         IyCWXnFFVmS0aOYncK1wsV3YEIKswpoq43edu9snq+cDnezXP6TVLscesEtDY7eKxw57
         12MTZpFvbcvJuJylCwZP2/sKhGCr0dsUlUZb7EbMXYJ3EgFD/wsFmeygcsUnL/AbE5B7
         WjGW4BLeh1hvGn9BBQ/6xTslKmXgpZPiKr7DoDtKUC3p9PGZmKXqcs7CJkYQL7QGywj/
         6+tNs+BERBP6JaGtzuFJI9ObBvJpWaiOKqSbyNbSciZpgvK62AvMdEWdrDJe3734dF+i
         2m2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892589; x=1797497389;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ODM6qyLmfRVuZt4tgIFQtUv+EtRIxnwKckSKYvE2i6Q=;
        b=Trtw30SXkNTNZ8MlNNoSIh02XbKFnpMobyuOoOiaY8/fNKEJcyuwk7dDCbz/rgBwmp
         JiaCEpyH4b8r1GBlNhuYl4qPHUwr9iNR3cJ5tRIngakMi6YEoLfpBJy3bmY6CCdKGpeG
         0PYJYNw7hHwjn8yDaK858c2mRL2tQO2QZqNM/HXoZwSMq5RREYQkjmTviG43LT5AUVCw
         A7Yt1+kBvCzmfD8F01YGS361t8pLJxpjLhenUbMS2zAvicVlzxx/kh4bjRqyEPKSocvo
         ESw05COl/hfxu181tWUNrYYFS2HdfpkRAqaIIDd9qmPdBmKNdIrkhqeyOXbYiaPpOCAw
         htTg==
X-Gm-Message-State: APuU4Z96Yd7+DtfCrNw8YckiFKuPagrJW17/qQEXxG5odwi/Z9opcC0f
	AFPQWgFcH5nY1/S/1NY8QOVIxt7z5VDEJ733CZtxw85k6F3vdKbB8NWP
X-Gm-Gg: AZFdTZcJ3/MVenyUVnG9bN5EBEwFKUcahxF1C9pE1dJzWe6R46sqoSbbw4Lo8nCWbJr
	fLvmKODJ50zGBSumz+kLeC6UQPj+fd1z5Ldde0ETTZrytnHKcbKP0KZ4/AvkUjmYNpbIr4uQPXl
	UTG9cIlUcH+2ep6jVTgD96QkINNS467kyr5x9zXeHV+GLDLuZA6vBwIbtqy25qGtq6WucqimGeL
	Pwfwph6yyhNVk6tbEAmRrdHzLmENf9cw6HMnqKhrFndv0qCHG8x0re6kc9V+73VYFtwRtQmIyBg
	ncMdgqF5ZwoKJvR6dvqUFHjYYvTQuE8j5JSJUK6/X8wEXjBlthCc6l18gEsqFy4MCe2Cc6vG8J8
	o+Ofj5aK1pLDNCuJL9or1LHkfsmFwzkyFuBJfaz49WCJIR+71XXniXn2uD6Dpoq/CN2e14Bkc0m
	69gG8uDSlpvhhqPZo5ZljRSrXrip4mv6tWWwn7mMDt5Moiu8fdCkzdrmfEVr7uPutppuRuAg0OC
	EaXsFIWSFX+rW2LJ77KDRQ15e0Lkqoy5L5HlmR+PWVed8N3Hgn6DLm1YaRJCQK+lJINItBmGgLB
	efEKt2qLfDzu1yxVTUMsZ+NgLyBks98=
X-Received: by 2002:a05:701b:4206:10b0:149:1feb:6da4 with SMTP id a92af1059eb24-1b5fe8bd535mr4728505c88.32.1796892589288;
        Thu, 10 Dec 2026 00:49:49 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:61::])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm14924632c88.1.2026.12.10.00.49.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:49:48 -0800 (PST)
Date: Thu, 10 Dec 2026 00:49:34 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Mina Almasry <almasrymina@google.com>,
	Narcisa Vasile <narcisav.kernel@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kaiyuan Zhang <kaiyuanz@google.com>,
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Subject: Re: [PATCH net v3 8/8] net: kunit: test unreadable net_iov defrag
 and skb helpers
Message-ID: <axpnnjUMGL17JbzQ@gmail.com>
References: <cover.1796769075.git.tavip@google.com>
 <7513d6f7d9255f4083973b56343ec9d7f82a18fd.1796769075.git.tavip@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7513d6f7d9255f4083973b56343ec9d7f82a18fd.1796769075.git.tavip@google.com>

On Wed, Dec 09, 2026 at 03:07:03AM +0000, Octavian Purdila wrote:
> Add KUnit regression tests in net_test covering:
> 
> - IPv4 fragment reassembly across readable/unreadable and uniformly
>   unreadable fragments, including wrapper clone->unreadable propagation
>   in inet_frag_reasm_prepare(), non-coalescing of mixed-readability
>   fragments onto frag_list with head->unreadable propagation, clean

Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
