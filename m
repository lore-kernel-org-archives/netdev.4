Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698217;
	b=15CsNOSs90/vfj6bSEARSvKgKTxJIhzzV/lsSjhCDeZBULE6w0u5lNgwX/OLV8C8c3MU
	 QqvPESlGRNrmwzCIdUztKLK3jgq1jY2TFmPueZtzRHeKz9MjWPLO1V5MZJQbi61cy58yG
	 T6+jnotglEd0aEs/XmbFST1xgxODH9mCu2KDJjgKTMYGvb5/7U9eX8om+FPcvzzK78uFQ
	 UmiOfA5zsgZbpDC5vekOpEk1SR/D6GFD25BbK4jAA/axlPot1RQiuopUnxAmwL5ZRrPym
	 Z4ajowiWzNTOfMnxWhAZ3KBM2yfJp4d1tFJFO4BLtx960h9GqCvLnhFHwvdKSLcTUmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698217;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=IXhOG6cAxQeOcPXuX3D9W+IYGQmt1DawBbySgJKS3Tw=;
	b=aDmhPuJovIHoIcsWpdk+J6pKP/rIaqB4pkTo7001JbFiUMcDKJ/BTe5byqhUcwUwGrwF
	 B5mHg4bOHRw+ZF6FtAUooBXh+D3m69u9BZLjFb1chbYJK7OHXpVujWchakDhJv3FAZofx
	 dgDJ6ynU4dPwrsFG5Jubqd/2xB8L2DOt1HFG/PC+H+f+k5mfJ3KqzAp9U1C474ZyEjLfj
	 S99vc4XwRJ2Xf8jP/aU2TkrzLHGJAuAQZOrxT2MlI/gsDT7/k2FNxn1M6Zo2l0vapke8x
	 xCHfdMK/mu49oGCMgR3Zbhq1Wzfq49k5q/2olDtQuCcn5KptBtD2mbLo7MbZ5pMDLpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqBHXDwz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F20606A6B3
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqBHXDwz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 657611F00936;
	Tue,  8 Dec 2026 02:50:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796698217;
	bh=IXhOG6cAxQeOcPXuX3D9W+IYGQmt1DawBbySgJKS3Tw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=RqBHXDwzo4WJsOBjSIdeimPApXRCux7/ycwoBZuXsVpG814alp7pKXEk2gDfx6RBQ
	 gGrUEyW48KuIgawh4hsDFwlKijkXUN7iKOH5uFOAvFeLBuQhD1W8oO7j+BEPuhi2u3
	 EO03Wr3gLb5/hJbeJqUgiZ+2XodegZk6fUlOmPUE5c3MYxd/V5ukxGX4Lo09aIyffk
	 VLjBvbkLYF0ot518pBkIDyWxCcQBgAbqHGZOth6knrAEAmxfA74XZIoPa+F05x4eSC
	 WEqUlarPdHmRJgCXCdXMuwt3oJ6vzrEQ84rshmnUBpRuBUuDAYXpzNr77nFJlb8kGC
	 2wo/arWtguOKA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59AB83924A6A;
	Tue,  8 Dec 2026 02:50:17 +0000 (UTC)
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
Subject: Re: [PATCH net] net: dsa: bcm_sf2: don't warn when BCM4908 port 7 is
 not
 used
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179669821590.427128.10422814832099220806.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 02:50:15 +0000
References: <20261202095743.157195-1-kudzo51@gmail.com>
In-Reply-To: <20261202095743.157195-1-kudzo51@gmail.com>
To: Kordian Chmielewski <kudzo51@gmail.com>
Cc: netdev@vger.kernel.org, florian.fainelli@broadcom.com,
 f.fainelli@gmail.com, jonas.gorski@gmail.com, andrew@lunn.ch,
 olteanv@gmail.com, rafal@milecki.pl, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  2 Dec 2026 10:58:35 +0100 you wrote:
> bcm_sf2_crossbar_setup() connects port 7 of the BCM4908 switch to the
> internal GPHY4 or to the RGMII pins, depending on the port's mode, and
> warns "Invalid port mode" otherwise. A device tree that does not use
> port 7, such as bcm94908.dts, leaves that mode at PHY_INTERFACE_MODE_NA,
> so bcm_sf2_crossbar_setup() hits the WARN on every call, from
> bcm_sf2_sw_probe() and from bcm_sf2_sw_resume(), although nothing is
> wrong.
> 
> [...]

Here is the summary with links:
  - [net] net: dsa: bcm_sf2: don't warn when BCM4908 port 7 is not used
    https://git.kernel.org/netdev/net-next/c/acd017c2d4b7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


