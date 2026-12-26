Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326009;
	b=VFozW5e1hfQClO6hvKukwT0AVI1es5ZEnOglZFCA1u+7135MAe3KhQK28vyksDqwZZYR
	 mJWwAxawpP/uuYVx9xmIQku9dgSmjvh+zG6dE1nmKXOeD1dzO+pOePra/TG7/QFduzmWk
	 TA3dLJwoF5lF1VNv9KVSiZApZBugTwL4jWH6ux7vCwPP0APmqfBEDI1dDRbW4zGxrIDS5
	 mcRZooK9QyNyoFy2jtULd8IgJ9Woy51D0qct1HM+/ZglAJhx0rv7kNDXq9khaYtl5vpnh
	 1wplUOqvbFW/fkDqEdPriBKoGRgdJ/KbOtLTHZ1LnUkP7gy3olx07cVIFF8NW6PC+XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326009;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=eGP8+OKTt/z9PgirVGLnqIQ49wAJHOvHoIf6SO7d9X4=;
	b=ltlp0SBB722bbx0xLClnCxFX+J5aBo5EKEHZRsrtBcz4/wsc/bGGgh25gaoCfcJ0dK+N
	 iKsKGhiaZu7PVBV+TVwN8Ybv0hDacBr/d7pMzueHn3nL2t/dVG3ttJ9R5hXmQycVkVXmY
	 4MoY5gR4zw9rDvpZJM0YWnqJk2Pck6DhKReneSc8tGJgt0a+o9Eil7XffzYGuGEFkTMo7
	 WkTVSoV8gUxdceCDd6siuHbdAhkqeTkBI8+d8Hwk5WiQEVM/6ERE64qcqemTFy0miBxd8
	 pjcvEXq6IBcXgVkom7Y3MG+sHOhuUIxOrrWFfXpMBT5JQGb0zN3ZYg2TT9mxO/Xrdow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jf2fHUIj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B63F606A32E
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 23:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jf2fHUIj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CE7F1F000DC;
	Sat, 26 Dec 2026 23:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798326009;
	bh=eGP8+OKTt/z9PgirVGLnqIQ49wAJHOvHoIf6SO7d9X4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jf2fHUIjd8u/LhgMlhKSxQcLCWjj0JYBh+vpW9VEjlY6J3L8jtyVtyMgHpzBKJ+8V
	 0tQN9sSwbAy9RvUZtgdSc0HLZdDAQRa19cNp2DeCOLgQWN+/sDxPUtDJjjfmLJO+Iw
	 wdT/u/hhQja6CfR22yGyT6qMggTEXF7Jl2IkPoBYmeUFOOfBrhJPf7F6B8OFbh3gWw
	 kwB7O4U80h5oIHByNBVae0kAQAPw52s1Hy7/ogeOA/E21oqm//SZIFOf3LbENRzwWU
	 +WEFHA2Wnyc5lQ6c1vfPW9YAm/bg7XBMKfk5ajB9LoiIWHce1XH/nFIRogrcYqquqr
	 cFUe0UPVV/u7Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3D47392653D;
	Sat, 26 Dec 2026 23:00:08 +0000 (UTC)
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
Subject: Re: [PATCH net v7 RESEND 0/2] ptp: serialize requests and stop active
 EXTTS
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179832600753.1065663.8393921564175376345.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 23:00:07 +0000
References: <timecard-ptp-core-v7-resend-0-6bad78c9-ahmadexp@gmail.com>
In-Reply-To: <timecard-ptp-core-v7-resend-0-6bad78c9-ahmadexp@gmail.com>
To: Ahmad Byagowi <ahmadexp@gmail.com>
Cc: netdev@vger.kernel.org, willemb@google.com, horms@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com,
 rmk+kernel@armlinux.org.uk, vadim.fedorenko@linux.dev,
 vladimir.oltean@nxp.com

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 19 Dec 2026 00:20:24 -0800 you wrote:
> This series is limited to the PTP/PHC core. No driver change is needed
> to apply it.
> 
> The sysfs enable callbacks take pincfg_mux, as the ioctl callbacks
> already do. The core tracks successfully enabled timestamp channels
> under that mutex, including requests without a pin assignment. On
> unregister, after the user interfaces have been removed, it disables
> tracked channels and preserves existing cleanup for assigned pins.
> The tracked channel indices go directly to EXTTS requests, without
> changing pin assignments. PPS is disabled last, before source release.
> 
> [...]

Here is the summary with links:
  - [net,v7,RESEND,1/2] ptp: serialize sysfs enable requests with ioctl paths
    https://git.kernel.org/netdev/net/c/b61ce7ddc8c4
  - [net,v7,RESEND,2/2] ptp: shut down enabled unassigned EXTTS channels on unregister
    https://git.kernel.org/netdev/net/c/23f8efe639dd

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


