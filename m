Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698441;
	b=KwCjH/T53a1o6r9HMYPKqjhwhqAeQJYa6Fabc2mYuvDuo5n2/TbNCl4rY6KDMMwmJV1S
	 biIx0EoVInkzWI2lWnmimM3074Uf+nTx6RyA4DE1NM2FyXXuh1w6QgtIw/FHYAvx/tjKL
	 oIXGswreE2fgSiH7OjWPQ/hMVn2p6WTaRJkWKM4H4+p5ra//9sq6oJ2iIfuPhZTItPEYd
	 EUpYVMOojpbx1Tds38rJGiMbs9dP5zyQpzwD+jpM+uvzCiCtQiIzGOEyrhi8Y+XQBsX9/
	 bzv6FDH7eA6dPZpTrL8w1uKqksCIBoDQq0kwRra7dIv2qHvMPRE5D/P7ZGrbn7OkrRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698441;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=lBCbFyCU0ITdQrYG5KjWVT/R/FK5i55aVqDph99l6D8=;
	b=oFk+sfVnwlamOTfATfw+abz5REonb/qa0C9KNU8g/L9cjXO6c/pYZCAaNtbO80hRwOGO
	 +fstyv6aUIpKKRRgh8TcicT8sYxNRHIPM2haJG540V2fE4izF8OUTIx0soyLjvXV+46VB
	 kurHEcIZFkP5H5FSH9hhBUQCHvv/mJ4yLgrpMA45abOwPLETRYnl8oKC/H0ipEqp7DSbd
	 LEIBLb9wnBvDaXvB6e/qsVp3CAAny7/8vbRPDkVyclwBY7hA7ZXjbqGkciu8l2NvysViu
	 6tTdyZvlyG321OYkLP72jIrCdw60RLi2GsFW+cIkEUl1B4MQehhb3mOvyMbysTfRRXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNMESWTD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8F4606A68A
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 16:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNMESWTD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B76EC1F000DA;
	Sat, 19 Dec 2026 16:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797698440;
	bh=lBCbFyCU0ITdQrYG5KjWVT/R/FK5i55aVqDph99l6D8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=XNMESWTDVvHp4TwpVY6i55YlT98h5EVxiKN/mLwy2HnzeSIFORb5Bz048Lfclh871
	 O6QZbhuaGCan4/eWIABjqHXG1OnHwnUobz/DAgHGmixCFsG2ulWTRQh83S8/WEPty4
	 bozovKIrasWmtchfppmKf1gUfP7qC5LXWPMF6fyYRQuPJNOqrSPwGo+/WvF2yTGMpS
	 ywwRuVWD/K431+QtpBJP7uhyqooYvW/IRRoJZgSBK2iojaHE6OKAcLbovmZM3Rf+83
	 aO5BRKZN8bMfvfWQcxOnEMtktsze3yLyljf9wAGGUR2HraPlUL7fsoG+SRyDhtp4mw
	 EcAWEFX/TuM9A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACC7F39D0C2D;
	Sat, 19 Dec 2026 16:40:40 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net: stmmac: rk: Fix PHY reset control leak on
 probe
 failure
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179769843916.2390732.9571158835522432486.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 16:40:39 +0000
References: <20261213033229.799892-1-fuwh1120@163.com>
In-Reply-To: <20261213033229.799892-1-fuwh1120@163.com>
To: Wanhui Fu <fuwh1120@163.com>
Cc: maxime.chevallier@bootlin.com, heiko@sntech.de, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 p.zabel@pengutronix.de, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 13 Dec 2026 11:32:29 +0800 you wrote:
> rk_gmac_setup() acquires a reset control from the PHY node. If
> rk_gmac_clk_init() or rk_gmac_init() fails, probe returns without
> calling rk_gmac_exit(), causing a leak.
> 
> Fix this by using devm_add_action_or_reset() to release the reset
> control and removing the explicit reset_control_put() calls.
> 
> [...]

Here is the summary with links:
  - [net-next] net: stmmac: rk: Fix PHY reset control leak on probe failure
    https://git.kernel.org/netdev/net-next/c/f11559f43206

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


