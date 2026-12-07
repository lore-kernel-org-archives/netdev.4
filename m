Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613616;
	b=BLy6qjT++SAd0EmGJX0VB4B1pMKPFrv+6z5hVE0dffzLMOo7dq0ZCdAZq7a/DlBgDQ4r
	 oOB0JJVMC683K8rnGHHQOWXnVYqRYWU/CICTSwHXOYJuBP1brxWfi2SEVJvM9/CVHywL9
	 W+khnOlwkygJmxOzow8yPLFtzUpTAxlPY85+krZHum+g6Xwtv3cPOw09nIcW5usoZ12eX
	 6+iQbypW5F1kZ/S3/FY0nABLpzab3KLWeZlEK2dnYXVX4MrxMIJ8LoC+U9l5Qz4cNb0Hq
	 Smm+1ZrusT4eEkrmygGf+PTdtvbatGWMK02of7henS5VwRL/k/Oe53DNG6jfxU8QQDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613616;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=uoJzqQ16lABwyBCy4JkMoH7ZuiEAy55PQd62zrxWwH8=;
	b=1Bc6Un2tM6UHVcPO3TJXgvzKXYT359bja9JQ+rtXkeBuU4AdriKTDfQn6sI98SIirwZd
	 7SZh9ylrqRkZ7LMNk/9Mb5azkthCaMgYTT9a9l6wKsI2bE+bkdfo9tixdB9Dkp4iSqEu8
	 7Wix41whIPCMf3j43LnrmxJ9tcWTq+VrMJge/pjhApY5957BZKJP6i69mvGZuYxuJeLxg
	 tmqbIpVGAjGTX5HcYY9uxxqMmM3CJfCU9XGql8XiQ3393j2IfTtJM07AnodvRbY2Hl/po
	 zxMhg9WL4bdshXZYcxbmfd8LD5L+TaUstWUFDCMyHX1fi/0HjdsnGJmzvT0K3HTeohQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuGb4+B2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D950606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 03:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuGb4+B2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0ED41F0093B;
	Mon,  7 Dec 2026 03:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796613615;
	bh=uoJzqQ16lABwyBCy4JkMoH7ZuiEAy55PQd62zrxWwH8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ZuGb4+B2tZv/wojGNfzQT8ircDVW5ExwgMeG9dtQBhOUsfn0eh2DfJLX5Inxb01SZ
	 gCUTbUrnhL3nrnbfnaJXHm5EyZuOjS9HLcVkQBwfMY0hIshFkFOZw+oxAiOZvYBSWS
	 VRmsH/maSjPSUyqrA1fBknKK/99MrInXc8fJY4BZckEGgrcCc2984A+1Jb1h05y7ig
	 E6cWbiBH7QbwB5JNjPzFiQ1+3Enht1LYMrZevemL1MHWr1EgJ+gB6QJpWzS6Pf6LoP
	 8LvWDE4f+I1V2gGureJxpdMl2cUpXLvBDmk2LAL69392QttQTn74yddkga8S85KeYe
	 Syl0Jftp+bLFg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A173808236;
	Mon,  7 Dec 2026 03:20:15 +0000 (UTC)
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
Subject: Re: [PATCH net] net: airoha: deinit PPE on offload setup failures
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179661361414.3364559.9010169531029230054.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 03:20:14 +0000
References: <20261130074419.98169-1-zhiqizhangg@gmail.com>
In-Reply-To: <20261130074419.98169-1-zhiqizhangg@gmail.com>
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: lorenzo@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 30 Nov 2026 15:44:19 +0800 you wrote:
> airoha_ppe_offload_setup() calls the NPU PPE init callback before
> waiting for the firmware-side configuration and before initializing flow
> stats.
> 
> When either later step fails, the error path only drops the NPU
> reference. That leaves the PPE side initialized even though setup did
> not complete, while the normal teardown path calls ppe_deinit().
> 
> [...]

Here is the summary with links:
  - [net] net: airoha: deinit PPE on offload setup failures
    https://git.kernel.org/netdev/net-next/c/89f37b2eb090

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


