Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303608;
	b=Ev6DD+jtPKF0HHn0D6UhbN3lC0gKfQVuXfUmYXZiUlrsztR2FnnkZKsmAO9ZlRjua7aK
	 +C1tF9WhBDSBBHM6lv9P0HZUaVexi4+ve/erIN8vnLefqfR5WHHlxHrLT893msgorVFQb
	 z94Jv3dWZgqT8wCi1uiFGPSS7xV0u3M709zSk1QRyhZ7CdmnMPB0OnJ2Lxo/f0YQOSab0
	 fE5Ac2G/sPZWOKZkzfbxfDohqVAJgyWLbmFDNSlS/eLm6v3A5KF5fC2KMFVQ4UW2w/lpE
	 0D5q28+ap8szbZRNMP7J1tZscbmTaxSFlqm2bVd62cMAS3ISAwVz2/bnpWNYVumcv/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303608;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=TrnDfa5l9vKi3A5h/BgECfCzNQ0pxprH3RZTts3tXFY=;
	b=hiom+mkdzUAaBW76nJ0/5gJhfHZUAXbLdAJcxfjofq/etmVUDxEUwqzlAymv8cb6M1p8
	 c6dr4v0B4QsaECeVi1J9L2H1/JTsJ4XsUCC0s3iKRNyQ+ZhCjtGFx2yl6IB95f07bdoah
	 gYfAKTPAWJ1FCgeYrreMAl4ZEraEeIuaZyBGO3d4jWcgeaMgeN+3JSE9NuEEazIGtl3By
	 fhnpohaGA8X8XxiRtrdWG8wLTI0cp7Sm2gWzTvB3oQeau6JiwbISx7AnSOImueRaS1p6k
	 hk/Eh3nPQo2LGkeU0gueb7FewbXFI7Z7VSDgCdA6exUl6Q9actaOcU/2YBDYo5MC3qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=beHn8hfW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F404B606A32C
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 03:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=beHn8hfW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1A381F01564;
	Tue, 15 Dec 2026 03:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303607;
	bh=TrnDfa5l9vKi3A5h/BgECfCzNQ0pxprH3RZTts3tXFY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=beHn8hfWSRHn5pVmPprgcomf1RY2YGgeDg5mIZAyR0QOVDLIGgyheQ1ZUQ4VfwYQa
	 JDy9n96F4p4UVXaXv8Qopz8NH+i6ll3i3xEwrYi0dFUelCF2Nd653JfuUCrrwYViH7
	 Yr5CoSb1WBjVVAA2JpmwzevQZnLdME02Wfh1JZZ9itF640zp8/1c8WQvgHkSOb+f1h
	 G01tttRN0U7z2CDI076Oib2n73cTwW2W0GeZCwounhADfPbvLfB1sNYyLUuVaQo9qN
	 Zt0tKFzF9/9JfT5glOzFQkqhToyZsa2HbWi7g44UT5G8AissLbni8FNKTm7tKe8KjT
	 PGjngdc6vh2OA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A513805CDB;
	Tue, 15 Dec 2026 03:00:07 +0000 (UTC)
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
Subject: Re: [PATCH net-next v4] net: sparx5/lan969x: remove MDB entries on
 last bridge leave
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179730360640.3819725.5027150184027357577.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 03:00:06 +0000
References: <20261209-sparx5-mdb-bridge-leave-v4-1-baadb8a6d645@microchip.com>
In-Reply-To: 
 <20261209-sparx5-mdb-bridge-leave-v4-1-baadb8a6d645@microchip.com>
To: Daniel Machon <daniel.machon@microchip.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, Steen.Hegelund@microchip.com,
 UNGLinuxDriver@microchip.com, casper.casan@gmail.com, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, haoxiang_li2024@163.com,
 jensemil.schulzostergaard@microchip.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 9 Dec 2026 22:52:23 +0100 you wrote:
> sparx5_port_bridge_leave() clears hw_bridge_dev when the last port
> leaves the bridge. The bridge deletes the permanent MDB entries of a
> port only after the port has left it, in br_multicast_del_port(), and
> the deletes reach the driver from the switchdev deferred work.
> 
> Before this patch, sparx5_handle_port_mdb_del() then calls
> br_vlan_enabled() on the NULL hw_bridge_dev, so deleting a bridge with a
> permanent MDB entry on one of its ports crashes the kernel:
> 
> [...]

Here is the summary with links:
  - [net-next,v4] net: sparx5/lan969x: remove MDB entries on last bridge leave
    https://git.kernel.org/netdev/net-next/c/afb3174556ac

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


