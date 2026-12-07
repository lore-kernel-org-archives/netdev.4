Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639406;
	b=qCeP9XAJRCT39PsMKDasceXztmf0XjTW7YNw/ZnDCOScreuh9uBBK2QxkSThtEUGsoh8
	 JxBds7RXdDCnrybOuGcGD2So1vyWN5Yco1pFOjgYOECXH/eu3BQNiOUQayU6+8bMeEGd9
	 6591vuMY2iV8mDeOErT6odDoFOg0LukOGhexFZ36kw5B426qj15iJ2/bM8R1/BHf30Zv6
	 M+s0HjiaQNxEkO3y6EpSrwu1AkJYVIu99wZdGFeYb6/tcFeuBKJosl+YpdOzbPlQZ6QqX
	 KCSNpEBuPYP6TLLMUTpR2yfTtnT4rqrWNBp+RjF7jEguMT23xknp3LOI3SwdmgoxI9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=6m3joE8X4uptkbQVNI4S9QJuERl2JBwE/hH9DZXTayM=;
	b=bCq5y3Rb8L7tBb6RQ3UeN/ERg/kBbkpiokiV2VQb0iGueMrEZTx3NzcanKem2oUT/b76
	 zeVDvmcyeXbljIML2kaYLbx6M9+KjWzjGFrdhvEey9smrmHvfy/rLgeJhCP+jR+jlOhWt
	 kPGuP8qy6XUiLB6u0AnVYC5sPAEZenkXn70bvA0kb5Rwsna4JbhX7GEDcynVlFSN2i2tL
	 xjuBTecfVK2rJsTlC6dtSWpN8abyxeZVyWkHmcGugvC8q1L+3mTIIwWg46XTz3ZvMjqDa
	 Yqw5VpZzuBBtnh7cR3LI0zXiadLGYWQQ2/HXf25cV5vDJiQgwwNPDbCWUXvWNc/i9xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlJq9Epe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B44606A337
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 10:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlJq9Epe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 251B81F00A11;
	Mon,  7 Dec 2026 10:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796639406;
	bh=6m3joE8X4uptkbQVNI4S9QJuERl2JBwE/hH9DZXTayM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jlJq9Epeuu1+fQfW5kYCo4hQvldg9t7FdwY4+EKIq+NQF7vzxL987YI87g5IENboe
	 tKUIFLYlCqBuv20vMr6W4Ne0s17z7/70KtkpGEJx1NCMWQDOaxNOoigyPtbCiBn/R4
	 uplVpVE4AAYx0X8j7Ym8dDnHZVqQlD/U7TXAJc74tzeEu9hgXUvbOPi6ZNt41C4Vzl
	 8M5rUDVgaXyGmexS5LgKgtF7MORS+AVnEnoX1f5OT29cf5NatV+M87Tm2oQQVokUTN
	 dDmAoyMxl8Rw4MHUXGDRLPK/38mSFiSyBMl1sCjjubGvL9yV5sMDkhU42eGe0JZOfD
	 mX9OuK/0Ntw/Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB913808236;
	Mon,  7 Dec 2026 10:30:06 +0000 (UTC)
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
Subject: Re: [PATCH net v2 0/3][pull request] Intel Wired LAN Driver Updates
 2026-11-25 (ice)
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179663940490.3559280.7012034074598264123.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 10:30:04 +0000
References: <20261201005258.1323948-1-anthony.l.nguyen@intel.com>
In-Reply-To: <20261201005258.1323948-1-anthony.l.nguyen@intel.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, andrew+netdev@lunn.ch, netdev@vger.kernel.org,
 przemyslaw.kitszel@intel.com, maciej.machnikowski@intel.com,
 grzegorz.nitka@intel.com, jacob.e.keller@intel.com

Hello:

This series was applied to netdev/net.git (main)
by Tony Nguyen <anthony.l.nguyen@intel.com>:

On Mon, 30 Nov 2026 16:52:53 -0800 you wrote:
> Maciek Machnikowski stops E825 PHY/PHC clock drift by holding the PTP
> semaphore throughout PHY timer startup; protecting shared register
> access from concurrent clock adjustments.
> 
> Grzegorz Nitka removes redundant PTP command programming to prevent
> potential races with other PTP operations.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/3] ice: ptp: serialize E825 PHY timer start with PTP lock and incval
    https://git.kernel.org/netdev/net/c/70ea58b036c2
  - [net,v2,2/3] ice: remove redundant cross-timestamp PTP command
    https://git.kernel.org/netdev/net/c/7a1eb6afe95a
  - [net,v2,3/3] ice: fix computation of ETF timestamps for E830
    https://git.kernel.org/netdev/net/c/8ee8f5426b95

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


