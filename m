Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975616;
	b=cTjhtxhuGZ6sNJ2qOGhAb61bHX6bk2inclqNNuyjgxFRKCzRVrRLOjVaSVCxl5o6KdxA
	 Lp/jLBdMP2fnsuvotMLh/sZGJi1v1q/ljqtqg0dzi8R3Trcik1QmRKq8qfexlMvyXJWY1
	 /ipVdBbjRnAZNUpVDR9/HtTn+so5wktecUD8GjpJd+Bkk723V6H3cJQss7P0l+8v9K211
	 WsSyWm4vHxZY5AZ8upYflnu2mR8JIA6m5DgcjVCGJ2MYz8pAkhL+iVbVZNHcoWe//IEr5
	 k2H16IxGwHOzZ/OocE9GuvQaRPNtoC2IMbGa2XAH0mAd2kr7/4jeCHiq9EcPYK98Hdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975616;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=rWC4T2hdmL6EqSUlmJK1/yLIMR+HPPaL0jQrnfYFewc=;
	b=F90M8lZ57HGHWwAP2IXjQ+3JFcfBR+UIGRH5kuG1K7vOotRQeJDnMyU+T5YNxWjQWPJI
	 wAJQDkl0g3/TDV1DkBZw0Z9+Gkb9eb7v1xiWOCqvWk7tYgL7mL8wlWEWR8GrgKNDRDZHj
	 F8Q7YI0p3MhIkMRDQsHzuBlAQYiRysURGfduHGLdeBz6AyKB1dFCDG4QRslGiw/y1WQOf
	 pMq8X1YH/Z4fZjX2HXATtGtbXb0sPZTFYN6ee4tkQlVtzHQuxoUOxvj8MV8bXw9Kl51aU
	 tyxRR8GibAmRvWFIUqxoLUBOdSqZ48OVmagFJdE5fbJgwgt5q5ubU9NhzIlWoqGFniQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SaJ8uHp0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF75606A6A5
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 21:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SaJ8uHp0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7932C1F000DA;
	Tue, 22 Dec 2026 21:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797975616;
	bh=rWC4T2hdmL6EqSUlmJK1/yLIMR+HPPaL0jQrnfYFewc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SaJ8uHp0n32UQ+J97BoW3AIkKAYybbm0kGsiQ2BkikoD220AX73ex3M3XfA4I5xnJ
	 t8/NZKlYWrX6MnkeLGAFGb2LMlAZOGxxIuJRFaidKT2X+1mDzsdWjDOzdRog/gYmuX
	 g/S0mG/k/RlAC08qsJMy6zaOXYvmHyvedQBfRUhT2G3jvEo0MBd5k1Gu2GQu97JdOZ
	 ihGfQOumzURG8YRKwd0B5Y1kr0PeS4cJvBUf7HU81QmJctLvXYL9VBErkLwhHHA0Q0
	 ONHCIBtmf4b0rpxaq4qrSfYlrfoTYooWDm+ssyU8agsj3dL+tbedhWxPLoPxDB41Kx
	 8fAHRY1EaFhLw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB383808236;
	Tue, 22 Dec 2026 21:40:16 +0000 (UTC)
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
Subject: Re: [PATCH net] hsr: unshare skb linear head before modifying path_id
 in
 hsr_create_tagged_frame()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179797561499.1300017.5925916949493646239.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 21:40:14 +0000
References: <20261212030324.892292-1-pointerliu@126.com>
In-Reply-To: <20261212030324.892292-1-pointerliu@126.com>
To: Zizhen Liu <pointerliu@126.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 luka.gejak@linux.dev, fmancera@suse.de, xiexinet@gmail.com,
 fmaurer@redhat.com, m-karicheri2@ti.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 12 Dec 2026 11:03:24 +0800 you wrote:
> When forwarding an already HSR-tagged frame (frame->skb_hsr),
> hsr_create_tagged_frame() should update path_id on a private writable
> header copy rather than mutating the shared linear buffer of
> frame->skb_hsr in place.
> 
> Currently, hsr_create_tagged_frame() calls hsr_set_path_id() directly on
> frame->skb_hsr before calling skb_clone(). Because frame->skb_hsr shares
> its skb->head buffer with clones already queued to AF_PACKET taps (or
> forwarded to another port), mutating path_id in place overwrites the HSR
> tag header seen by sibling clones.
> 
> [...]

Here is the summary with links:
  - [net] hsr: unshare skb linear head before modifying path_id in hsr_create_tagged_frame()
    https://git.kernel.org/netdev/net/c/a10972952218

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


