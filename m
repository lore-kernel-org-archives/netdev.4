Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797639610;
	b=TjtB6Uj8UJ6rgtJluWOKDhmWE4ts+nRACuetWibn5RGjtIb2wlRystu6BRhheJxB9qNV
	 FF6gpRPKs6KjvvCsc0YUeYblO2iv15SedeVw08QzWN93dw+BkhGgLJS7riC7a6n+6alL/
	 ull5psF4Ao5NGGph31+k6BeW4suZVxwVLGtkIUbUCJEEVxcHzuTFn8DUBedLgqHn3FQiv
	 PcNAjbAHAX3k8EzGZ3JNy6FgBppjU6oqADXhr4BMJuVNghP5knDvlgVibOoMFzXL74oHj
	 oSX+UBROBznOncRLdaemeC1IizpjBooM2tT1CLXsaFQC4R+v/g2b5DR6on7hOJ0Utow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797639610;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=xoXRWBp8YLgGiNOFQUFe3RQoqDV7cmugQF5LFV4AGT8=;
	b=J9oVqrTXAhU5ySNxx7ORL9D+kIRbb0ZsO9levHFCuKy76MAsxHdQ83ItoXX9kPkLE4ns
	 3wV2GsZTgaHTNBV+3gXD50C4ZZN8sFgvR/LLInA6UjU7Hrw6eSQ3nCfZqmh2ZxjTNL50E
	 z1sOBnEUkSm448g1JaOvMYBVdEvjXub990HHSAC25x9/gr3qmxQiiFWfvhw2AkpzHGsfV
	 CsGIb2bZq6g+n8QFdiUzm4irizpeQxjhHrBM8Ppa/J2/GMfFeJUgEDlgxnGLL4djrDJCE
	 e0hO5xIUSK197tphmCtvIDJ1ywa7efJQPFWpLuKdtxZk+6tOGU5WgZpI8hvw+f/4oyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzU2490V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D5B606A32D
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 00:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzU2490V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B62621F000D9;
	Sat, 19 Dec 2026 00:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797639609;
	bh=xoXRWBp8YLgGiNOFQUFe3RQoqDV7cmugQF5LFV4AGT8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hzU2490VVPkIC4rIVqv2K84C8cN0bdde4Nilnb41jxR1YvhNyVbmQN1wM6rIax3qx
	 c01fCEKhCX0NUlAURknfD8kgkGixKaFzcBy/XQFw5UCmySpewhjKgFl5j4MwDGWiZG
	 JiklBubH4hmrcOvvfFmeTveZPx/LWq3tegiaA3XHPgZw7OOtWFgetSowYeBZBZMjLb
	 5IhiXpvjMlG8B8pV3hSBIkyJv0I8FdcJmjfAAacrkPTaKyaupkFzzGuRCgDKhsN83c
	 9SFuwj77OPsPLWkllcr27Ejs1WaCvyljPz9ElJngwMLHXyCiPqj0M+nYsDkr5kylXX
	 0IeAkKh53xClQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACBC039301A8;
	Sat, 19 Dec 2026 00:20:09 +0000 (UTC)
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
Subject: Re: [PATCH net v2 00/11] net: phy: as21xxx: Fix a batch of driver
 issues
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179763960850.2052940.3942359370339161068.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 00:20:08 +0000
References: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
In-Reply-To: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: ansuelsmth@gmail.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, kernel@collabora.com,
 netdev@vger.kernel.org, maxime.chevallier@bootlin.com

Hello:

This series was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 09 Dec 2026 05:22:46 +0200 you wrote:
> While refactoring the Aeonsemi AS21xxx driver to prepare support for the
> 2nd PHY generation, a number of bugs were found in the existing code,
> all dating back to its initial support commit.
> 
> Fix them in this series, which was developed and tested on Gen2
> hardware, and additionally verified on an Airoha AN7583 evaluation board
> with a Gen1 (AS21010JB1) PHY, running a 6.12.94 OpenWrt based kernel.
> 
> [...]

Here is the summary with links:
  - [net,v2,01/11] net: phy: as21xxx: handle stale link status during autoneg
    https://git.kernel.org/netdev/net-next/c/301f83085992
  - [net,v2,02/11] net: phy: as21xxx: handle odd firmware on loading
    https://git.kernel.org/netdev/net-next/c/6ddbf3ccab0c
  - [net,v2,03/11] net: phy: as21xxx: Use the correct mask for the speed status
    https://git.kernel.org/netdev/net-next/c/c2c38048f62c
  - [net,v2,04/11] net: phy: as21xxx: Correct the 10M speed status value
    https://git.kernel.org/netdev/net-next/c/9b95391043e0
  - [net,v2,05/11] net: phy: as21xxx: Fix LED hw control set for unsupported rules
    https://git.kernel.org/netdev/net-next/c/9e5322ca2d77
  - [net,v2,06/11] net: phy: as21xxx: Report the twisted-pair port
    https://git.kernel.org/netdev/net-next/c/011f505410e1
  - [net,v2,07/11] net: phy: as21xxx: Add LED patterns not relying on 10M link
    https://git.kernel.org/netdev/net-next/c/b231cae0e096
  - [net,v2,08/11] net: phy: as21xxx: Remove unsupported 10/100 link modes
    https://git.kernel.org/netdev/net-next/c/6857842f69c6
  - [net,v2,09/11] net: phy: as21xxx: Restore the LED events reset by the firmware
    (no matching commit)
  - [net,v2,10/11] net: phy: as21xxx: Configure autoneg advertisement via IPC
    (no matching commit)
  - [net,v2,11/11] net: phy: as21xxx: Fix speed and duplex reporting
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


