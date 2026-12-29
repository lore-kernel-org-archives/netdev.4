Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798579808;
	b=trFgrWmZx5LFpMK66SkgekgO3dNmJsXpXHke+so6N3pLx+WVLQjwOKlIw8WH1tOi746y
	 TBG7zGfbmL6AmTEfLvfSwMCbKMv9WhDt0jgBMyhTExGFaeANPVKIEDm51Rbae7hoWKIWK
	 Vzxanyck9JidEKUQboNzdNaeaFFDYbbUbbI9DvKqPfmM4l5sChoSSPKD7ZmEhEfOGPuxY
	 y+5un3h9hU3iz8q/rjoTSzK4P4UdeoR9Wgd89dSe9PmGA00bSV19lobxlkCR3i31eHl8a
	 Bok1KzTK9MhTh1jipjM4z3Go2/Hc2+nHyBsbI5qZoZYGIpt05/Tp/14f37JM6ORS/FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798579808;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=IL9YBPoMX4c4x89+rmD79a+zbpgukyYpR20KfR/kvIk=;
	b=HkGonkwRpoplreHm3oB2fOb37Kb3/FR2159oo6yQJ9qZxg3Bugu58tcf1dtnqULCqnFp
	 l6Erx7UNdKE8makGvlV6S8swnyXghW4CzLOltWv06brU+U5kKsn/uRbLwZ+uZLwNppcWo
	 S1Eho4KJ0yl6wv41aMpPBP6fg6rVoS+cCmdjr/OdF1OFpK6KbdShY0h+QoV8yWT8XlIXz
	 hhxjjksJ+6XRtdHZtIKBAXn17euBH8yLNKrPsPjCFkppv//grHMqB+mDloXW1BkhEm1Z7
	 eJAxHM7eg237olgNs6erq4pxMgGleSdOT4fTj9yC7H8H+STUcnzYJEktsfP3fnaPGYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WI1ud+j1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 287BA606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 21:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WI1ud+j1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF5681F000DA;
	Tue, 29 Dec 2026 21:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798579807;
	bh=IL9YBPoMX4c4x89+rmD79a+zbpgukyYpR20KfR/kvIk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=WI1ud+j1uhiWvMpWCVEGl/VcMYDlrfe48akd3JQsF1W/CdzrnF5GfHE3eENz5VLUZ
	 CxjcDMn0YcxV6KY8eYy3ObBcyT9BqyStcS/afLFNmonrypG9AtrdmFViAet3JMfGVx
	 GDBLTxQv2PNACZstY2qxQgtLtGbG2VkD7ftSsC/CWOfDjtZZJRrjH5p6t2SO669Cb1
	 eSVbPt/sSPIc/TGotO0DDMgbdO0Je0U1AAyquSESRBGE2JTjMEXjsl08jWgkXxX6Cc
	 absnGmX4Du6vV5KbOAO+OmHEVw7Sp6w8L+HOSBiVWN6DG07L/atUXnweNJNleU2YBP
	 GyT4pxaUfpREg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6CE6380820F;
	Tue, 29 Dec 2026 21:30:07 +0000 (UTC)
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
Subject: Re: [PATCH net] net: hix5hd2_gmac: linearize TX SKB if the fragments
 exceed the max
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179857980630.3068366.4036736287266842014.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 21:30:06 +0000
References: <20261218201612.93817-1-mmyangfl@gmail.com>
In-Reply-To: <20261218201612.93817-1-mmyangfl@gmail.com>
To: David Yang <mmyangfl@gmail.com>
Cc: netdev@vger.kernel.org, shenjian15@huawei.com, shaojijie@huawei.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, kerneljasonxing@gmail.com,
 razor@blackwall.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 19 Dec 2026 04:16:09 +0800 you wrote:
> The chip supports at most SG_MAX_SKB_FRAGS (17) fragments in one skb.
> With CONFIG_MAX_SKB_FRAGS introduced, an skb that carries more fragments
> than SG_MAX_SKB_FRAGS + 1 goes straight to the driver unchecked and
> writes past desc->frags[] in hix5hd2_fill_sg_desc().
> 
> Mirror commit b91e82129400 ("bnxt_en: Linearize TX SKB if the fragments
> exceed the max"): If skb_shinfo(skb)->nr_frags exceeds what the chip can
> support, linearize the SKB.
> 
> [...]

Here is the summary with links:
  - [net] net: hix5hd2_gmac: linearize TX SKB if the fragments exceed the max
    https://git.kernel.org/netdev/net/c/0fb5685531a3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


