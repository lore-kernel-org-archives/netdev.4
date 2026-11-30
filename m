Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010617;
	b=2WbtYsBVN7QuJqJot0DYhl+GzGfFF5C/PLK4D2XSdWdwk3hqPLHVoCNgZl9fk9ffxu0R
	 ekMieJrV6Sa239PIy/J0AsPOIcQ0/svxbeqD/76PzJiF8dGxOyI9QX15ULOoshAjGW/JV
	 NZ6UPuP/UYjMjSXvj9pC8+jj9NW6OXUjy2QQGD9ZQIWYsH0AiXZ0HtQxMRV7AuNVFiNX7
	 R8iJ6JR7RG4FfA7bS2ncviieIaeLTnYN1ksjuP1scJV4qxwJUX183Vj6sasr8YJ5fvDM0
	 u5NsU2E0yeNKe3HyBoUNgp6hwvV9cbFEJXFwi5aTcLE0LRTaY18lBSK5b39s2/tA3PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010617;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=wUIbLp4pnHwvzLBqtcRpGIaCIascWAHfZ3+uK0n1hCI=;
	b=cx+j72+wQRLjHnOQeQQDYnEA16zmfHQdqPdfO8Fv5nqUp8DX4KPohU/MOwwWpOQK/lv0
	 m6DHkJC81CEEIQIs+50UxW3l14dIM+NFwC0SVecXKhUIvzuQERsyJINykfizqtjbOC/uX
	 VdXX6wgoepgW0RUvBWRkT3bvVzId52nPYq4Dq7vSmPlbU3Ga2cdOjTWGKMQS2ldZRBnVz
	 d3K4euTYhcrfHYaDkWa4OCQbdjxKvLPSbygZqzM8+iHCquoDMOHbT6CZdH023ut9PPyC6
	 fBjuyny0OsW6wAKJ2QAbah/TaPJXO5pc8bpCRl10IXWlmzFMEv28SXjrHzbtdh4hrdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EydSFoCk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42480606A338
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EydSFoCk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B96DB1F00896;
	Mon, 30 Nov 2026 03:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796010616;
	bh=wUIbLp4pnHwvzLBqtcRpGIaCIascWAHfZ3+uK0n1hCI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=EydSFoCkNaLCbKumna9iAbw6uKeuK4sXGuaQ29aB9H/R6DHLq9P5jwQ++addOSSgJ
	 d3F8uCz7bi45WYaXn2Y6HE3oUcvy6v7xrIZSCXu3IpJbq4qaNTsb+7Px6RbEFe6ynO
	 Ehtxs7o4ItNEjuQZgxy+VGaJEHwFfnzI+58O+twTP3N4gGMGtsgjRJ70dnDJWb/ENQ
	 fgCY8M3yq/Jy2wfLJNEfeNUAjUUwBTLW8Z/bF7cNI0smpbhQThYyJ3fXqv5Dc/UT1/
	 hUtXkswMZymLuqxHY0zZaBLSPxcn238jNjkiQ8cMlDdrTsl3An3VXdicbdY4O0uGeK
	 SJqD4Arv8Yf0g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE7D6392EA7F;
	Mon, 30 Nov 2026 03:50:16 +0000 (UTC)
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
Subject: Re: [PATCH net] net: tn40xx: terminate the PHY software node property
 array
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179601061524.3033121.14981100596347054153.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 03:50:15 +0000
References: <20261124072646.3438910-1-tomo@flapping.org>
In-Reply-To: <20261124072646.3438910-1-tomo@flapping.org>
To: FUJITA Tomonori <tomo@flapping.org>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, hfdevel@gmx.net, johan@kernel.org,
 netdev@vger.kernel.org, fujita.tomonori@gmail.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 24 Nov 2026 16:26:46 +0900 you wrote:
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
> 
> The PHY software node uses phy_props[] as its property array. The array
> has three entries and no empty entry at the end. Property lookups walk
> the array until they find an entry with a NULL name, so they read past
> the end of phy_props[].
> 
> [...]

Here is the summary with links:
  - [net] net: tn40xx: terminate the PHY software node property array
    https://git.kernel.org/netdev/net/c/274e154322b0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


