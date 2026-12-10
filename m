Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869823;
	b=E1DDqdptkbeOH8+LcilHgBsAFzgMybiG7qTl/g1Ubt0k3X6/9Qs9KH4FCBgarkktRCaw
	 qf4KsZ2g7KIRVXq/YOpN3n+pBIa1LboA4V0MRmdpWc42VeXhT+JBiNHx4b5aprHuE3fvs
	 5dx4gozoFCidotriZzYnMHvhBl68ynXm78AldN7OLK6MijmEsQIVZTASlHNvDI4Olhorm
	 Sq8+/xZMPxRUsW42VwmGfYetifvm9eXLCNskgw6wC/UrShaz8o1mJN80oPmFiXGHiqHR1
	 W0AIpAiU6nlkpj/z+d6i56q3eMLemQFzKbE/KWdNsfx3drdiLCqPoxxQ9cv0B41xvHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869823;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=cyz/OstGE9+sc0puoY19ibsjRTgExo3+8ojzcwatv0U=;
	b=4eDLSxnS8oEDK2Iicj8hXhgIG8l3xjhPXyd9WTkEF5E+BAJa0w8Y1SPLTpaPCxh2/4BV
	 FpdPnb/BTknqR3nNBIe6+9d8eEXA1a/C9jwurULve56ijAAdFIBAbiyew/zpR2lCP0yq1
	 8BkeF6lpKxRL5Vn3G2Zkrw743cY/fauIQXmn0GchInhIeA3HZMMkjD5fHk6b21k+vIndS
	 ycUI6hwSVNj7hka975iefRL84oU+f9rsiyC7TVopszRmbB8eJ6801gON1VJjNwmBXIEWg
	 tG9eeUDK/C/Pze770WXYZ6XXUWmbB6zDy210xYDnvej3PSqUdXYXgH/DO8W4WOisELg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=idmwLjFb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D47606A6AC
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=idmwLjFb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A224A1F00A13;
	Thu, 10 Dec 2026 02:30:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869822;
	bh=cyz/OstGE9+sc0puoY19ibsjRTgExo3+8ojzcwatv0U=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=idmwLjFb3y8cx8WGQTYNVMbDggRUYSnaZiEm8wVjNflfSiCTb7nhr2n7ihuY7TSHr
	 Y9+/bJpAHDp7my3+D6SUHzqYBJvcuqf31s0TnrJkh1P/msPRllNQvb/AJZ7FRMeOZm
	 J81wrWQ5VRuzDnLGooQLKwCKCBK7pmtwGMfaEs7abjmKEAYpjfbROyaPmoVYPiyvmG
	 UlgctLNgv/ptJ3qXsOuDlTdGKV1fKhJWDL2AYwgmNTb9c3CSjv56FrCBIImCx9UFbF
	 ZlNiBAA4jD17pCJ0A7MSrp9vA5N0J0pO4wCVaw424SQ7og1PCfJ6PpqM/Qlkq6qtHp
	 RZxNfNKkOItEw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C0D380AA5D;
	Thu, 10 Dec 2026 02:30:22 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net: hinic: Zero-initialise the VLAN filter
 request
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686982115.2773679.2130346754207127410.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 02:30:21 +0000
References: <20261202063408.3593368-1-ruanjinjie@huawei.com>
In-Reply-To: <20261202063408.3593368-1-ruanjinjie@huawei.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: cai.huoqing@linux.dev, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 2 Dec 2026 14:34:08 +0800 you wrote:
> struct hinic_vlan_filter is filled in only in part: func_idx and enable
> are set, while status, version and both reserved arrays keep whatever the
> stack held.  The whole structure is passed to the device as buf_in, so
> those bytes are sent to firmware.
> 
> Initialise it to zero.  Requesting a VLAN filter change is rare, so the
> cost is irrelevant, and it keeps reserved fields from carrying garbage
> across the management channel.
> 
> [...]

Here is the summary with links:
  - [net-next] net: hinic: Zero-initialise the VLAN filter request
    https://git.kernel.org/netdev/net-next/c/51a11e1e3970

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


