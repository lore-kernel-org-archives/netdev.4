Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869824;
	b=sbAr6ZwQTpTkkxPRR2XUnTv/QjPqoJnVnQjuBT/F0tGjD36cZ5XYdS/vi1y7Fu7p3Bfo
	 QBxRGGSM6rJBkM+WwjteTyY7VGswJ/AZUzs8iQ/wfsteqe3UYKKAMBSlvWI7+dYVmOcqo
	 hUmx+Wzd9IvxOxUkqkBAjhaq1s5om8lxZDLiOBn/B4M7VlhrR4+E3ysSoTUuH/M+C04Pi
	 Mg5cYQ7z12fKTErw+x52XEdN5LDxgaIm+aF4lO85oSsSt9DzLk3fdlz3t4UxZZw3+uyIz
	 qUtcxpQyQg/PCcNMyM34f6XzwOda5a1xXeemw7DvIJaeNBZdLFzyAYK00V5ZCK0ecrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869824;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=i3Dlv8yOhFx/1MbeUIwZ6GApVimAX+sdXYK8KXYuuW8=;
	b=izK7VQSJxfE0WzH17xRPOnxT72ORpmmj6mA6vOhOFccaiQp/CbgbfuE5RUvEbL7Og/9/
	 hcFlY4Powg4IxZBxV3rpvgCQneranojLIkA7fzB1iHX5l0qxU7mcTDgPIPnqkA9MMQ8JK
	 V0XGJ2JCPp2430Lx5DlNJn8asd6XrAuCCT9+XpkYZ/6UYYKLyCOqLQ0Pir4ckODsNIk9s
	 DzMM8Ug7mz8CO0sl5sjrdJfdmqbrGq/GAeuuRhimbc8GFolgFro0TMmPV1NDtT95EjZaa
	 +Uw3g6Is2geaLqIFloMTsVyxSv3SkVN0kgyrAWa/h+zS9uotpvj77+tjmBQ3MAtLDWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0YeYaJj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88458606A691
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0YeYaJj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28BB31F00A12;
	Thu, 10 Dec 2026 02:30:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869824;
	bh=i3Dlv8yOhFx/1MbeUIwZ6GApVimAX+sdXYK8KXYuuW8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=e0YeYaJj2h9p9shoaWwfnJRjS6kozMiDAL/wo9d7yEWbcs1pMhA2AEvvD9ojGmdfa
	 sOt1D9cie1S0Xlkmqynhl9jRA2xSUDagnX52X6ue/Zm7TYNm81mrp0MsRiP+y0hLR2
	 X20/VwqPO10ZEo/TPxWHhOBlq832UbVWPqfTnK/CXxRKaSW1DlIFT0Zv/tcwDbOT6K
	 KDv6r6ajE85eAFagZFX4hRHAI9vPZysLbYnax7zQ/zRC3yj93nC3KChra2WuWEpj9U
	 C6LWEt+Z0fiwkktAzLdDEluN9cD9yP6T5gnxKi+nhrSrp0JQtxs9rKXF6tSKwGGQeZ
	 dhmv/BViex4+A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA2A380AA5D;
	Thu, 10 Dec 2026 02:30:24 +0000 (UTC)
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
Subject: Re: [PATCH v1 net] tcp: Don't call fl6_update_dst() for non-NULL dst
 in
 inet6_csk_route_req().
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686982264.2773679.181380779848065739.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 02:30:22 +0000
References: <20261206235925.1399136-1-kuniyu@google.com>
In-Reply-To: <20261206235925.1399136-1-kuniyu@google.com>
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: edumazet@kernel.org, ncardwell@google.com, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 kuni1840@gmail.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon,  7 Dec 2026 08:59:21 +0900 you wrote:
> When Source Routing option is set, fl6_update_dst() overwrites
> fl6->daddr with the next hop address and returns the original
> final destination address.
> 
> ip6_dst_lookup_flow() receives the final daddr and restores
> fl6->daddr.
> 
> [...]

Here is the summary with links:
  - [v1,net] tcp: Don't call fl6_update_dst() for non-NULL dst in inet6_csk_route_req().
    https://git.kernel.org/netdev/net-next/c/b7b90487e6b4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


