Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798599006;
	b=of7+HdDbI8BYq+aU5KfDp4heZMGNRBm5jDOYjp5KarToujm9KrtN/VqGgDpFnNc0UZDr
	 Ac6WXN8Pn3KH+TXmDcyuld+RSL/5justLPmBO1u7Rd9+XudSYyJyBeUBPb2izB7PRnyKc
	 TODlcf1XdMdZZmH2IDPMR6rfDCDGwl4nF8fW0vO5ECqFt67vvmsIBBS4Zub4FqIP3k5Kx
	 U/0xSVSohtOxDWutBQa1ll9kgnXw1gh5tcbWEortXs9SroupInP6LahA2L2FIMTLyEV13
	 wsWJtB7Pe6uzmHbWCPGqCeI3FwhSXuugHPcZ19Sl8Ac0WmsSpPiIvhH3rro9RHhoxEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798599006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=BSpTu5MO37DMWcrdhR7HJKV6By/ASc7ucpO2/l2zlr8=;
	b=ipAKS4TcdkAfrlZb4oDUSlcRFX435ln2vZQ+WkzCh1+HK1kPVzy64IUncRWNO0z8zPot
	 IbSkhjb+LHFbawYMzAMVjmiD+oY6zOv3DX8arRUft6KZJXJUxlZujF8RXNYBojh2YHoHY
	 h2pYEJQuBfqCOouIbxP4OxSLaLvyydquHk++RarlV4q4ND3Z5XCats1IAVOU13kzS6E7I
	 TLvRc8TBC0eoKtTkK7O9mLxfCoC4BthxDUQCG/xgdgHjRxBoCI2YA0kEV1DMax8+0EQSy
	 Mad7mcyVjxJtd+aPe2U/yJu3eqWgmQSdZ3hujJEEol0g0pRrVmAq+q27a1OS02Ab/2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyRmn19D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE8E606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 02:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyRmn19D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46BB11F000D9;
	Wed, 30 Dec 2026 02:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798599006;
	bh=BSpTu5MO37DMWcrdhR7HJKV6By/ASc7ucpO2/l2zlr8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=FyRmn19Dtcd5XHAweCBADHI24kzIROzIhRA3U1xpzx/oSGxXgHjkAdl0fdlQkAeDf
	 3LyHF6cz/YCXBTjIi5jKhkv2lbc069jb8BZB+UlzLjl6vKbTjLuYQkgsoT405G8xOL
	 nRV1wG2Oer37ZKOTH+70rTnNkH2Ti/TrNRd2Cq59z0vSKS7woaIcvBx8vHUf3f4DhK
	 92yHXU2prX9JP7pZpcEcCxCaqodEyBxZN51cxVe1mo7tmwktzMtreCG9jzo42vpygg
	 ziGPWg3uVUwIYS9U2NBRexJlOQIVg1M1NlvFZ7c+Vj3B0NpaWdkfIvvOwUm6K0qMeB
	 IOMA5pDFM7oGw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D1F8380820F;
	Wed, 30 Dec 2026 02:50:06 +0000 (UTC)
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
Subject: Re: [PATCH net] net: mvpp2: fix false -EMSGSIZE in ethtool rule dump
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179859900479.3245766.14435584468762202828.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 02:50:04 +0000
References: <20261222092854.406480-1-hchaudhari@marvell.com>
In-Reply-To: <20261222092854.406480-1-hchaudhari@marvell.com>
To: Harshal Chaudhari <hchaudhari@marvell.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 marcin.s.wojtas@gmail.com, linux@armlinux.org.uk, edumazet@kernel.org,
 pabeni@redhat.com, andrew+netdev@lunn.ch, hbh25y@gmail.com,
 rmk+kernel@armlinux.org.uk, dingwei@marvell.com, salee@marvell.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 22 Dec 2026 09:28:54 +0000 you wrote:
> mvpp2_ethtool_get_rxnfc() checks, for each of the
> MVPP2_N_RFS_ENTRIES_PER_FLOW slots, whether the buffer provided by
> userspace is full before looking at whether the slot holds a rule.
> Once the buffer is full, a later empty slot makes ETHTOOL_GRXCLSRLALL
> fail with -EMSGSIZE although every rule has already been copied.
> 
> For example, with a single rule in slot 0, rule_cnt is 1, so the check
> fires on slot 1 and "ethtool -n" fails.
> 
> [...]

Here is the summary with links:
  - [net] net: mvpp2: fix false -EMSGSIZE in ethtool rule dump
    https://git.kernel.org/netdev/net/c/586c7313aebf

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


