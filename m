Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179219;
	b=VfQrHDba4Ovyj2CuUXcCQ77GmeJUXX6V66KEZL34xLYEeCmiQ/w/KMzsTGju3ciZaeUT
	 Yj6PsFo716D5m36PYnzd5w7A9xX0teWrbtbxACPg6nkW1SMEUfCoOx5Zp1a7RvnECQ2xU
	 Vr1TYOk2/i4ET7y8E6LpiBY8NP8UhcuOOOoUGd0CcRS4i+jRn1c1pLQc0whn35JsF4EWM
	 tC/krsLrj1jlIjCV9KliqBuQiMJuA6t0wqhMY62Jb2mEBnnxe7sPpzR5XYP0aPNYpvYv8
	 TBuYfdKCKZ3Y/Z54FPLdGXBhUE8jV46A6h/bUFRKOl+S7blbDeiKb68Up1w/ZrUtUMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179219;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=BNSlrgeuXCZVrUC1WnTQiUEeTz4GIhof4yw333hZrNo=;
	b=o/4LJnRSv2eBUz2KB18/aqkjz40ptUyDkPf1KFw6MjUXvfRAfVUYoE07GNgrZb6xlzMA
	 xGClgr/Iluql4nLiY5UMqEo7LgFiwKhncajmcePhfkX1H14LnkHt9/K6e6mFCzZsK8Vyz
	 axbSqcRbZk8yTBGAHmG8P7JeG5iWDPymK+lmm5VLF0jt13BHzgMOFtr7LnLNJ9kildiOL
	 TBLc5O/EIWSkoHDANmhEupA6wHpSCDYadwBEgm2/FOH89bh2DpQSnA+nYO781QR/HySd6
	 Y/xCevwQ8PigQJcGQLtTfJnxLty3rdKWAenO9QBmp2Hnpcgr7Yv5IfHBIhumqidTL7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbDgVx6W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C46606C3E4
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 02:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbDgVx6W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FCEA1F01578;
	Wed,  2 Dec 2026 02:40:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796179219;
	bh=BNSlrgeuXCZVrUC1WnTQiUEeTz4GIhof4yw333hZrNo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hbDgVx6WyrrnC+Nrrg1XsWNhH+zAAV2LVfYxmYefjJvOYFoN3JVKJCcr4hDyYpRoo
	 kB+T7imgWLwT9xoxVVNf5NGTWLQ+97KMfvqCDL2CXpKozFmJLwJAReA//akoPXhMr9
	 3M+KlJSLRr5RgYAaojUt0zrDWPIazLXVHDJXnucRlUAw0lpvMR3AxSq4gPyMiId0Dr
	 nIhuz4yRuZlcTVxTKqz3eKYsiXNMyxe3hKQCpksgO+tfHdAoFQiYh5PeeWjCmdIzdQ
	 bV8fcZCjcDv/k3hB95Whx7+7zdOV5m07Qnjb+ub1qg/Zx7U8y2HdUtNMRiUX5Vy5rD
	 E83nr1GT1ZF5Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 346AF380821E;
	Wed,  2 Dec 2026 02:40:19 +0000 (UTC)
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
Subject: Re: [PATCH net] tipc: initialize the whole connect retry delay
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179617921774.1132066.5592403342223305670.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 02:40:17 +0000
References: <179553307367.1670514.861086873017775410@gmail.com>
In-Reply-To: <179553307367.1670514.861086873017775410@gmail.com>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: jmaloy@redhat.com, tung.quang.nguyen@est.tech, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, ying.xue@windriver.com, netdev@vger.kernel.org,
 tipc-discussion@lists.sourceforge.net

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 25 Nov 2026 11:05:02 +0900 you wrote:
> When a connecting socket gets TIPC_ERR_OVERLOAD and still has its SYN,
> tipc_sk_filter_connect() schedules a retry after a random delay:
> 
> 	get_random_bytes(&delay, 2);
> 	...
> 	delay %= (tsk->conn_timeout / 4);
> 
> [...]

Here is the summary with links:
  - [net] tipc: initialize the whole connect retry delay
    https://git.kernel.org/netdev/net/c/b978a3a745a6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


