Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386206;
	b=jzqTZIRuTYPzzRMQUKz47kLR4toSDOC1tbYZz5wjjSeAU0uKVHk10ckT6MOticNujurX
	 QJfGkEV3REWrqRodAWW+Za5CJmsF//EzoyxVUiTw3+dcYX5mYa+mte7UgMNaQdk4MDmLh
	 pH9aEwwK4HUpHRzhYqHENPmK2qQmECfw0/nefKyoG/T21+T0lb7Ln/jxVUY4GIJypazuE
	 NyHraZcCjpy4KZnBGg9pYnAZACo44z0ZDiryac3cinGJvPevTNmF3KdZY4blPtpJ2Eqjr
	 QjKje1uDfhL71x3GYocfBsqw/GWxXeUyNMQP7CEtzhmitRB2sESPjXeXgDWh0QE1KZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=dkW9RrroX0+o8rKVOyNGFpUIvksRHo/rzn27+A/pqHo=;
	b=IF0NyYiXTzw+6D0nP7OGC+ON3Nqe8vEKB9YUrkcQdc76d8evu+VY30I7NUDhBtyjc+Zu
	 mwjlZIrgRXqWooR+mIl18N4mpj8QS9aA4+UzxBgehl6DzvKeAtVGUJPhSKbTR2wwGq19j
	 lD4LJYeZsB35VM+dyEU64eHzE+KMgV0W7A69fZipixv2P9QPYCaDtuCsTtQEYmfaiGl/K
	 vQ8DgnWxhacE5jmsUWJ1hdd64F78ohM0yNJA8TeSx1uRSU+6tzdcY/ldICrNvErIcSKMI
	 nL0oqwvBup2DKMaHYeQiBMGNYvgdD5b3libpHmAOkEup1EL7eWunoBCFfKwIj/37RSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrEbc9y8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5B9606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 12:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrEbc9y8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 269E51F000CE;
	Fri,  4 Dec 2026 12:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796386206;
	bh=dkW9RrroX0+o8rKVOyNGFpUIvksRHo/rzn27+A/pqHo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=BrEbc9y8dIusyGMFJPIsB/es5yP8keYDuw83kDLCcVZRwOxa+AevMBSgGUlElPRab
	 qPGFrCzNbxBMkOIapWVK05w1nxER+YTfHYd+B/VLG+CIGuI5IjSqonkljWKLsirXWu
	 FYgDbY3E/aty7Ai+UuztF27lUEigbN9ASHibz5c+YgilUSJ3juhHqj5BpHJXZFw0EI
	 nMdY8jA42KI3nOQo4sxWcukYWcugL7qfCA/KhRUAN47zKE0MER/bSs1znF74XwDX+S
	 IQ3nwLCjWWj0D9aeRi9vXIip8chbKDeOacX8DswUVhzrphPJMK7k6xFcKK8daikh7S
	 Ct8Vjj3DGSH9w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CAAB3808236;
	Fri,  4 Dec 2026 12:10:06 +0000 (UTC)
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
Subject: Re: [PATCH] net: emac: Unmap emac phy base address and digital block
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179638620490.1070766.7846142602589584951.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 12:10:04 +0000
References: <20261126154607.4112077-1-fuwh1120@163.com>
In-Reply-To: <20261126154607.4112077-1-fuwh1120@163.com>
To: Wanhui Fu <fuwh1120@163.com>
Cc: timur@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Thu, 26 Nov 2026 23:46:07 +0800 you wrote:
> Commit 54e19bc74f33 ("net: qcom/emac: do not use devm on internal
> phy pdev") used ioremap instead of devm_* in emac_sgmii_config().
> https://lore.kernel.org/all/1474640854-1698-1-git-send-email-timur@codeaurora.org/
> 
> The error handling is also added inside emac_sgmii_config() and
> emac_remove(), but missed in emac_probe(). Add corresponding
> iounmap() in the error handling path.
> 
> [...]

Here is the summary with links:
  - net: emac: Unmap emac phy base address and digital block
    https://git.kernel.org/netdev/net-next/c/62ae6527877e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


