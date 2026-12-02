Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181011;
	b=TqgNFEvLOwK2XeOZwAU2FwKk6vzsF9+0+XZvQm2/i2dyMEAXatZ7beBOygyJD1jZA2T2
	 /xeiLxiauuxbU7BiJX7aDpBMV74Ttxuw+yvPCAxe82VazdPDvTfll6/MlDuR4MEt8fsaW
	 anWPlUJfIBpYSegu6gWlyZLFQ7FPKToO2roncSsdvFs6HzryZCjbh02DdwMY6SR7QS1vp
	 P8GxUwyhtbjzZiMtqoYoFkR54sGxgo8N2gQ2DyEydLX+azB3pcAdL5ulUe/Ibbk39r9RB
	 k+XLsk6u/ZaR7/iMl1M8IrRwj5tduLPANWrX7BYDbvBFTGfGqSEDW8CP00CicaOTJ8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181011;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=GwU3pK8b13Lb3zP9qLXAai+l1dlaVWwK99o1YlrABws=;
	b=PUGg71NDwmi5aEfDVI64i6zN6BAJ3Pq5in8UNWvzq2JHRo8qRTOUdlduP5cypdhnDclH
	 8pqBr3wcGJKRYDRCRXfYqkCO8SXOjXZOEfEqw8ZzIhkDXZ6ujl6AfMLGsZaozDFeMtMt8
	 PL7c23MBKVzx+K1mp6ORWF5BHV39bW/VRzbRWhlny0tfnFnbv0u1TxaII/CTjxpryoDeV
	 8iydTR3AWtbmrxChnShTPKJU02BWuLg+aL4IXfbdFgx/HkBv9iouN+ewAqHvuDH6ZYvmK
	 IkE7ZGDMEnRCqru+m4gwRNNTetFuGPprCt3zFBbwjx4A/sXjr8SkyjodoYZkzTKoANg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFR4jVjr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72054606A335
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 03:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFR4jVjr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F39F81F0089B;
	Wed,  2 Dec 2026 03:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796181011;
	bh=GwU3pK8b13Lb3zP9qLXAai+l1dlaVWwK99o1YlrABws=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=JFR4jVjrP1mDmJTbui8rKWc+ozpI2A4FiBgulVAqZyBFdJmlD7qyZxl3Exdnmw8Cw
	 iOTQFAemDQ+J2aCMkD4CE8WHlhJh6RPaVniyHy/emVKp0VHJ/niOXdDlS86U5E1fam
	 sn3I0DRCJjePkvO5cNuKcfDjjEHM3U54mU+lqser0qQfrL+1fLgsdnEROPXP2rxVLQ
	 57sbVIXfdOLA4F/l/Z0bcKSeyVHia5RSEFrAOjHwmsi/4o1GhwTWJ4+zV9b8dP1khi
	 Yw2fQOB+HBubjqmVghEQUubS7RLl8Mid5XxTqFw4UPa9RXQUFoTuiQLUqJem7UUI/L
	 0RVa/Ed/9/DQQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB914380821E;
	Wed,  2 Dec 2026 03:10:10 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] net: dsa: lan9303: add LAX9303 dev id
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179618100950.1147029.1005680934559458505.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 03:10:09 +0000
References: <20261125185625.3692515-1-alexander.sverdlin@siemens.com>
In-Reply-To: <20261125185625.3692515-1-alexander.sverdlin@siemens.com>
To: A. Sverdlin <alexander.sverdlin@siemens.com>
Cc: netdev@vger.kernel.org, lukas.stockmann@siemens.com, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 25 Nov 2026 19:56:22 +0100 you wrote:
> From: Lukas Stockmann <lukas.stockmann@siemens.com>
> 
> LAX9303, automotive version of LAN9303, does return 0x9E04
> instead of 0x9303. Add this as a new LAX9303_CHIP_ID.
> 
> Reviewed-by: Andrew Lunn <andrew@lunn.ch>
> Signed-off-by: Lukas Stockmann <lukas.stockmann@siemens.com>
> Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: dsa: lan9303: add LAX9303 dev id
    https://git.kernel.org/netdev/net-next/c/d251bb5b9056

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


