Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180009;
	b=FPW5XHXfzRDFwienpS+kIHu6ndY3ynmt6SGtcChcWSEG0q/Gpze3UcJNItWc5/1v1+33
	 2ZF0Guk92SE5CWR2iKdcUUHKxG5PaEi2UuY/JU6afzlaalW4r/VtToPIv0caPdTwFFtYm
	 FN6MEf49ClwqGfGentIAuU9otmhVV67YEJGyQjpRH0RR99KVVMsCMLRjD4YxKu2w3rBBA
	 q3blofeZooPG/DFuNgXBHqhXQliXqld/NSRoo/Oppat2SAdgVdE2QppvqoVQJRRrOHooc
	 jKP94G3cEcZCEN/XX7axKoVGVBzuEVCyKh1qs3ZjFVyIeuA3ZxUuJ+TVEgpkNKCjHqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180009;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=R9ab4FG2ub/WnoRKj2xY3R4osELAPR6l/LcGEZimeis=;
	b=pdoqtP8rx599qIVGxw76SlD5PvU10AFPYVEdejWZ7XIJN8tM2d53LWdBzYV8bxPrEYun
	 eaP7PuLcFtV8AswuKyE7at2Z60iyKEfgw7iVdFb5XTOig6WATs2h990VUyzV4Tjh3/Lfx
	 3L3P8CG92LduyqqHLzvKoVcew8qknL08hJ8IGHFR0dKZBPjIfbpKi/0HwaqR8tbEGV9Uj
	 WqCSK6gZKpgKWP+M4SStbszocur0gMLmJLsxssyTDaC/HPBG90mb3Zoy5yeFcaMu/iOV1
	 L2TIm5LqJi0WjCjaM+mSbtWp0yEFzFefrZS9Ii5HdrT+IgbpfExb94XbtzGc99q+FLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOcMKWX7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F06606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 16:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOcMKWX7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FF551F01563;
	Sun, 13 Dec 2026 16:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180008;
	bh=R9ab4FG2ub/WnoRKj2xY3R4osELAPR6l/LcGEZimeis=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=JOcMKWX7WvOCIHsb/1vGSpgIttcKqBuoi9zDiZWxawq/blqiTDsbG/MF6QRZ/L0Tv
	 JOuR2ojx2INHPv7mbp6Ax3TanyNzaSHu+UxfW2vxTjTbxHNded3P+6OTEfyhaKtu4T
	 ZKiiIp3A7ls7uR3uvlV4VGPGQiACXyREpmJTtlgcTNsjEIzN6NTNd5scOJS035IKdF
	 E0L0KkERqiqcBiP5p1t3OnE3CclgBNorwVAF2SBXjMCyotx9lBpUhoT6H7I4jyd/fv
	 orIoYWRT+VykWgjwoihMkd4fnSXkO2DmqoUoeUd5+VWKgp9fOjtVMwZDaXWRJw7Pfo
	 dntF0C/F4LGZA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AFC3808236;
	Sun, 13 Dec 2026 16:40:08 +0000 (UTC)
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
Subject: Re: [PATCH net-next v7] net: sfp: probe RollBall bridge with one MDIO
 read before the PHY probe
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179718000715.1890785.1078319832192556320.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 16:40:07 +0000
References: <20261206140711.2753350-1-pawlik.dan@gmail.com>
In-Reply-To: <20261206140711.2753350-1-pawlik.dan@gmail.com>
To: Daniel Pawlik <pawlik.dan@gmail.com>
Cc: kabel@kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, netdev@vger.kernel.org, willemb@google.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, petr.wozniak@gmail.com,
 maxime.chevallier@bootlin.com, olek2@wp.pl, szymon.datko@gmail.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sun,  6 Dec 2026 15:07:11 +0100 you wrote:
> Modules without a RollBall I2C-to-MDIO bridge time out on every RollBall
> command, but the quirks for such modules force MDIO_I2C_ROLLBALL. The
> PHY probe then retries 25 times at ~21 seconds per attempt, i.e. for
> over nine minutes, before the module links up without a PHY. Each
> attempt runs from sfp_timeout() with rtnl_lock held, so for the whole
> window every rtnl user on the system stalls in ~21 second chunks,
> including the state machines of other SFP cages: in one test, pulling a
> module from another cage was only processed after the current attempt
> ended, triggering a WARN from phy_error_precise().
> 
> [...]

Here is the summary with links:
  - [net-next,v7] net: sfp: probe RollBall bridge with one MDIO read before the PHY probe
    https://git.kernel.org/netdev/net-next/c/a53bed0517b2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


