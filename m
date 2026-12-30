Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798599607;
	b=YripMNGEY2NItQkXhV+Sv+IDjxrREnToDuBslIqZsOw3b0SJ3pHp//+TOpqj+ZLjqkhh
	 48Wl3MbhsZEGEJ2uHezEPslHddxSl0BAgM+H+4DB9aVB2lNc8qZBbDQNG6gKRdJaAf9GC
	 e/2zXVJevdBHrmfM8pqM5mZXGVz20dyyWOb4Jlde9eUHhRLh6MsTkFL2qvTV3xeFLizcX
	 8LDZaNYh+3kUhuWRnENN/LqHfsnLnKim4abubye42GMFOIqRNQI7ZnngOyw6DWVph9iry
	 6rS/+0LVnm3s7IqRcPhIStmjIePznzokT9/54OlBM2ihkSE+7KK6VMBfAWy7mq+JP1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798599607;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Dt577lsAlvvy2eB/rUla5evF8wT7kLUmwxVsxhc9qvA=;
	b=2Hz5iChRcol1ImhZbA1LR5Y5KqwQ9+8RlKy0O2N+ti6aqDuKDV/+zJDJsk/JH48jRYBp
	 36MnTw75naDGhfHU6t+LNpkOIqVs6CQt5JDcqVuQ72niWQQNyyEUHl6ApFTVt26VhIVnA
	 VeBxO5QKLqBy+e6UpuQCJ6D/veB3MLaqyXYriDB44HYHp7+OifBhlj6lzdXZjUqgAMJKQ
	 hkJDqQipadMyNSVVfqeTly+0yYQfbi8zc5fJ15xYr5NpT6U9od2nbfVGHF8A91lQ8jlh2
	 GsVjjc7W2kR+LgwVw0BaEdPDbFUnrUgMhlI4e5KVXoE94aqUgcp/QJ794231LPRADZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5uj5uyU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB89E606A692
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 03:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5uj5uyU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86AE21F000DB;
	Wed, 30 Dec 2026 03:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798599607;
	bh=Dt577lsAlvvy2eB/rUla5evF8wT7kLUmwxVsxhc9qvA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=W5uj5uyUATeSTKgDHsEq0xAvVGALLo3FMQbzmHqu31wp2I5Pb+diUDa0saFyoZatC
	 C4kJmHiuK/bvDuqlWzhv1eQwWgxhRK6zNAfgl58jyt93AqFakdts14tnLE/KcIzyKg
	 PTIdCdOGszoH7yWqa1sIne2JqMNmqX2R6c0sEeH3NcVEeTLWcAWW9waWYkR8vlPr+S
	 yP3EG4eomLgRA3nMifLwmzyWoLIHHbTpw2BlOqU+yJZ5kkbIEedGU4Ey8PD1RguJUE
	 rKCFx57okAPDkkAxG+Cbi4h7Yt+X7/2m0Fy8rdT3jnnseWI2UjSBhAzvPix9JBhzeN
	 TPFhjjAGxqLTA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79B57380820F;
	Wed, 30 Dec 2026 03:00:07 +0000 (UTC)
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
Subject: Re: [PATCH net v4] veth: check NETIF_F_GRO in dev->features instead
 of
 wanted_features
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179859960604.3248781.16024191820604145865.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 03:00:06 +0000
References: <20261224000703.2418126-1-namangulati@google.com>
In-Reply-To: <20261224000703.2418126-1-namangulati@google.com>
To: Naman Gulati <namangulati@google.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 netdev@vger.kernel.org,
 syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com, tianyi@cloudflare.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 24 Dec 2026 00:07:03 +0000 you wrote:
> veth_gro_requested() checks dev->wanted_features & NETIF_F_GRO instead
> of dev->features & NETIF_F_GRO. It originally inspected wanted_features
> in commit d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
> because attaching an XDP program used to force NETIF_F_GRO into
> dev->features. Commit d7db7775ea2e ("net: veth: do not manipulate GRO
> when using XDP") removed that manipulation, and per the documentation
> dev->wanted_features should never be referenced in drivers.
> 
> [...]

Here is the summary with links:
  - [net,v4] veth: check NETIF_F_GRO in dev->features instead of wanted_features
    https://git.kernel.org/netdev/net/c/a522a9955927

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


