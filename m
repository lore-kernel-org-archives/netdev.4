Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508207;
	b=iT3Jl4qSR2SzhlQQxnprVCXqLz6H3buqXaXLWPtYxafxs+hNnY5avHbKf58mHd4kwAtn
	 qNoLjrtDVDBZ9so1HR7fVX2W+HdFfe1zEy8Ix6qT4dvk1vrdZPg24gR7ymqQRhh22Q/eW
	 45wGgdVX95JI6Ay+FoQvukPIbvNEys/ifHgEWtTAOIrTA/JvpKvCMaLK+a2PLmZnLXFMq
	 a5git1LQRWiz+y8Xcz83/4YeksOcL2SrYS1X34RrrbAiL3/UdLr6YpiekEQZf1RYFIGpa
	 NFofNN8XouUdMoM7rLKB2HAR8ZruBA3duA5NMp08crSQTkbYqvW19o0Hgx04lV4QchQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=lIEooaKKPJWermgUBT6jkF9cvPDEWVaHzYmehr4fxpQ=;
	b=4XOeQoJmvaeVSI386nOtuiwWNeio5zkHdgpoktOfVMYRmSiULzVnI/uxZF9kLVMhrHAB
	 1G1MxJoKRnMpuTmOv9G3e+YyyPgao3xctDKUCFJ6Xl3nHO4RNbpTjn/s6QkwgxhTWK28h
	 o4tA81tGj2OU/Pw7cp3+E8hGDcVuuk75VWx1knk6zpBNN1BoZuWC3UBOR1xSrXkrEpaAq
	 zh0WMUNG6/DBP2UWVMGgmkJKcWpUUDf4EWmwXY1F/PS5k2TDdrHLJKfSSmKsOigISmA+o
	 rhCCwaDWIpmj4e+DVqQ/KFq0vqMX//fT8GWBFRGsQKTHrkCglouyWi0L3EyXRkh9pnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awqb99KT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6055B606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awqb99KT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE1F91F00936;
	Thu, 17 Dec 2026 11:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797508206;
	bh=lIEooaKKPJWermgUBT6jkF9cvPDEWVaHzYmehr4fxpQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=awqb99KT7zOM2T60BjypUSPLKpxN9Krxm8Pbi3gu3VvV5G1jtJfpYEulOS0r8WqW+
	 KUJ1bgEqcyhuZG1LJfKYMcEznnUY2wrh8gf5sPJ0Tm+B8L/zZweUkWJn8WajOp5i3m
	 mvf2C3BF3mU2QWtK0pUWnC4LWBQrvIoL7kr29N9He041DSkWcyASXWiY/QhdKdxbfp
	 ZfrW9iP+HQQCN+1a/HIJQRHCQFSbSRVNiG7fgI5QAAOHeFEMmVaqQtIfywPpcypuNr
	 yDS2KrgET/9QHVRr9tCfktSE6B4am6QEbbmsSJH14fgVtJJ8XCFTMywHZPAHOCX0uw
	 Gx8V88ydUKPLA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C9A380A97D;
	Thu, 17 Dec 2026 11:50:06 +0000 (UTC)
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
Subject: Re: [PATCH net 0/2] net: hix5hd2_gmac: fix
 hix5hd2_free_dma_desc_rings
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179750820565.2347469.17156812048518356472.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 11:50:05 +0000
References: <20261211210717.1412649-1-mmyangfl@gmail.com>
In-Reply-To: <20261211210717.1412649-1-mmyangfl@gmail.com>
To: David Yang <mmyangfl@gmail.com>
Cc: netdev@vger.kernel.org, shenjian15@huawei.com, shaojijie@huawei.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, zhangfei.gao@linaro.org,
 lidongpo@hisilicon.com

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sat, 12 Dec 2026 05:07:12 +0800 you wrote:
> Two bugs in hix5hd2_free_dma_desc_rings() are found by LLM during
> investigating another problem. Not tested since I only have v1 hardware
> which does not support v2-only SG feature.
> 
> David Yang (2):
>   net: hix5hd2_gmac: unmap input TX buffers instead of returned ones
>   net: hix5hd2_gmac: release TX SG buffers when using SG
> 
> [...]

Here is the summary with links:
  - [net,1/2] net: hix5hd2_gmac: unmap input TX buffers instead of returned ones
    https://git.kernel.org/netdev/net-next/c/6c687b5dc8cd
  - [net,2/2] net: hix5hd2_gmac: release TX SG buffers when using SG
    https://git.kernel.org/netdev/net-next/c/11866ed472b5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


