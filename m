Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730864;
	b=a+VqpFlxK8qmv44oRpywLKjtYGv3oqeqrMBqFSyW83WK2WOnwTtmnqfuskzY380Mn722
	 0QzeQNTIJPu5awpzvHAACjCikbSYgfy1e1D11OeS0U0Pe+9N+aqhS1t5L+fpgEYS3SsI1
	 H7MKWZWjPa92039DFh2yKT4CxyP8aK7kA7HhQOMfgQKZrD0tfQZl+S8y01O9cnJI/MeJl
	 lhHCouFmTCn5od03OJiGZqT2q6xS5A6neH3HXu+H3BqtwEcU4fa4XKwnGPoMUqMgvRAmM
	 /S/i3VzCPGBXLsucFNCaT8U4vpidtcFuCc90ulZIziUH1bYDLgRkS3d2YuLf6xWBq6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730864;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=m9etsPeDD4JV6600f6Qm0LVfG+qdZDnLaSGTSCZsqKE=;
	b=hOTU/TPdOtMu4OcJsaTBVQVmtB5r9kD1UK07sCxp4nuSKxNk7eh0OdxGBGvvv5iAJTKz
	 Q/CmZehvbsw5U09Ay3QvfUEJFCOSKH0bv9sdlB9Q3y7ty7WBwqgqz2ZUgesIL297PTp9Y
	 I0l82DAo4XZfwMm4kGSoLfGuv9O7BIKQeb2RyRlCo2fRTINj6+IOX5Bj9co0AFOkGT4sz
	 aHl6n9IWtrBJ+lVe3/NLH3j9LiuX9wSJO9Zu+my+77fsH3BU21kPWKb8Y+YBHUQZJ7z5u
	 X26zZytoteSwqo267acpygQV6Pq7WyG6SJ8qy2BmyQcX409lj0kU50ugQEWc2UANeVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L97LjiSe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42ED9606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L97LjiSe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 009F71F000D9;
	Sun, 20 Dec 2026 01:41:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797730864;
	bh=m9etsPeDD4JV6600f6Qm0LVfG+qdZDnLaSGTSCZsqKE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=L97LjiSewj+fJB+67eIKo9wjPfYXLPL6HwDyJtEaSQ9ZMjbeXNBdVtDHGyfepYNNf
	 H1eEP8i2+yCW/sSER2KezsY5KQseNuWkC4mTTbzjNqgrHidx8F7aDLcEwHo+VKsUmr
	 wBuj9rlbOWwJpy9KRRDvamsKRNCgmcXnWNHqBntK5zxmM4sLBcTX1udTaTtIwUt7bQ
	 tFIp8AOs8vTVJ16v3xsXoiOeeFrTTr8tHLgBriVbf+PO+Q/tNznIBiMc2tvlYJ8kSs
	 LNl82Hoh0w4pOdLRMCMv03uoCnbEw9skpt9qKH2OA5V6ZdF38y/CmvXki+Flyp7wu8
	 qLurCcXUK9HGA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9DA739D5FDB;
	Sun, 20 Dec 2026 01:41:03 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3 00/10] net: sparx5: track FIB entries and trap
 them to the CPU
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179773086253.2565756.12763807255141576253.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 01:41:02 +0000
References: <20261215-sparx5-l3-fib-tracking-v3-0-5f6325333bea@microchip.com>
In-Reply-To: <20261215-sparx5-l3-fib-tracking-v3-0-5f6325333bea@microchip.com>
To: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard_=3Cjensemil=2Eschulzostergaard=40?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org,
	=?utf-8?q?microchip=2Ecom=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: Steen.Hegelund@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horatiu.vultur@microchip.com, linux-arm-kernel@lists.infradead.org,
 netdev@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 15 Dec 2026 10:10:01 +0100 you wrote:
> This is the second series adding L3 unicast routing offload for IPv4 and
> IPv6 to Sparx5 and LAN969x. This series adds the LPM VCAP, tracks every
> route of the main and local tables, and gives each one an LPM rule that
> traps to the CPU. The kernel still routes every frame, but the hardware
> now holds a rule for every prefix it has room for, which the later
> series turn into forwarding rules.
> 
> [...]

Here is the summary with links:
  - [net-next,v3,01/10] net: microchip: vcap: fix rule move for rules of coprime size
    https://git.kernel.org/netdev/net-next/c/5892225f6325
  - [net-next,v3,02/10] net: microchip: vcap: rate limit the messages of a full VCAP
    https://git.kernel.org/netdev/net-next/c/c421884d2f12
  - [net-next,v3,03/10] net: microchip: vcap: index rule ids with an xarray
    https://git.kernel.org/netdev/net-next/c/dabb04455037
  - [net-next,v3,04/10] net: microchip: vcap: add lpm vcap to autogen vcap api
    https://git.kernel.org/netdev/net-next/c/b695c91c45d1
  - [net-next,v3,05/10] net: microchip: vcap: make vcap actionset decoding type_id aware
    https://git.kernel.org/netdev/net-next/c/9e6bfdebd5ac
  - [net-next,v3,06/10] net: microchip: vcap: add vcap_val_add_rule() and LPM debugfs output
    https://git.kernel.org/netdev/net-next/c/065a36a8d4f8
  - [net-next,v3,07/10] net: sparx5: vcap: add lpm vcap implementation
    https://git.kernel.org/netdev/net-next/c/48236d0a7bdd
  - [net-next,v3,08/10] net: sparx5: track IPv4 and IPv6 FIB entries
    https://git.kernel.org/netdev/net-next/c/2b3a141884d4
  - [net-next,v3,09/10] net: sparx5: trap tracked FIB entries to the CPU
    https://git.kernel.org/netdev/net-next/c/00f7c496e0f7
  - [net-next,v3,10/10] net: sparx5: report the offload state of trapped routes
    https://git.kernel.org/netdev/net-next/c/5af7ba8efcd7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


