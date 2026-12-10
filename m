Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898625;
	b=P6dqlAXUnEoCQUtezEIGN0YjT2NKeco4jIFSGmyDYZ1TC9xUaFVJ8odg59qDdIxGizZb
	 eloR1yI+qqI04EW+BBtWA823tfbt5HMosSqTd/WFhOSst5WyszIdarPl12EbEPA9avw2Y
	 d1/FMUfNY7+I23iNcaGHG9e6J0N6ragrOWCHzUCLlgBHm2PsA9bhARIU32RsrwzOAiKBi
	 0gNycqDpAHtYDl2EAqB7ej2KGb63hoK/PAZwNDRjXqnGo5ibXIu5FNieM+4vzFNeqWzqS
	 BuGacHqGencBp5ye9NG0wHLwU7l+BnMASDf9MmEXEfMZ9LHhIqrjLcN4jmlGSLsPCng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898625;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=oxOP64d1BChVLAQhfm+KVtKrRZ4665bnmAdLKmFg91Q=;
	b=HxGNPUYIAg7ORQNM2Wr6SFvVA8K9BDiJeSrMvsW//wEyhQvmRnOwbAOHL6a94PQCQcGz
	 MQx6Pbtyj/jFK4fhi8DWwYCrWN8OtWZEriMx04o33avYF34hhPa6vVweD6QhmOS/9JGz2
	 EXZWHji1QuQGII2ADxGC0rcnY5Wxx97np8PZvgLqGbSApE6VEtxJtqNGZ3nM59lLghfn5
	 u0zsnF6SpApHzSzKqQWF0aHBAFS4pJfLLtyIocbsHKlf8kcLd4BBxqQlolhwrxNp1HgHw
	 ao1WBDxmjNc+cQSaL52ulVMXcb9b9tqOavx6c5l9Tb9At2HP2tsRaSRirZJnYKoYHaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6jZoiuQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCC1606A33C
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6jZoiuQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F1531F00A12;
	Thu, 10 Dec 2026 10:30:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796898625;
	bh=oxOP64d1BChVLAQhfm+KVtKrRZ4665bnmAdLKmFg91Q=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Z6jZoiuQLOm5PB9pCX6seEnDbzbycDo4ilMPyJkR/3Pt1Tu3Pl73chymnE+BbpWbz
	 IVB3Nftin8d/l8Ohg/xufb4bC+NqSk6LEerPeXxtWFsgg7Fp0v8xthdsYXj9/hn3Zi
	 MF1uN6IZkotLoDxaR0MABPxeD8tgGy406nNV9ejwgKrB6+YISN01i7dTDYwPBexgbR
	 uQDka0hWrS+wNvVCY3hJMqEpZ9nxZZ05G0FeZ0JTswp4sPkWwnbKmf7sRG5gu2NMWF
	 rM/VcnhgfDRCsl6+/Q2njVOgcxZWnbipdxaZTaUBgFoEei3hNh+Oid7byf20elhJQt
	 qFagG5EbbkyeA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA413811950;
	Thu, 10 Dec 2026 10:30:25 +0000 (UTC)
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
Subject: Re: [PATCH net 1/1] batman-adv: clear skbuff timestamp on send
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179689862366.3003581.4711943995894959467.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 10:30:23 +0000
References: <20261208065017.2848256-2-sw@simonwunderlich.de>
In-Reply-To: <20261208065017.2848256-2-sw@simonwunderlich.de>
To: Simon Wunderlich <sw@simonwunderlich.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 b.a.t.m.a.n@lists.open-mesh.org, sven@narfation.org, kpanic@ff3l.net

Hello:

This patch was applied to netdev/net.git (main)
by Sven Eckelmann <sven@narfation.org>:

On Tue,  8 Dec 2026 07:50:17 +0100 you wrote:
> From: Sven Eckelmann <sven@narfation.org>
> 
> When a packet is forwarded, it can contain a tstamp in CLOCK_REALTIME. But
> fq's scheduler expects a the CLOCK_MONOTONIC timestamp. If the timestamp
> wasn't reset, it will simply drop the packet (horizon_drops).
> 
> commit 8203e2d844d3 ("net: clear skb->tstamp in forwarding paths") already
> fixed this problem for the IPv(4|6) code base. A similar approach is taken
> here with the more skb_clear_tstamp() helper function.
> 
> [...]

Here is the summary with links:
  - [net,1/1] batman-adv: clear skbuff timestamp on send
    https://git.kernel.org/netdev/net/c/29430956eb57

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


