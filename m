Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793617;
	b=vE3doWVqkX+S7y5DJikCnuKMBLXkVLKkdY6SKodJdZbSr/ryYoa6EdgNbuMDs6wVeVXU
	 /krSv648cu1WhREshbxncCeQbkUbSIANeizMuwaASAYAmno3dq4gjW4ZsAQfdij0smDPZ
	 pabG41/bFtzsB8jaEV5AyjHzkFn+snbLZMQAya/Qi+qwqgXBlEDjY5LEbLYpVspyqO4I2
	 oD8nBZfFTYeMI8HeNExc3U7cZF0ZVBmlPKjPrHdW8Ti0EiN1OX+lYuFlEZIWH/7FZfsTP
	 7tG9HIV0fTSOgkRer1EXcmeublcW+u5cmYkerKRnCzpR2DY4lYj04QIj6+iB9GmzXsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793617;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=GozfArjltk6iIKXcSQpd/xp+Makr27Cst5yxVdzWwBw=;
	b=5TVmFxdnul8lahKoIvUPg4Ylxf2C73A01KK2zvRWX9/nJVgESzgabzNAiVdUhWqXGz+G
	 coz22ESIdtBLhDTGIT/iyzYvWq7gwPSH4wNEowVdO05QfIF8mAjBIdMzDbM7OSHeKO/V3
	 E7cnK/CKF2GrkVJNt+RUEJWXE6W2yRr+7CdZ8YyQXnuOJaxt5m4V2D/slvRp7e3I0F/g1
	 6whuDyO0Zp5QGck6z82wG/zwxMnqGAtrDuiF9EQlSyIMtgn5B3+afgMRZstg897SFtK+l
	 lPQfueaMcMBRq57HHhO9PLY+8aLZvWK3ahmR1c/pEr3gX0WT8RkSnaxllVepG2JdXdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Utgex1wk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D3E606A680
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 05:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Utgex1wk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63DD41F00A06;
	Wed,  9 Dec 2026 05:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793616;
	bh=GozfArjltk6iIKXcSQpd/xp+Makr27Cst5yxVdzWwBw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Utgex1wkv1Qh79V0iyVg92SntvM/VGIVlnNqs4SVWsN+SsK4LOMZAFDmRtjxdvGhc
	 bmIL2Y1k1Ezf2x7i/YO0l13NPNXUke4rX5V5cAt1bkjaRe1e02MR43WbI1iZvjFVQ0
	 EnHCqKj9jTcbALunB0iKU4nRf+lBmeO432U8Bnsic9ZXvAZTltzOBB0wY0kg732tei
	 C4Dl6uT4PhK4DqRiAmgrWmBerX0ksrmaS93IeHDfY7t3VmSd79QCH3M4gy1AN85kbQ
	 Yl/e6f4lKvJVHkHd/1+xs3Zx9zRC3xVE5H3tNm+ETTmTwJetkqKrlMlku0yF9lmNz1
	 NuhUvnGDTX0TA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59AC13808236;
	Wed,  9 Dec 2026 05:20:16 +0000 (UTC)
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
Subject: Re: [PATCH net] net: stmmac: xgmac: fix disabling flexible PPS output
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679361489.1636849.15128463509554025228.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:14 +0000
References: <20261205092716.17734-1-jjc@jclark.com>
In-Reply-To: <20261205092716.17734-1-jjc@jclark.com>
To: James Clark <jjc@jclark.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 Jose.Abreu@synopsys.com, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat,  5 Dec 2026 16:27:16 +0700 you wrote:
> On a Terasic DE25-Nano (Agilex 5, XGMAC core 3.10), disabling PPS
> output 0 with PTP_PEROUT_REQUEST leaves about 15 pulses a second on the
> pin instead of stopping it.
> 
> In the XGMAC register MAC_PPS_CONTROL, bit PPSEN0 selects what bits 3:0
> mean. When PPSEN0 is set, they are PPSCMD0, a command to the flexible
> PPS logic. When it is clear, they are PPSCTRL0, the frequency of output
> 0 in fixed PPS mode. The disable path in dwxgmac2_flex_pps_config()
> clears PPSEN0 and then writes the stop command (0x5). The MAC reads
> this as PPSCTRL0 = 5, so output 0 switches to fixed mode at that
> frequency setting.
> 
> [...]

Here is the summary with links:
  - [net] net: stmmac: xgmac: fix disabling flexible PPS output
    https://git.kernel.org/netdev/net/c/5b9348168b13

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


