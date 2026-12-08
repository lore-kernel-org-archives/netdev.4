Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719809;
	b=JMHhtFCIUcWzXyhYaQZhM75FJXUc+HI9QHLwcFHQ1d6XsekVITRhJfdXPcojFPevxXBi
	 545LvQhlewSlb1bU1RW8YiIsJGor/bDpmFaajjYY6ozuG6d0zkdfSdJeHD5dPU+PtOr7I
	 rv5WSS+qlccOQ5AL4iYREk2D/1yPhLN+9yVh01E8ZB23UplwA2nBUafvQuTO+Xr777SSW
	 wZvu13y/l/7J1spHNoZ3NguhPno3piF8tNXGjjzl14XExZN+ojCn/7Qixovmdm0SAFGaM
	 itA7d4/cub+DNBeoMwcFfv2QDrcMGk3NJXlo0bMJaaf5sL6XuPeQBohLexI288rJb7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719809;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=a+wlDTFz+Zw8LepWjXvKBBG90faQDzFuDnTdTc1NPTY=;
	b=ZvbWGkIVsV2vb+qL+A9hGbeLP39yWEYUQ9Q3TCBPG0AqQ2F9fZ6NnNP27cHJYDZ48uXL
	 Lj34viJI3ScU0C7srsQ+KPscjKyq9zuPIbH9TAqvZqL8XW8pd+ev4x1y8aCovGgDnF0IA
	 9M7dDXWzU+h22WcfBjTUnaSIFKyEkfwUbhvipXHmaLbpz2ClioJLyCvLC/nIavoPeY8v6
	 dA2H9ODMvB84h2biID8AOLZr9CK25mmp1cd6nys9u7w/otROgoMK0tmWgJkESrwlncBwT
	 BAheKluuR11tuRfyhPTgUbXhVHWsCtkmOTlhzd7zzsBwzDs2UM+FrlIANIYJEZNdhHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hpWYg3QG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E25B606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 08:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hpWYg3QG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCC3E1F0092B;
	Tue,  8 Dec 2026 08:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796719808;
	bh=a+wlDTFz+Zw8LepWjXvKBBG90faQDzFuDnTdTc1NPTY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hpWYg3QGeVitF/Y7pY/Dd/PVNp/3rDTMidt4QecyBB2gaLmYzzvV15N7P7F4zz2N0
	 QjwzpqAYVjr0dHN3FdsH2Lw2/DdTxbRGq0ZO4T6ko+6yqu1M7VixzT4kWiIXL+b4/y
	 bekjuYzBpXVctnNYy7cjtZLVLwUxdfRdj4tUcx2T71VsOut8ux+D7ojuC8aPKaxVdt
	 qwiI63iK7DJSWCJe7cjdz34Hk9jcSvhqOHKqI73DvKJ3zgVSlgCom22+kP9cCfbLTV
	 YlBq1RLP0zxqsuL5xcgnhW8X8J3xVBGGv43Qgnaaonxr4St8GmbtFT8Iv1RlwOYqdx
	 qWARQfytxJm3w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3DF23924A7C;
	Tue,  8 Dec 2026 08:50:08 +0000 (UTC)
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
Subject: Re: [PATCH net-next 01/15] Revert "batman-adv: tt: drop ADD+DEL
 events of
 never announced clients"
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179671980765.572336.1984646538792859193.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 08:50:07 +0000
References: <20261206163954.1957972-2-sw@simonwunderlich.de>
In-Reply-To: <20261206163954.1957972-2-sw@simonwunderlich.de>
To: Simon Wunderlich <sw@simonwunderlich.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 b.a.t.m.a.n@lists.open-mesh.org, sven@narfation.org, sashiko-bot@kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Sven Eckelmann <sven@narfation.org>:

On Sun,  6 Dec 2026 17:39:40 +0100 you wrote:
> From: Sven Eckelmann <sven@narfation.org>
> 
> This reverts commit a859ae9d28de739ad791a5f83482808665d706f9.
> 
> The reverted commit assumed that the other nodes never heard about a
> client whose initial ADD is still queued. This is wrong for a roamed
> client. The previous originator already got a ROAMING_ADV when the local
> entry was inserted:
> 
> [...]

Here is the summary with links:
  - [net-next,01/15] Revert "batman-adv: tt: drop ADD+DEL events of never announced clients"
    https://git.kernel.org/netdev/net-next/c/13b9ce09ce6f
  - [net-next,02/15] batman-adv: remove unused debug log setup declarations
    https://git.kernel.org/netdev/net-next/c/f825b25e79c3
  - [net-next,03/15] batman-adv: tt: don't allocate for updates of queued local changes
    https://git.kernel.org/netdev/net-next/c/2625a04e8b8f
  - [net-next,04/15] batman-adv: tt: fix return value of batadv_tt_init
    https://git.kernel.org/netdev/net-next/c/0d5f9b5aa492
  - [net-next,05/15] batman-adv: tt: commit sync flags of local entries with their ADD
    https://git.kernel.org/netdev/net-next/c/6045a2214b1f
  - [net-next,06/15] batman-adv: tt: limit response for other node to single TVLV size
    https://git.kernel.org/netdev/net-next/c/9fcba998a587
  - [net-next,07/15] batman-adv: tvlv: don't send unicast TVLV with truncated length
    https://git.kernel.org/netdev/net-next/c/85076dd71aeb
  - [net-next,08/15] batman-adv: bat_v: don't compare throughput of neighbors by subtraction
    https://git.kernel.org/netdev/net-next/c/67e12091cf8d
  - [net-next,09/15] batman-adv: mcast: document rtr want lists in want_lists_lock
    https://git.kernel.org/netdev/net-next/c/8aa43c24f21a
  - [net-next,10/15] batman-adv: tt: sync requirements of unhash helpers for local entries
    https://git.kernel.org/netdev/net-next/c/94fe57c741e4
  - [net-next,11/15] batman-adv: tt: clarify uncounted state of new local entries
    https://git.kernel.org/netdev/net-next/c/e242408d6cf5
  - [net-next,12/15] batman-adv: tt: mention purge of pending clients as concurrent removal
    https://git.kernel.org/netdev/net-next/c/ffde92c2e049
  - [net-next,13/15] batman-adv: unify kernel-doc about refcount of returned objects
    https://git.kernel.org/netdev/net-next/c/b75e67c0272e
  - [net-next,14/15] batman-adv: fix typos in kernel-doc
    https://git.kernel.org/netdev/net-next/c/6be09aeedc43
  - [net-next,15/15] batman-adv: correct kernel-doc of return values
    https://git.kernel.org/netdev/net-next/c/a450dfb62857

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


