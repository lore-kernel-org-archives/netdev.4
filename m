Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301211;
	b=K50i8p99pC/BR9wOQ8CjTm72n8IrVfx4dWaEmg922cdycSKmJpcSUt4vj2mc/HFSA66y
	 aRhGO6tOQPJ5MGO8jDE+DL48bmo9Iih8ku2Io2rkgirehZlwXdfVHSIgTRL44dIpMSsVX
	 nLpTU9fEpbc5fNfuVbcXoTU1RRdYgyX8h2EXlaJ/30t5aBDXgIviEGWNu2DSPEJTEpsah
	 5UxVKFVNVNZUBdzGX9BmMnNGCSW+GV+Y94ng65IKjwEKnQuamM5KUnitycLFXMM820g7T
	 N3oOnlh++6fXdqelrWF2PWxppSYo03jptnvQHZ1YlHCUM7R/3utUet6Q1UdZfLWev8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301211;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=2KihQnppyP9B6F9XEAKThg6Ri2Ucy6vUxqmLiaD2M9g=;
	b=QkgLu83IAXcrjGnjRgjT2ShTRab5F6zjv7ZLS6vUzvUZsA8Yy8vMNMFh63M3L/iWNfWB
	 2wDr9l7USE1m3MdukNXEqU4FtKWD/kARLiS/boTbWhH0z+dVJOHUKbheyKD/EH8cUCTTx
	 hb6zUjgxwsz0plOkuMb/axzO844uWw5ODp57de2JGRVJ9prlnqz9Qtqb7D8AVvJCbR1l2
	 u3qSNbeIv3CSLuHPfd/f22uh7UMuTZgcUx4oJhwW61HsNmH/iL0QquespvvmPOe9tkdNi
	 RM/g9ZNol6pk1W79AqDBid75sSTueFH9joSHoikC28gLoTW/CYQ9Gkxt2wWNa80o//g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UFp+Slsc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B48606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UFp+Slsc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 640B51F00936;
	Tue, 15 Dec 2026 02:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797301211;
	bh=2KihQnppyP9B6F9XEAKThg6Ri2Ucy6vUxqmLiaD2M9g=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UFp+SlscchkGAr07nhKYMTEqnLj9FbJL7Uovu/gw9N0rKqdVx7KozKpnX1Vulyxqa
	 tNy6g+wYASw0EJthipvPO4lh8z1j5cXbAWByvZ/V4FtlnRlE2pRVR3z8h8cBKx/spk
	 wF0mR37Scr3v2SWfFFzPU1HgIONp+Lv36jbKjza94o3XhjDXZVXLwV01+is1lvQsFQ
	 JE2l+370Uukj55C+BCuIK1HTatPIJJl3wK/vaazZytjVrBx3OxAesLFX1EGyhEPN33
	 AYxkxS3q9npsdM+XqldoOLzywzizgcuRyt/+1iH0PELTMQLBPEnOQDNd2EkF6qIHOx
	 /mFojg0DFr5wg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59ADF3805DAD;
	Tue, 15 Dec 2026 02:20:11 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 0/3] net: read dev->mc under RCU for mc dump
 and
 dev_mcast
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179730120989.3801267.8017979051485228910.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 02:20:09 +0000
References: <20261209042446.4109467-1-yuyanghuang@google.com>
In-Reply-To: <20261209042446.4109467-1-yuyanghuang@google.com>
To: Yuyang Huang <yuyanghuang@google.com>
Cc: davem@davemloft.net, andrew+netdev@lunn.ch, edumazet@kernel.org,
 bsdhenrymartin@gmail.com, kuba@kernel.org, nicolas.dichtel@6wind.com,
 pabeni@redhat.com, horms@kernel.org, sdf.kernel@gmail.com,
 willemb@google.com, netdev@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  9 Dec 2026 13:24:43 +0900 you wrote:
> Entries on dev->uc and dev->mc are already added and freed in an
> RCU-safe way. But the AF_PACKET multicast dump and /proc/net/dev_mcast
> still take netif_addr_lock_bh() to walk dev->mc. Any user can run them,
> and they hold the lock with BH disabled while they format every entry.
> 
> This series lets the two readers walk dev->mc under RCU, like the IPv4
> and IPv6 multicast dumps. Writers still take the address list lock.
> The output format does not change.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/3] net: store the address length in struct netdev_hw_addr
    https://git.kernel.org/netdev/net-next/c/6a6f4bc7aed6
  - [net-next,v2,2/3] net: annotate in-place writes of netdev_hw_addr fields
    https://git.kernel.org/netdev/net-next/c/5ab3ebf08c62
  - [net-next,v2,3/3] net: walk dev->mc under RCU in mc dump and dev_mcast
    https://git.kernel.org/netdev/net-next/c/fa8545a83b4b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


