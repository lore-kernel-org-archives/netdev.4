Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793646;
	b=X5Q8xnQRv0EPmjdbP/mK8uLNErA4UPvLTMCY0+UroTyHZEqiRTxXGY6BrkUH6lmZP8iB
	 v7S4isON3qI79WME4o1o7r6h+Qh8YV/QqFtARsOSXjtBs6RinK/4TXHWCdYw1YtCvnwus
	 hrTtsYLbowz9P+fd4NGu0UeSZ+RRIEPx5WpmXDNE0ghQYPoo1Dny4d41dVavVKN0OoaE/
	 /+F7ZYzm6YXBzYWXDjozRC7By2+VSw7AyAXp0CkddcRPRxlrtqGGPX+BJXEWg4xsfpDTV
	 uUkN9ERgIaMkUw3ffJO2B5F2/Iz+3Qmy+tGB3j12L/TSmsJGvR5OeOjB/dsuvsHhkKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793646;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=KLYMkPMhYyM98rE34t3GkP+HPSVwlTqvZtvhYnHSEH0=;
	b=pJ5BejTeGMqpEeoHjZ6SZpKXP/8J7/h/wDRmnr4ZkhHsYd92IuGqR0CRQFLnc2xnFmNV
	 kItAdUthVbn8m4XZP3FHWQbI8u9ZizMrBxttK60O7pVs6MXHf2ldkVyYRJ+XLmOQy4S1/
	 oyzZygI/y3j2x+rp+OCTMjohaDoW/rKbOlwGs843CLU0bLgH83v8foVrxHitpvJndFiPU
	 0gtno87tF2/IFyDFbBDq064iLUYt/HGe8ymIkgLZ0b6haR4Oni8IPmKtrp5maQRuvfIqW
	 /OHRMil7d2bc+PrRb1m4+MCjr2ZGYB+LxArwbMyxWCTldK2XXvqhajagGG8IJITD1jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0HBwlcb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DDC7606A333
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 05:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0HBwlcb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66CD21F00A17;
	Wed,  9 Dec 2026 05:20:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793646;
	bh=KLYMkPMhYyM98rE34t3GkP+HPSVwlTqvZtvhYnHSEH0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Y0HBwlcb2QvkY4+NUJtfZs5+Uu07K7/d8N6DbUKPntkTaXUTNGec+a6hN6b6AbFv2
	 VUZji8w8o39TyuzKy30TYhK5YfUIeP4l0CxZPxqTPg/uzYTzMjERgdoKL8/r4Y7E/F
	 Lvez6f/zFBN3KKCxLAA9HUY1RKWjShYlyQ6S7ZisCCe73xg8WnwH8w0BMovErzzLAC
	 2wtTUKpnRLvAYQtm+dZQv7Rx4+MxbfMOQ5JHsW5p50wGC54PFecPvun4P89IpwX5H0
	 dW96A7NS6TJpVxtqYbwnSF/9+UR0p4Ip+bXxTfIE1UdDcle4924p6HgyMp5P8BhxhI
	 pPCDhTaou91cQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59D8A3808236;
	Wed,  9 Dec 2026 05:20:46 +0000 (UTC)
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
Subject: Re: [PATCH v3 net] net/sched: sch_qfq: bound backward slot rotation
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679364490.1636849.11386758893754553655.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:44 +0000
References: <20261202091853.78490-1-ljp1205831794@gmail.com>
In-Reply-To: <20261202091853.78490-1-ljp1205831794@gmail.com>
To: Lin Jiapeng <ljp1205831794@gmail.com>
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, paolo.valente@unimore.it, netdev@vger.kernel.org,
 jiapenglin@tencent.com, corvus@tencent.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  2 Dec 2026 17:18:43 +0800 you wrote:
> From: Lin Jiapeng <jiapenglin@tencent.com>
> 
> QFQ+ rotates a group's occupied-slot bitmap when an older aggregate start
> time requires a backward adjustment. TencentOS Corvus AI found that a
> crafted QFQ configuration and packet sequence can corrupt this state and
> crash the kernel.
> 
> [...]

Here is the summary with links:
  - [v3,net] net/sched: sch_qfq: bound backward slot rotation
    https://git.kernel.org/netdev/net-next/c/00f3452069c9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


