Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510813;
	b=0GdIyUVAP5RURGexr/SAsL8IGTTs8yUL6OrBtb3WJpi/3xBhqY7S5CqSpkrcq2zoW3ez
	 s6gqbqBLzdXt1zmH2A3g0wOv1k9hUjsMT3TSz6MgcFOlGSF5IeMyCTW6J6lTUXnly0z4T
	 HauaA78fo+U/a01WGjRE5DZqwSYsuYKZtUMqKYo/28L+l2Onjg+siRYp98wRWYqWChqCe
	 3OIH0SG0Tu7iKExULSzlNW16XS79Bh6DCtLdpf9I56GfQNYy04MIUHuRWHieqHZC/vgPo
	 cP8oMTr06p9tbnWBYBn7tXEr5K0l051fB7+TYRB77eaU6k9r2/YAJ+ijo4SLHC2toEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510813;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=u0ztOh3ykql4tCbrc5MBtTfhWTY5adm8HvIShSqHT88=;
	b=jXFALicK+UV6g7lhi4giXt7Tr5oV7viaEpmsA/M/7KiMd83bZbgcbaf0WqDE30xkl5oG
	 ib/Qf6xf94J3+0u+1JkIZiYWPASsfryDaDMtnFny1JHgDBARnfP3M8MLnvGxC1lPtSUDa
	 q3GwZ7ZRnxP8KtcDAbmgt3WbGtZ6qNoyhqV06FbIh8BPO0AX7r3mj2hxUtNrpXXVwFqOV
	 +lhWTZe3k6Pb7lIhgaEtzszNI5KllcLv+HeT07f8WyerTyQmukdzYuqCtyWYtAHdTRTdS
	 x2ybjDMoXz6oSfXwjgpfhbgB9Ppv8aHOMjuMcU6hc/CVtQq9A+8JVcYm7bxhws3RBxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLlFnOyi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED63606A682;
	Tue, 29 Dec 2026 02:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLlFnOyi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48D481F000E7;
	Tue, 29 Dec 2026 02:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798510813;
	bh=u0ztOh3ykql4tCbrc5MBtTfhWTY5adm8HvIShSqHT88=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gLlFnOyiJt7MTS3MYudXkexW8HMfvfCWgYc3rn178tADODyTC8SutZfC8nz5Ym4ye
	 PfENoA/ecjd4LjIonOR9UL6wR7FWbpFv5sHINGH42RAvYBy2ilOqqfltdAZe+N9ydx
	 kyRvP6P+QUnDLRsfff+qrWqD8cPXcdlC3xeUJ9AnTAd9BQBU7QzRgPL8Dy112Rtkv7
	 KybMWDQzeh6/elEEbXQRngTlWiVPu/nLuX7Iq5dGNKD7TlMdQIxEMm2JgIOymd/zsf
	 iRrhmOS2cSSDTqXxm8bIf6pC7E9qGYOGcjQSYf2CsVbGy9q16thqDQHFQhQ7cBW3op
	 J0aFvYxsBZs3Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D7B0393106A;
	Tue, 29 Dec 2026 02:20:13 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: pcs: xpcs: wait for USXGMII rate adapter
 reset
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179851081178.2124538.568998487185192660.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 02:20:11 +0000
References: <20261218032700.1024695-1-zhangfei.gao@oss.qualcomm.com>
In-Reply-To: <20261218032700.1024695-1-zhangfei.gao@oss.qualcomm.com>
To: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, Jose.Abreu@synopsys.com,
 maxime.chevallier@bootlin.com, shengchao.guo@oss.qualcomm.com,
 bartosz.golaszewski@oss.qualcomm.com, linux-arm-msm@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 11:27:00 +0800 you wrote:
> xpcs_link_up_usxgmii() sets USRA_RST and returns immediately.  The DWC
> XPCS databook 3.41a, section 7.6, step 18, requires software to wait for
> this bit to self-clear before continuing the USXGMII link-up sequence.
> 
> Without the wait, the PHY and PCS can report a valid link while the rate
> adapter data path is not ready.  This was observed with an AQR113C on
> Qualcomm Nord: the link came up at 100Mbps/full duplex, but the receive
> counter remained at zero and traffic failed.
> 
> [...]

Here is the summary with links:
  - [net,v2] net: pcs: xpcs: wait for USXGMII rate adapter reset
    https://git.kernel.org/netdev/net/c/8ac3646fd403

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


