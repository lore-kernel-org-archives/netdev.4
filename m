Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861411;
	b=ijPXleN5072U9BSxFQ05GQaP8RPPClDz8fdb0tQQ4/iUjUw7RtcUEl/phnIHT9cJsydm
	 1vtn7UYLSgaqGoik26MHGzlglQ4stj0ERnHCcHa6ZIDvvuKRJnAUCU91saX/JLl1wygh0
	 ob0A1dooVfqFYjYjl2gBYVhUqVTjP7B7IZmdxCvVvRNrtKtdjGaSseXoNPYQ598rhoQx9
	 jSBEeFtZcr+8jUYVKeefzfPLTa4KxcLb3lQcx838ObRe2v1cKIrCYEcZeYWyVSUMZ8dg0
	 AV1vUh7ZEd3RICTeWStvZBCIuoiUV/GvO/46DbaLwZXLqtkkBDYAKKBOgrjigLe6Rmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861411;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=v30zXRvdECXQCRFtQc6Yb/NZ+hRCdEjTu+okkW01V1A=;
	b=B1TMuHMpOTbK90kU+/50zJIL6/ZEbPGAxa+UQNmhG5kT3HsZGWxp1H4ACqPX0nYD+vi9
	 7CLNURH/RWIvebXJy+rHMBQsry9lwIA7SNBs8KZ4LJN7yKugHVHnfnEIJMLtdmaX4a6n8
	 MAgWjnIyFHbpR/qZAR/xU4/p4eiTL+oIxczyn70JFZi0nsoIlPC2SGE3duyJ0ZKbrxlvZ
	 wHososFzMEfjIbJADbZFPsCApRESKGsGZfzM/aCtFhozf4TAO5bbEaxEAH1luf2YrxL3E
	 5EtvuEg5f1fDGFf8Yvkc6wRufV9eiSKlR+xsGXEPNhUYTgpEnR2g1lVF6Yirj+zmVSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A42AdMQ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D92606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A42AdMQ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCFC81F00936;
	Thu, 10 Dec 2026 00:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796861410;
	bh=v30zXRvdECXQCRFtQc6Yb/NZ+hRCdEjTu+okkW01V1A=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=A42AdMQ5O7SKMautHWJQw4/2Aj/3S3sSEYaOV8EH3AAUcoAGQ97P4kcqGfyH0nUy2
	 zQyO8ZIA6ppFJJ05KeKle8EmbF8ij/gyxrZNw2IcCat5cMIK+6FHh1jn/Kyh4RSUuB
	 Ncr8k1Y0OUNPuj730co3vonLz19ZxYk3rUUd8MPuZY8TRkvbbCEXzTupjVG37YIFB1
	 O40y/yBGM0Qw9yQSKDXZbQuQP7/emrleYbOBsRGfWZkv1/J8KXszJB1wk7DiYEHxt/
	 cFMLsGNYtESchVXtiThN/qcgREAspQMyEh5qn88Cyp0PTbEzPoO+1Eo6wVJqybLS+i
	 Y0Pt3F0/Ixjrw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B84380AA52;
	Thu, 10 Dec 2026 00:10:10 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v1] page_pool: mark net_iov unlikely in
 __page_pool_page_can_be_recycled()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686140940.2709786.14575546202650703533.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 00:10:09 +0000
References: <20261204211115.3013261-1-almasrymina@google.com>
In-Reply-To: <20261204211115.3013261-1-almasrymina@google.com>
To: Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, hawk@kernel.org, ilias.apalodimas@linaro.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri,  4 Dec 2026 21:11:15 +0000 you wrote:
> In __page_pool_page_can_be_recycled(), checking
> netmem_is_net_iov(netmem) without branch hints causes the compiler to
> emit taken branches on the common struct page recycling fast path
> (refcnt == 1 and !page_is_pfmemalloc(page)), throttling the CPU
> front-end in page_pool_put_unrefed_netmem(). Calling netmem_to_page()
> twice also obscures that net_iov has already been ruled out.
> 
> [...]

Here is the summary with links:
  - [net-next,v1] page_pool: mark net_iov unlikely in __page_pool_page_can_be_recycled()
    https://git.kernel.org/netdev/net-next/c/d9d7d3c134c8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


