Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796273409;
	b=IsotIA5YPRvmm2TVV+5pdefEByzdf3Yw5gcPbL/gSu5ZBKxogtNIUdLaASCxGeEuc0M+
	 hyPmmni+Uyr1tXfyAtRf3l/Fcw2dL3w8y0cZk2cg6f52ZCUyN+AVxfQrHCwDoiaLYuH+R
	 CMu7c4g5xAY1Bpr984w1InWdlC1y/El1CqLUPP30g8M2zeqlEq3mb9jl8jGGH3+2A1C1o
	 NBvzLgTsVzd8Lt5fg3aP+w2gp3aWu2sKt1WUnjSye2DpC3lp3/qv8B3xzmtA92GbByvUI
	 VYyjocVxysdwfN1GF4VDAkQWuxMBI6eRqsFeDhhFJ7pjMZ7UuWZXSBHOouGWW6q9GUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273409;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=3//MW5DbwX1z1JQzPLOmzljodACwatpVgOAy6ks6eRA=;
	b=kKbfAUUl/5tpxQuY+zDSV294E6ocECJoSt7SZ6OvqgSVyXVqjMi/GAH5hictroqb697M
	 mqEzpXuh2z5QcqyW2k3CiGryJekJOnHa/Sonrs+MpAonybfo0+JzdkRAEC/Z6d1KnToGu
	 7p+nFbH10PocRuvdwDFY/u++gFh6avrEKg6dyPhExc4xEidVP4RskNiVXvgAK+huLmHu1
	 9qd4Gr93rSU2Z8iw8nwVUUJlBp1Nvse9w5Np4l3jc9lAmy7bjO8BZZHQJwnDm1d/PHODv
	 X67glaseTgwORNrrQesnHw1k/f89ayNSaHuZhM2tPkChDQRlQQtmZebwUbB0ukXDJNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhBYhA3T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8570606A68B
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 04:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhBYhA3T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80C741F00899;
	Thu,  3 Dec 2026 04:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796273409;
	bh=3//MW5DbwX1z1JQzPLOmzljodACwatpVgOAy6ks6eRA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jhBYhA3Tu287m/YQcwLGPYD08sX5fap8RADIgn1WgmJfuBYH2k+0b0BL2sbvEn+o4
	 Bcw1RzwN8hdv92dLRjWQ/jFmkA2CyHUjsLLcvw9xgIJLeaOObzROMrtO68OQArHPpY
	 uJOc3g6kXHaGb+PCIaVwrbMOXUM0JjVFU8EuHvRKYwa7XIbUnzBqq6K8Rvy3GNMeVm
	 kX9fgiITp5XLlirBaglX0RSSBm3oxVVXLx7Pq3dRJftgPoREOlB00b/KlzM8dn1Cln
	 M8uNgzEI3T8bn4efMznSahq/T7SWn/ksMzZs1+JIK6drkB+Le2We0oBQR5t0KHXK0S
	 GNRebzqjigs0w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 718183808236;
	Thu,  3 Dec 2026 04:50:09 +0000 (UTC)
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
Subject: Re: [PATCH net] net: stmmac: dwmac-socfpga: disable split header on
 Agilex 5
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179627340799.2363143.16513928345050538946.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 04:50:07 +0000
References: <20261126031300.211248-1-jjc@jclark.com>
In-Reply-To: <20261126031300.211248-1-jjc@jclark.com>
To: James Clark <jjc@jclark.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 rohan.g.thomas@altera.com, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, alex.cramt@gmail.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 26 Nov 2026 10:13:00 +0700 you wrote:
> On Agilex 5, received IPv4 fragments are corrupted when RX checksum
> offload is on.
> 
> This was observed as corrupted downloads on a Terasic DE25-Nano over
> a PPPoE connection with TCP MSS not clamped. It can be reproduced by
> running ping -s 2000 to another host on the LAN: ping reports every
> reply as corrupted.
> 
> [...]

Here is the summary with links:
  - [net] net: stmmac: dwmac-socfpga: disable split header on Agilex 5
    https://git.kernel.org/netdev/net/c/aad22dd62f2e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


