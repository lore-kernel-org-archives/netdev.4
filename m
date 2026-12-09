Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793630;
	b=u9V+eHcuixWT6EvdQPxh42HQ/BRWltpMc26/GJqCeEFHix5e14weRoeJQuhClnmdINeB
	 ugdwX4hqK5G4omjTSjZFkMIIA12Io+u5i8OkcEJqoys+iFOwBP53D3c+gfVcubsjCMwoJ
	 tGFcC3g5P45Y6Ivdbwg+QOyj9R/Sr8h6u27mb08DCPDexCfkNOxNjvobW2317dhxGQH7j
	 sVP/8sQOjYp+lw6N1KUA9SKoCjpgR7/QPDzHo4lQFRuWSaM+IcJd0cLTWvCDlT6jgIf3R
	 NzSUNECtqOIyD6rnCBdTnVX9cNME6RbRfhkUNekb/I2onBjUnxgRX/06VkSuj1euPnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793630;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=JqX/yl6RG0vtmAHvu9Gd7N0DHyDGLBix6OKpSdyL9RU=;
	b=GxEaW5vK07JDFr1WVnhaf/o0DAP5OhO6hXvG4ZU5uXaCTeSZudJKEpfgeV6PpuRlBIDw
	 XSi7mBq/8GvGQHUxQO7OcrX4LpkuA6HYTjsS2gcduO+p3SLNdaD/z4BZ0MGCY6lkEjviG
	 xVIm7ZUF7lpYHlh80uHyMdFQFh5LVDjLIa6J7FkP+/KpCzzTX4NihiID6NgIaBIgkRpjz
	 NCwPXNaLDwjnGz4kXRIY2lAhSClZ9/90GfjTFmdWXc+dSn78i1gib/09cJA/pLeYqP2xK
	 bhhk+ziZyDlWZXIuhnDlFkrGZo5wdgzELJJOZi09zbQBH1XkSnJkVGR/x6MjBNHa1jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g51es/kO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB37606A333
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 05:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g51es/kO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE02E1F00A06;
	Wed,  9 Dec 2026 05:20:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793629;
	bh=JqX/yl6RG0vtmAHvu9Gd7N0DHyDGLBix6OKpSdyL9RU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=g51es/kOUM1uXUXQu2tJZ1Ga7UDrJNfASk2zT1CH4KUBiswtY7nTx/59rhTTFxfH4
	 vb39Vg3oH/zRY92PKydSaXlLjmL8d2WqTSSY6pq348Wzn3zH1wpSc5yPhcIEYNbeiY
	 3kb+wGnh0aiTV7hemRNhRdZFjFiacxHg6AsnpfzAhxMNDKLnUVnl+w9ZC7AqYRs+bg
	 KlfTUaVyCg5q6yPeNSlkZMElHYZWeWFt7nhja2LJ1EZsnn8ukVG0rK/CrqIrUYtcVg
	 ap1qG2Sj3F5q9Cejq/ht+6Ehsw1NMnqSUf3V9zKXXDS03zb5feHyfPUcXd/O4JsWJ0
	 z6ZcP6aJAGD3A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3CB43808236;
	Wed,  9 Dec 2026 05:20:29 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] net: stmmac: rk: Fix clock reference leak on
 probe failure
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679362839.1636849.9004176900229087385.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:28 +0000
References: <20261203024525.586218-1-fuwh1120@163.com>
In-Reply-To: <20261203024525.586218-1-fuwh1120@163.com>
To: fuwh1120 <fuwh1120@163.com>
Cc: heiko@sntech.de, maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 david.wu@rock-chips.com, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu,  3 Dec 2026 10:45:25 +0800 you wrote:
> rk_gmac_clk_init() acquires a clock reference using of_clk_get().
> If the subsequent platform init callback fails, stmmac_dvr_probe()
> returns without calling rk_gmac_exit(), leaking the clock reference.
> 
> Fix this by using devm_get_clk_from_child() and removing the
> explicit clk_put() from rk_gmac_exit().
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: stmmac: rk: Fix clock reference leak on probe failure
    https://git.kernel.org/netdev/net-next/c/ad34f9a4feae

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


