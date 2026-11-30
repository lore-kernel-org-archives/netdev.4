Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055027;
	b=4IL7UEISLQAdc4hHJkosaPuze4qdIVpTsY5FHQbATpU4att/P7/feSORdRMgLJoz8mtV
	 xOJWgXNuagJGfUORjYVFIeM4EGAQjI5m+6AeK7JBQM8X9t99axBhBafZJCvudle2FRy+s
	 2Gyj/QITegKQ7DDq3zkvl9RU+vER/Slm9LcpF3lL2WaZUHAhKGY9MVhcsN/JyxWhH5vNO
	 ZnIcUnBKPxpu0qtLCBB7qRBh4zRVDZ+SUheTbvODxh7NhfWz38hWHHkqRBtTjgyylsBz4
	 8vNfpl1JSPZN5JXquAeMCErsh07KjoVll7YNLKUzjNO7i+ut7dAlG+RvzrD1SQqCApQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055027;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=a3y+zdlOPKo2UWXiemTIZPcVKQb4/XMGrXMd5flT6XQ=;
	b=Suko2haiUp+Dp0EXHhQDKJHEphzSE/4V9tCO9kRD3ORyo7jpZkqESPmp9BmJwnouLCJ0
	 DJv4p+1SjxEZ2682uqH5Y3XXcywBTVEeEhNXARSUGy3TbnyfPdgUZp5zU8rUfLctgFnNQ
	 KyST72odzt2jfUxERLbnZjbR0ZY9OvRiaqO9hRmEfMFShslhDiAlC3aHjitC0vvy29yJg
	 rUxpU+GEVbPszlHCeuXONKjeSzgvZcmzN0OeKW85X4A5oOeuZGXtOzlq0ifTXN1Xg49UA
	 gigCiHSPRNWirlZMNmFAFjI4TesJ6fEylCVLTWGGx+56eNNRK2wb4a/fJwlbC5KlGGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7ZoQbFP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B68606A327
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 16:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7ZoQbFP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AD521F0089C;
	Mon, 30 Nov 2026 16:10:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055026;
	bh=a3y+zdlOPKo2UWXiemTIZPcVKQb4/XMGrXMd5flT6XQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=l7ZoQbFPDUyJqNwJN7x6Ww1sBmhcOGocK0l6ZaImLK6aHzsjLzBWaSbc1lwXK9sZK
	 JppD8TrcE0/vk+HO9oJdrKWevUZCGVdNnhyBdTed9YZlUC0ljMmk1eVHvSgf8/BMC6
	 ydIpnf2JWV3fLaoFLGPjN5/DIq5+m+S7Ebl30UNeDsD01L2k09+Ds1a1k32CgrNeLj
	 X2l32dsdRMBWPmTNuJGW5o/THa+LjPDkYQ1cuKqYvUKHqFAFicsv/e/TsLJiBnaW+L
	 Trw1sRgA7awqq3KTIcD4DkzNH4oMBFiBNGk6f0wdK9VeylB0LZ9XprShBM/uwfZRSC
	 AN8wc6mQ1D2IQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 718C339E4DAB;
	Mon, 30 Nov 2026 16:10:26 +0000 (UTC)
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
Subject: Re: [PATCH net-next v4] net: phy: marvell: add support for PHY LEDs
 polarity modes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179605502499.3403811.18384114976656139347.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 16:10:24 +0000
References: <20261124202054.1070702-1-olek2@wp.pl>
In-Reply-To: <20261124202054.1070702-1-olek2@wp.pl>
To: Aleksander Jan Bajkowski <olek2@wp.pl>
Cc: skyline@mail.ru, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 24 Nov 2026 19:11:35 +0100 you wrote:
> Add the led_polarity_set callback for setting LED polarity. Implement
> this callback for the 88E1116R, 88E1318 and 88E1510 PHYs. This should
> also work on other Marvell PHYs, but I don't have access to the TRM or
> the hardware.
> 
> Tested on Adapteva Paralella board with Marvell 88E1318 PHY.
> 
> [...]

Here is the summary with links:
  - [net-next,v4] net: phy: marvell: add support for PHY LEDs polarity modes
    https://git.kernel.org/netdev/net-next/c/9b6d22791961

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


