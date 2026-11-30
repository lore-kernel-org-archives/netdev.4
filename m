Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010631;
	b=gxksVkpN7EpQuryEpyEZ0AVaqr4t+04VgoOvodV6hJCi5Fghnf+eiMIXQBhRCD8GXdLY
	 UNRNK1pwyYfxgb3WWL5coVNktH/CFaKZ+Dd6bzWI4URwcUwsSqWb8EGxT5Umpn2cwdsOx
	 uBY7G7CJHBDIQoM+NktozU2gNMlZ+mC/FCr55cop3FmcLWrB2w1jRoOYku58NOpb5Rco8
	 7d53Sah1V5N8+bLh6/fIt+4sW/y3iKzIi4NPnZ03T9J2xuchx1glEN+lMu3wP876lSjN1
	 DBE5oaW8AyeswTuLkbuZuWuV6x4N4pbDyiXZFPfekoXDrzMS/QPMYsKryaoSFa2/qxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010631;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=5d6d3FF9cX7CK9gfrr18ys502al+H3ff5RYGiwlAeBU=;
	b=NeShRNoNjXtbU5sm4/cotObs2EynzDNPvZpJFBoafNlXYpeNZC+G4jdOiMuzPwWT63ge
	 o2si1RY/VYdeAD/+nUtRmA3fvuMpuQ3fqbYi0gKrwfESW2c5+E17Hg7bwNdspyosy9FTB
	 gvX5MYfGyhculTFAMVgRDUA5sWpxiMw3TY661LO4rMUBteh8M499BoGbkQhcwjPsjOsk6
	 6Tu2Js4sZt+Yi3QDHquur2BRggsAE9aNedEBdeQvwToj9NnbpYveYyflggOifH1x8OFvf
	 TIZhqRpuClVoKK4tI30eiH0u4zCZs/08TIhMu50ScxmVafFMw6FWicL4XqTHqtvMyqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSsRpPQA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E620B606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSsRpPQA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5FDF1F000C1;
	Mon, 30 Nov 2026 03:50:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796010630;
	bh=5d6d3FF9cX7CK9gfrr18ys502al+H3ff5RYGiwlAeBU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=iSsRpPQAhVCrfJtekOYyHX3fmoytx5ld8P+hYSfk7HYEA/DXVfXtaYrh4DEYhuAHj
	 A6MWxM1PmFcvE0nBG0XMT3yzTLfuancY9csrLU+M1sa5XoC78tL3oEebsg6vzAvJOS
	 Ghd7rQptoYQjMkUxRqbFxdioUpoaOIBi5JywsXyNI1PExt6dwOjMDElWJwM1pSGm9c
	 mF4THV+lOR7l2oWh3VS1VxuVidf+sGe5qx/35/BGqLGRfI9a5TG6SunQl4xJZIwsSZ
	 I+Vpo7pDLBtaj9/zLfyuqPByoJIit/P8TgxgUgL7qy2XCWwCIsa6QS66zXh9HWOj10
	 1pNOiYsrK9RVg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE868392EA7F;
	Mon, 30 Nov 2026 03:50:30 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] tg3: Add support for boards integrated with
 security SoCs
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179601062924.3033121.227471691361902449.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 03:50:29 +0000
References: <20261123035721.1207175-1-pavan.chebbi@broadcom.com>
In-Reply-To: <20261123035721.1207175-1-pavan.chebbi@broadcom.com>
To: Pavan Chebbi <pavan.chebbi@broadcom.com>
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org,
 netdev@vger.kernel.org, pabeni@redhat.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 23 Nov 2026 09:27:21 +0530 you wrote:
> Add support for Broadcom NetXtreme NX1 network interface controllers
> integrated with security SoCs. This enables proper driver recognition
> and initialization for these hardware Root of Trust enabled network
> adapters.
> 
> The boards are identified by their PCI subsystem IDs. Add the new
> subsystem device IDs and a helper that matches them.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] tg3: Add support for boards integrated with security SoCs
    https://git.kernel.org/netdev/net-next/c/c2ee2de40f51

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


