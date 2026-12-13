Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179410;
	b=O641Tu81H2ZpfZvxmiRfM8g0IlpHuhp4HHKU8WgCv+f//rBjU/EtBqXAJsPFUYA0DPQ7
	 bs1YwW4wKup+jXfFxDRsoxtMOYaUiPPmZ+emJFM6z8RRkK6ipz7fy/p+NZxvffYiDdp2q
	 VopaqfYuhl94qRLZnY0QZ+Egu1L8Fnf9pwOXRunr4Rxl0lMIJmBYNxl6mjyLR4vjfJMaL
	 BfhzmVu4wklKzzgsnAyN6yrpCwVLg3XmteO+LPF2D/yVKYUwnz62UarObpq/3O/7x9CWz
	 qUwMZvdKq0OAdebuNtHqRDEpm9dBTY90aAQDWGSMzfPRfmCDqzsugBTAWvHIvNAUyfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179410;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=p0vzx91YD+Faq8kSCf6wr/PWkyuITYMCc3fzLo33h14=;
	b=Is4Ca272csiGnlsJk/mSIFOy6smGnljJWvr6+fu+W+DEbSJqw5jEfcoRHPzg/6Q9DYRN
	 0PBL0zH1PTyfJSo+Ag/NleOP5e4zVHFh7vo7TCmV7S+U1cOQSo4oNtmm/iHSKpEcadscU
	 +pCXakJGIVrNEEx0GUPRXupxLZzq+reMre7j1RG8RGgSIzVrFbtwxualzvVrFLB+oJDSD
	 bQ6TTUoxLAZiWyNRhih9zbXM+ORUMeTQmH7JawIETH/cuUAe+ZcLf3UDh14j3pCpCWF9S
	 NuWpLT0E1qQAaRepzP1goDeaZmJ+Yoa+/YHALLFco0QsJAZlT0CMHsmfeCHaKg0kWww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8bHitEz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE03F606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 16:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8bHitEz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28FD21F01562;
	Sun, 13 Dec 2026 16:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179410;
	bh=p0vzx91YD+Faq8kSCf6wr/PWkyuITYMCc3fzLo33h14=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=A8bHitEz6jQn7tiDIPHPCqdl9UbpjSYQyZMnYZvvbr5WpPXiUxX30lixQ71fZUrlq
	 ZtZDj6qR4WHWYYNPU2Hbt5xkgvFqhGGU9lPZPb58oJLRFFkQNnsFj8iWj+bMyebQyK
	 xHHMOv+m+ZysmOovvNOYtUm/iog7CUIIBzVGS1FXad1uwlqRNvXqfgxBuKI1WaRtP4
	 AZWJx9/VOUsTTSWSIX86MgZ7fVqnsIFIINLYUy7+z0TD5Qs4QaTybTvTVB2LpyIhqV
	 uygW/9321dIKCOXQ4cuch/ZW7sIEHRHNYPYo6L4EuJ5mjA5srpgeirdD7CRleMLIJZ
	 jQ/CnZit5FzAQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9F93808236;
	Sun, 13 Dec 2026 16:30:10 +0000 (UTC)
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
Subject: Re: [PATCH net 0/3] rtase: Fix ring cleanup on open and
 reinitialization
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179717940889.1885899.6605493058945200250.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 16:30:08 +0000
References: <20261207063632.4093196-1-fuwh1120@163.com>
In-Reply-To: <20261207063632.4093196-1-fuwh1120@163.com>
To: Wanhui Fu <fuwh1120@163.com>
Cc: justinlai0215@realtek.com, larry.chiu@realtek.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Mon,  7 Dec 2026 14:36:29 +0800 you wrote:
> This series fixes RTASE ring cleanup during RX buffer release,
> ring reinitialization and IRQ setup.
> 
> Patch 1 makes RX ring cleanup safe to retry.
> Patch 2 unlinks old rings before rebuilding them and on init failure.
> Patch 3 releases ring resources when IRQ setup fails.
> 
> [...]

Here is the summary with links:
  - [net,1/3] rtase: Make RX ring cleanup safe to retry
    https://git.kernel.org/netdev/net-next/c/d05ade5b60b8
  - [net,2/3] rtase: Unlink rings when restarting or failing initialization
    https://git.kernel.org/netdev/net-next/c/b9dc7b24f33d
  - [net,3/3] rtase: Release RX rings and page pool on IRQ setup failure
    https://git.kernel.org/netdev/net-next/c/ffe082c8abc6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


