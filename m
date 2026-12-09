Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827209;
	b=gjnvkgOu6rEvVtopUpcu/DR8Wy+3Ci++4wYx8VfJRUqEU69S8rMHj7to7QsfCru+ajv8
	 npqGDiHRyYKMwZH4IGjt4fDVToJdZ/Pi3OxfVr8OgcsL9ELm1Nx/DvJc9A5evbCuhx4NS
	 DUq94RJ7TvF9JSx1yXTJEQmhz8/TKW2HdRHQE9VEVkCY0IGY13Ny2HFZCQ/EAvV5u3b0x
	 rzcVZRfR7C/xGg19whPeV41L/oEmlDpuIKSxt8GICXlMAr3kmOFSxoivMC5TEoWknUy8z
	 6G3muBQn4pBn7UwvaRblDh2B7r/ivj7/Z0yiNaeslSUSAkFsxPbA5t5tusm5M2cc8DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827209;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=lP0nGiiOIDN62QsvCewKDlPjjM4cywXXs/kiC94tbEk=;
	b=KgyI4KNLqbWMHltSc0WXGgd98/rRRnhi6B7GJ9PDLymimARwc7GNOC/lFHWqoGkx4jyb
	 HLdLuekKq3johAENjRmqz7CcuSuOi5tL+/eXfnDQBiP57Zp0n4bqLiKw2CejqOTJa0Wfu
	 mPr3MAA+biGm1cjTI8sbuo0QDFBVnxOccZSJubDdSXh3KulxRwL50Czk46bORrS/UW2Rg
	 7JUcUahS61i+RrELGqtTOwrkmM0p8JKIdX6ZZEKMB+wljzjvKNZlTYR11hh+M3TNOFAd6
	 H7i4iJtCyt9O+68a1yzgtdHOpL/o/pTX9PoK9Nb+OZiGVJNlnSnCOTUQiFSFSxdjj3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fV0gANDl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82CC60A262C
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 14:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fV0gANDl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A249A1F0181F;
	Wed,  9 Dec 2026 14:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827209;
	bh=lP0nGiiOIDN62QsvCewKDlPjjM4cywXXs/kiC94tbEk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=fV0gANDlQGl2Vig9TM1A9JGKyjOxWzdPI/wRB5x78ERj2FVYR3KZ4nIKmbzbgb5rO
	 GbeSQqbUtKmsxev547spO//uDBW1cTl1xfYJZVbcXmtnirynJS/WpLaGJA7k/2KWN0
	 NE5S2YfgzGKeeXJT7CZL5vZ6p9y4hgQzpEx/wYaT075qr64pyZ0s11v4VlakxX8Gxp
	 vjChntWo1uIiThYevRYiDlPz8x3/rwdQrfWXSk+NcWBaM0HhZgyeFmywruT+4EPA4h
	 FH3krD9Xtd6TKKpaK93Zy1ThTeYFQfnqA9sH0nMsRNhsceoUViQzYJwEnL4ZRzskcQ
	 CexUyxV61Ljng==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B193809A18;
	Wed,  9 Dec 2026 14:40:09 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net: phy: dp83822: add EDPD support for DP83826
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179682720815.1928872.12321610263736955477.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 14:40:08 +0000
References: <20261201064909.2698827-1-jie.gu@leica-geosystems.com>
In-Reply-To: <20261201064909.2698827-1-jie.gu@leica-geosystems.com>
To: Jie Gu <jie.gu@leica-geosystems.com>
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, jie.gu@leica-geosystems.com.cn

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue,  1 Dec 2026 06:49:09 +0000 you wrote:
> From: Jie Gu <jie.gu@leica-geosystems.com.cn>
> 
> The DP83826 supports Active Sleep, a link-down power-saving mode that
> periodically transmits normal link pulses to detect a link partner.
> Expose this mode through the ethtool energy-detect power-down tunable.
> 
> Program PHYSCR bits [14:12] to select Active Sleep while preserving
> unrelated register fields. The transmit interval is fixed at 1400 ms,
> so accept either that value or the default interval when enabling
> EDPD. Reject other intervals and requests to disable pulse transmission.
> 
> [...]

Here is the summary with links:
  - [net-next] net: phy: dp83822: add EDPD support for DP83826
    https://git.kernel.org/netdev/net-next/c/c6178d99575e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


