Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745422;
	b=vP50K9rHy+9iSEdYKJ7DONwYAJcO+O0hhw+9jpB0UVcyMM3ML4QtO4hQn2+uR0iwZkFz
	 fsfHFkdiPhyCthyUQp1ZM22MM2DGwMwA7claBqptJ7UtD3uvR69AhGqX1c5CW/hrqcCEv
	 /+UEt/HA9ZDwPhph2AnxImf/xCRlL54Lx4gBPh9qoEXG+3nen1c0mXBh4fZDBS+74PDhq
	 jno3VqYF6tmtQu9n/f2KnOJWxnTzWCOh7cl7KwYn3L4ySJAUCpWC7Z5ON31rYY4rD/MFa
	 jAyECUUNVh0Ki0YAU9dg/VneQt08rvKpLwv9Slpk2d+xOKra6w4f7EChKNyx4DA81hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745422;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=V1RFWaAuZNqd8MNyDpIWNgJ+mMKj71AAQwsKd9agMQ8=;
	b=oJa5/2miL8SP1H9wc5Ky5x4LvwctifBlKFSmZOmLLhsdi/2DvufhAD20oOhi3S4CFhGy
	 +SALX1ansJWuAqRB6vt/dYvWny5XJeSh96Ok54Rs5enDQrSaQIAgzGOUBbnUZjdottwrJ
	 gOMafDoIn4vIEJ9HyawJv5NdYer1YSq0Nc10w4p+LkSrayiqNN3DLehrKFhjiChklF1nz
	 9FG2ab9INDaHeuCd9pcA5qNuyxQ/2NJAVGlga2yiHPfvGBOP/ZUO7p+jGXltTEg7yKtAR
	 +RN4xk3zf3hO5GYpP4dARyljTrEx1bxLL5b1RR+XvLK3m7vcfxZ+gGT1iOw/708J64g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jK7iG77H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED32606A68F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 19:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jK7iG77H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 464FE1F000D2;
	Thu, 31 Dec 2026 19:30:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798745422;
	bh=V1RFWaAuZNqd8MNyDpIWNgJ+mMKj71AAQwsKd9agMQ8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jK7iG77HGMu2xRfsYiUoqfALBK+PK52xxojS6bpHk8BcoGXS5I3QEil5+tWW+4nP6
	 MosSVJJrF25Yc804GnM1na5evdnbX3Nb15sD0hWX/z7ITwcVAalUIENY3X9XuUacOp
	 WtskrcbimIsOKjP9P6q6Ym82hNwkt5FTknKxyf5+2qCy7JUhKFFcaWIs0WRK3rYM9m
	 0ptXoQjOhSXcQpMMksIdlFsb/MablgJ1/FQQsOj5yrknyg6ee0JOe7JOtEweDUe4Cc
	 nChSNLV8vSxzWIIwFvl/ljYeb5G2CNViiY/8mUMHPuWxnzwit+75ufc74youLg1Gud
	 jrTQHiQo4NnDg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CC9F380820F;
	Thu, 31 Dec 2026 19:30:22 +0000 (UTC)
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
Subject: Re: [PATCH net v2 1/1] ipv6: icmp: set selectors before preferred
 source
 lookup
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179874542078.4157065.5951263724283180663.git-patchwork-notify@kernel.org>
Date: Thu, 31 Dec 2026 19:30:20 +0000
References: 
 <3b0369ef74252f6fb1952d4d998a17455d93f171.1798307349.git.zzyy19904204639@163.com>
In-Reply-To: 
 <3b0369ef74252f6fb1952d4d998a17455d93f171.1798307349.git.zzyy19904204639@163.com>
To: Ren Wei <weir@nebusec.ai>
Cc: netdev@vger.kernel.org, idosch@nvidia.com, dsahern@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, code@timstallard.me.uk,
 vega@nebusec.ai, zzyy19904204639@163.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 30 Dec 2026 00:59:22 +0800 you wrote:
> From: Darong Lu <zzyy19904204639@163.com>
> 
> icmp6_send() probes for a route preferred source before it has populated
> the flow with the reply mark, output interface, UID, ICMP type, and ICMP
> code. The partially populated flow can result in the kernel sending the
> ICMPv6 error with the wrong source address.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/1] ipv6: icmp: set selectors before preferred source lookup
    https://git.kernel.org/netdev/net/c/d1a477d05572

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


