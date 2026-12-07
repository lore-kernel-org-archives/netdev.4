Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646005;
	b=uY6PX1IjYJHob35jqSNMcOfacY+3hTqiunSVWHHcT7NczVBUi5jUyx5/7cQ8DM1ZPPmL
	 ddlTZ19ZDdGtsdftxB7ClLeipTLOISYGINz7SOSnrX47LFgIJFDDqwUmKwcQoueu1JH3l
	 9wxelymXSyeG09nB7KegiX/LRIQcefDxk+4Wif5ig4zBrSktX8nIqI+KJm2JrUvnYutxg
	 AIWzBmqjzrBb/W6a9a0vNAT48CntJZqrICFZBbrcKE9thSQh3W8/UYyZKPVE7Q5S23T11
	 PAaw4hQUWj8RKFZbtBYUxFWF1byN/zOug798E3fJUZtFOFVo/wUMbUiqwH/N4pxR2qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646005;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=N1A/JDTVExSmWBF5dHawLXztKZYPCYkygSG8a0Mb+U8=;
	b=QKvGYdz52/h+tN5E1r2eeNuUFbz2MlC8DS0yN6H6iPbI4M41lSNwDm+msnGv5nngDw/t
	 Z0WD1AQ+Edyypyjc+GZV5qITzlwaCKmS/5aBrOt2DUpdnJ8QvC/g5EorY7kGDPRC2Z95E
	 vbc0bzr+ewPbE86fOImaFi79uG1x/s4HKCuKC3JFyXoo+DF4boq+3zDeZA12hI3iOV1S/
	 aluFHZAu9UQ3hP0a5eQzXBuMY7MkBGMHFk+Bg0PCoA4WhCXcfyHCrlFBgTK4fKUJ33nwH
	 zPyLB1QvRaJSr0f3EfoeHmGKhNkQlxFJqQ8udXe4xSu5ebbylNe1EirBizdbZHtTh2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Obe7MubD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2AE2606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 12:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Obe7MubD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634631F0093B;
	Mon,  7 Dec 2026 12:20:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646005;
	bh=N1A/JDTVExSmWBF5dHawLXztKZYPCYkygSG8a0Mb+U8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Obe7MubDbcOa/KiVBKQOuAvPmfxblstJeU2aQ1idH/k8183enI2/2wYw/RYd2Jxjn
	 AOQzKZgB4HaOsK7I2mskgjZAXAED6BL5yQACPEtMwlFTVprT1eC+Qcdw0Y3s1SLosc
	 TepzA1UqYObniyEM5lPwUPKPJdqYCJEPuCL15U7c+JqhsAG7nsI4YxlPSDjePkKkXv
	 KRDigCpysBg8w8x+BZoEkAcpRb2hFnCwj+ukMdhrLPCmNpDwYxl2cTusKADXghGJ6r
	 eStTPX6CtJ7LNBgFYSeb3ErF2ttg7QpnVCKEtiV/Fk3PO3grC372DrBGEOmVZhKsi5
	 olanvJShWrG6Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A423808236;
	Mon,  7 Dec 2026 12:20:05 +0000 (UTC)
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
Subject: Re: [PATCH net] net: ti: netcp: fix device node leak in init_slave()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179664600415.3622203.15145050492088075488.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 12:20:04 +0000
References: <tencent_CA5A487ACC322AD77549468D51A8AB7BDC0A@qq.com>
In-Reply-To: <tencent_CA5A487ACC322AD77549468D51A8AB7BDC0A@qq.com>
To: Yuwei Chen <2522445001@qq.com>
Cc: netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sun, 29 Nov 2026 00:59:50 +0800 you wrote:
> init_slave() looks up the PHY node by calling of_parse_phandle()
> but never drops the reference to the OF node.
> Let's fix it.
> 
> Fixes: 0cead3a6a1ab ("net: netcp: ethss: get phy-handle only if link interface is MAC-to-PHY")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuwei Chen <2522445001@qq.com>
> 
> [...]

Here is the summary with links:
  - [net] net: ti: netcp: fix device node leak in init_slave()
    https://git.kernel.org/netdev/net-next/c/6ff2752abe29

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


