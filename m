Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723406;
	b=d0ZewR53KIy9H0PFfSD1GS6L9EkX87+g4q0fbMowFytgz3T0fuQLYz1Tht+cx666Rhrx
	 lPKyNH9e9CKG2rt3IL/wlS8Sq6zfji4XlFZsrOGHO4Qx6Yn/b4SuHUtlznKOWuxdotUGg
	 s2a2WWdsJmF5PZkBFXJ3nkbGUp9yt7wuzMv16MOwhnjqROaWTMD9rqOnAYHm8Sc/nQ3xP
	 Ab1N4g+iA3Ufl8pQkOFa6gOCB1nMASi2pJC/neroGzPS9sn/iSMr5sqJoh9+VgmbOrUSA
	 EHQ8loh3H8mqKlJc7qF4qARC8u17/sBiuYNpgXZxLs6gOboJMtqLbKdUXPlTK1HU3FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=4N5AkSjtAPRkuwQskkYlbzaaJM+4xaL8L0cz1gjGoH4=;
	b=ywH6/01EDJXz76M3Wnc+fMdRSkV7cozw7VrgusJPJ5PMICfu/Dp7AvD8XjsEXZGPB25L
	 ONAPTIz2dficoHiusTOjCmWozvXWRPUc+sTuejFV0k4igB/hMtV5nXqeEFfbqNA8Eqa6d
	 uXYi6iOxK/PMvavlUG9IIFP7/g0TLENBhGzk6MGW12Cog8gBK/uvcvb3cpKk1Zr+U6ID2
	 DxxcneOYsCDU03xvpIlOt9EdUnAsAjynMF+rbN+62+QwAY3tLYNHY00pArNfcR3rxK8fe
	 2tJ78NcSqnQzJx+4EL7SAlouXIJldqFnTEllzAv4406D9K7ROARsR7Vebpprif+xQzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBR7Wj5Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 408C0606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 09:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBR7Wj5Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCCDA1F00A06;
	Tue,  8 Dec 2026 09:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796723405;
	bh=4N5AkSjtAPRkuwQskkYlbzaaJM+4xaL8L0cz1gjGoH4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=aBR7Wj5ZR54BTXVtBTHZHzglnc7K4cRDQwXytN7t0c9I59MgXv2MpfRjbJM79KFkD
	 Bc/3mzxVBgfnYdq35uDipbmc8kHNseClDdbAo0HVWHGhQ0b6XeRRXPE+Y+W5f0qMO5
	 LTXKA8JOnJM1mbeEUJvtFGt91oNCqH/0KULiUSgm0Sx3fQBXv+R385oXOMXgzRIFHt
	 y6HVV8b7CKuZNgiYawWSYzg0mAWQhpO+3DDYFgkiYeG+2CsUurITzaA5O8EGDDuhXb
	 wPqa43BSCINBL/kzoWe3ku3qhv1ctNiwH4IEqWvg+Kt6OSHE8CUAq91DJD1kEwWicp
	 Y/mzyCjBe45mg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BCB3924FC7;
	Tue,  8 Dec 2026 09:50:05 +0000 (UTC)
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
Subject: Re: [PATCH net] net: stmmac: hold the MDIO bus lock during the MAC
 soft
 reset
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179672340466.604023.4666494783867128408.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 09:50:04 +0000
References: <20261202170439.2911343-1-setairidis@gmail.com>
In-Reply-To: <20261202170439.2911343-1-setairidis@gmail.com>
To: Savvas Etairidis <setairidis@gmail.com>
Cc: netdev@vger.kernel.org, maxime.chevallier@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, saet@hms.se, andpr@hms.se, besc@hms.se,
 miet@hms.se

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed,  2 Dec 2026 18:04:39 +0100 you wrote:
> From: Savvas Etairidis <saet@hms.se>
> 
> The MAC soft reset in stmmac_init_dma_engine() stops the MDIO master.
> If an MDIO transaction is in flight at that moment, it is cut off in
> the middle of a frame. On a Realtek switch managed over MDIO (SMI),
> this was seen to store a value in the wrong register (0x00bb written to
> 0x08a2) or leave the switch not answering.
> 
> [...]

Here is the summary with links:
  - [net] net: stmmac: hold the MDIO bus lock during the MAC soft reset
    https://git.kernel.org/netdev/net-next/c/05827910a899

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


