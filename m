Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179210;
	b=YOHJyhm8iJPTE7lRTXdidM3qOYzrEcC6+CX13tmxN43rMrRm9wRWqpg8ClO75HxmcpN3
	 aIBVfJ3RlsO0k9348Tb/WVUubbUm0+ucwuG6lp30XAJsplQ98V8QpNf1F8UhygwQc6oE3
	 k3Oezl07UCWx5/A5iOi19yhDQJxGyzcupQqQZAEfydsdFr+oVAWwlotc1aBKMy4FyusGv
	 3loL600/Zc1E98GYKY80nBBl0/3NUHdPpjE39qV1UUn5UXT4p9p78Os6pAykGIJf9rBtr
	 E63HGeuq7A1Olik/m2EizmC56YyuYd9/R/7UU8Vm5XgfhaoyIec6P/QFQ/TR2aZUfjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179210;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=xpXsLpV7bTwuGh2mkG9xKJOasISD6LKaK+qiTA/c7WM=;
	b=PAKB1JDk7ksY7aIrwIMPe27n2D2qfkQ59D3nBeq3UlImRMXU052vkrLMFY0ZzbBKEwfI
	 NMc+tO+XfladKe0YSv1Pesyiwe6ohQB8zUYHKY+zBuYahcMNo+VwnYlUIim09On2MYIHV
	 O4aNRkMZ0v+K5O3TeCrq7geRMp58IHO6h/RXe7Piwx//ge3LrAsacoNE+u7KrJxafYL4t
	 RQnY7ZD2wsRGMCDnA5Ki+ovfryv9zgQq8agR4+nJDp+jUG1aNUf14QboCvrH74dPE1jE7
	 1mOjQcdafCHVbe3crFxmEAqzvC4+KBHHFrZnH7kUrqrfpC0KiRTWY651dsObJIPsCtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8xeTGGO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA08606A692
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 02:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8xeTGGO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 657101F00937;
	Wed,  2 Dec 2026 02:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796179210;
	bh=xpXsLpV7bTwuGh2mkG9xKJOasISD6LKaK+qiTA/c7WM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=I8xeTGGOQFA8BT9qIgsss83eSJtkPkK/vdlWdES9Q8t7S2YJyRcmjbMczQFMUdwdd
	 ov5FcSnFjOR7dHPpVVjbnfnebhEIDrFFUk4RGaN5bFhM8mZiiK2Xh7a3V2twdPghZP
	 vzgMBUp6850cdB8j22jY7cSe2JgE0PMus3V1wv1kA1j2HSxDYf7OTFIUc9cBte4btF
	 tJfxsASgSUO02rD5eWxzIhuiP9Gta/GBrFDrIt8USSc05nxz2zXl3J+b+GMH18j5Nu
	 RTYAhgb7l+AgFr223djIdS2c4wsmDLdnu2av9lyTrlXcBo1W3JM1FuhpTNZVfq3twv
	 +1eoVBr6desPA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 5A4CB380821E;
	Wed,  2 Dec 2026 02:40:10 +0000 (UTC)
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
Subject: Re: [PATCH net] ipv6: skip walkers of other tables when a route
 leaves
 the tree
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179617920899.1132066.18410070591599814111.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 02:40:08 +0000
References: <179561512100.3216623.16734853197511150282@gmail.com>
In-Reply-To: <179561512100.3216623.16734853197511150282@gmail.com>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, dsahern@kernel.org, idosch@nvidia.com, willemb@google.com,
 horms@kernel.org, tgraf@suug.ch, cenzhang@linux.microsoft.com,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 25 Nov 2026 23:52:58 +0900 you wrote:
> fib6_walkers_replace_leaf() runs under the tb6_lock of the route's
> table but checks every walker of the netns, including walkers of other
> tables, which run under their own table's lock. Such a walker can be
> anywhere in its walk: fib6_walk_continue() sets w->state to FWS_C
> before it sets w->leaf, and the walker of fib6_clean_tree() starts with
> an uninitialized w->leaf on the stack. A route delete in one table
> while a link change cleans another one compares that value:
> 
> [...]

Here is the summary with links:
  - [net] ipv6: skip walkers of other tables when a route leaves the tree
    https://git.kernel.org/netdev/net/c/5e16fbd6c96b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


