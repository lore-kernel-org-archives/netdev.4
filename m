Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965220;
	b=GqPnK5VXSKpa+TH3f+K+7mtxtYi2dJEZJNbmLipYbOKCt73+qfYyYB/1qJdUa7/TnNe1
	 tCCkQJNCFSltxCMk0Tr5NF1ztzoxZ6FdhGEizNak6PstzkOf0Ddm95u3qCy+IK/fIk6Ex
	 7y/HehPzFtOHKouBLGewnXUc9pHGKRF4EOB9R7QQFuuvVFgTh6HUP2BCmf82CxkiJg1pk
	 wkFxt4H1G7EHgkWNq7cbyUw3wpcauKFaxgy8cdio0vD6ovIoZrJF1+WvEQBwzfclOzxzD
	 81tHHu9V+f9//W+7zDq2DaNf8gpJBeZ4RRsSm6JHXOVjStOaWY3ydbHmKXOBA+WPP1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965220;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=irWzP9OcjjuaDqAddpxQJlR2JrLdXrevFbljEtRdt4Q=;
	b=1TK5/kds+Pz1GDhchkZt6eflSlXZvff6RMc8CwS7ebtsAF9J0QneH6+9PS/r4Ue3GmfD
	 SqzU/AwXUrtUZajhQQg2S7kL2lkx0S7guVomg/Iycy9O62FO5RNgY1wA4uylmepr5NO/B
	 6pSEkxb5vVAzvBHgCuDoLsazRz1HpVV0555fNc2xE7Z+A1g4/14UTq68eT1ByPL6fkXK9
	 sOap80pdCJ4UPoBrSCBABu9AIRysT6hYLZ9rEOM6WYpqE6BruzTqHsiOSAgGaSRgFbXhw
	 b88Bvcba+GFJb+YKkEg2hIL9ZfFdYSW1LQECXQ7bwVCMM5UVc1SKSlZdpX5Qz/CvNdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QkpjRRxu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E27E9606A68F
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 05:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QkpjRRxu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F6B21F00A04;
	Fri, 11 Dec 2026 05:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796965219;
	bh=irWzP9OcjjuaDqAddpxQJlR2JrLdXrevFbljEtRdt4Q=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=QkpjRRxucEjZHPllgFJUVUnuOa6tKce5JBoolaBsSx7wNS+3TT4o0Rwtz4mv6GV2u
	 bqgTk8ovW6C1fvi5QvI8kk5CPmjGgWQ/bq2aqpZXiIMcCtO7SO9k14Bflma+1t2G3Z
	 k1umgxNnDjXdSXeCIqaV/FovbGMmJFsLYlf+t/rEsa/hgqZg0+0UgeW2CUNYzwXggi
	 98UO6scbGx1ypiYAIdd3EQ3YEzt9reI8ll9DJa2xMUCUFo9XT+eUBtvhE13KtENDoc
	 uJaKkkoQrNywr4nvgytYFa+etvvf1CxtPxf1xvDnNUCL3qcFqEkFeLwZ9TOR8jlc2c
	 tYK8m6fhtMQcg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B083800449;
	Fri, 11 Dec 2026 05:00:19 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] net: phy: convert mdio_bus_phy_pm_ops to
 DEFINE_SIMPLE_DEV_PM_OPS()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179696521815.4077431.15892152284034694826.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 05:00:18 +0000
References: <20261205094555.3247270-1-a.shimko.dev@gmail.com>
In-Reply-To: <20261205094555.3247270-1-a.shimko.dev@gmail.com>
To: Artem Shimko <a.shimko.dev@gmail.com>
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat,  5 Dec 2026 12:45:54 +0300 you wrote:
> Use DEFINE_SIMPLE_DEV_PM_OPS() and pm_sleep_ptr() instead of the
> deprecated SIMPLE_DEV_PM_OPS() and pm_ptr() macros for
> mdio_bus_phy_pm_ops.
> 
> This allows the compiler to drop mdio_bus_phy_suspend(),
> mdio_bus_phy_resume() and mdio_bus_phy_pm_ops when CONFIG_PM_SLEEP is
> disabled, without needing __maybe_unused annotations.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: phy: convert mdio_bus_phy_pm_ops to DEFINE_SIMPLE_DEV_PM_OPS()
    https://git.kernel.org/netdev/net-next/c/f1c42c4dd54f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


