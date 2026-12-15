Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295295;
	b=n5aN/E4vsDVSzcFLrMDetsnQlIEr0wbkZ4zLz6XFPqV7lrWN+J+GbWZrxyBPUffz6nKi
	 apcpIRxIWr/mdHLVEyQ09ohnAircK08YgG+rX0J2Skfg/TRfAd1rewu3QATZ26JjDHIlv
	 qQAAxOiixleJE6S9/CLn5RqvOUtFG9RrmOat+cPhtb+mvFpqJRJgyQEIwmMr1TQD4PFTe
	 A7Xwu3xOCqJT8yfJsvbM5oeKugxr57/6oMWuIUQ/L4IicUpgt+de9CqAcv3kLVfmr7JVx
	 zji/w4+Rc5SjoTwU74zEwJ6qlqq6Km1kPRdl7XzguT3HewaY6zvIDydD+xqWHXhvB5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295295;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=k+fsFEZpTz79Zeg7OGcEAX4pNLlaQZGStbFbgzD7GGE=;
	b=qqr6yIT3c21GK/purebCXRdtO6upvEaclyFb3Sn4OXqFU8MQ3Sz8bOpJCCReBGNiNy3g
	 Racx8hf2tAWPOcxz49vNtT8073+eBZxpSfaJrzkKwkTHZ9o3jpRXPt0HxAbnGdQ/gb/f7
	 tIzkHUAdnUaYeBqS+zgspTFH+K+20Dp6vtvS2jntX2RVYT9ywzLRu67oI/GfFes+v9xy6
	 gyc0v0RLxUL9Nyw/LFEg0xmtmmxmRXOsg7xmsAzvAkPJELBJaBP6PBPDx9iym0PxQOWKD
	 OLMmB+TzRr5Z3hlKfpMTce52gOmZUcyzjmBnbDG3IzQq9L6Za1A0Iz03LgoftqQmorw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X8x12Dap;
	arc=none smtp.remote-ip=95.215.58.156
Received: from mta1.migadu.com (out-156.mta1.migadu.com [95.215.58.156])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2AE3606A322
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2AE3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X8x12Dap
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MN3cSkgrNe44T6L0PGkUEi5+sGqVc9I2jpnJ665TxRM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797295292; v=1; x=1797900092;
 b=X8x12Dap4YqwRr61dUhFFZJupXmnAWm2cn4af3V4F4lddfOMyEb1RNR62lQTZdQAUAigyJL/
 tAFlIM82uIxk3JejMVxW+uOjdbCP1oio8sbySv/ujgrLW01sgCvSuZ7Ahf3vY2oiSM0eigJTrgd
 QSbNnoCllHLf/1RkKhSJoBLc=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 1806d1c5815903fe;
	Tue, 15 Dec 2026 00:41:31 +0000
X-Mizu-Trace-ID: 1806d1c5815903fe
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 08:41:17 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Stella Stamou <sstamou@redhat.com>
Cc: davem@davemloft.net, edumazet@kernel.org, horms@kernel.org,
	kuba@kernel.org, linux-kselftest@vger.kernel.org,
	netdev@vger.kernel.org, pabeni@redhat.com, shuah@kernel.org,
	willemb@google.com
Subject: Re: [PATCH net-next v2] selftests: net: nat6to4.sh: clean up network
 namespace on exit
Message-ID: <ayCMrZAohDvgUHSP@fedora>
References: <20261211170758.91995-1-sstamou@redhat.com>
 <20261214140518.72466-1-sstamou@redhat.com>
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
In-Reply-To: <20261214140518.72466-1-sstamou@redhat.com>

Hi Stella,
On Mon, Dec 14, 2026 at 03:05:18PM +0100, Stella Stamou wrote:
> tools/testing/selftests/net/nat6to4.sh does not clean up the
> created namespace on exit. This was verified by executing:
> 
> ip netns list
> ./nat6to4.sh
> ip netns list
> 
> Fix this by adding a trap on EXIT that deletes "${NS}", without
> overwriting the test's exit status.
> 
> Signed-off-by: Stella Stamou <sstamou@redhat.com>
> ---
> v2: Clean up the network namespace inside an EXIT trap instead of
> directly after the main test body.
> 
>  tools/testing/selftests/net/nat6to4.sh | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/tools/testing/selftests/net/nat6to4.sh b/tools/testing/selftests/net/nat6to4.sh
> index 0ee859b622a4..f22c608c950b 100755
> --- a/tools/testing/selftests/net/nat6to4.sh
> +++ b/tools/testing/selftests/net/nat6to4.sh
> @@ -1,8 +1,14 @@
>  #!/bin/bash
>  # SPDX-License-Identifier: GPL-2.0
>  
> +cleanup() {
> +   ip netns delete "${NS}"
> +}
> +
>  NS="ns-peer-$(mktemp -u XXXXXX)"
>  
> +trap cleanup EXIT
> +
>  ip netns add "${NS}"

Nit: maybe trap after adding netns success?

>  ip -netns "${NS}" link set lo up
>  ip -netns "${NS}" route add default via 127.0.0.2 dev lo
> -- 
> 2.56.1
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
