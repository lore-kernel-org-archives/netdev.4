Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007207;
	b=rXZkxGSJSdMY9uliqlsLO0OVIEJB32fJSgObDrWbPA6aJAyy7TD8x4mk0OicuAd5AS0e
	 hLb7wnUPwe7xYY/7o5FVWl+JzlH/PYzcl/f15mv5v8oK7GuLU/VTOr4tccdHy+TGg1dPu
	 tdDQbCqJmyQSVzNVxilBk2gMHl7MrRquOMoAjSZ1YOBg716wwJ1JDLfl8APczhoAJ/jwa
	 sMSkQcN87iN01tymDF1JfA6WIyIlvzpBmSNN7PT69MEvklXNi5ahRZ1dGyiFtqa4jqgPq
	 2RQZ8i5aJUNzzE57ibdMbJld0YDkWoKLj7sZbRzaDT8fXjZHp9AzUYtUcENaI0OCUug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=IzWjxpR0XDsHUsa9GIOJqo7EatmeTmrFpaGogZAjiMk=;
	b=2eFkFxMdMKlKPZWd3HFy5KjOt3WMslTKN0dGfqukjldHtrWwtTXH2nIePV7uVEsy6pm+
	 FWqAOh6g7+VYq6dE4TWzHqWwFfBiAxbrkhdvUaLgYVLy1ppK7kg2DHVMvqVoXW3eb0wzR
	 VBw1ypg4qWUScQElfI3Q+G5xl/UMEMuKKf00QhUM9woVWOX8ws0M9yCSiSUhK8QXwrZbX
	 qSoRdgh+F8zFterJtenDYUWJSZiKij6O9OHys38MWgFDZyfxdXu0O6bQfQ7Jy9jOJfVQ4
	 NQ8kQrD6Cm0z8/jLEbYxprYhpkZjsYCVNizdY4BQ7BtEL4GGMxm95mcOpdNkpSfWz8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m240Oo4z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A55606A68A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 16:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m240Oo4z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF4DF1F0156C;
	Fri, 11 Dec 2026 16:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007206;
	bh=IzWjxpR0XDsHUsa9GIOJqo7EatmeTmrFpaGogZAjiMk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=m240Oo4zJKTIrsfmFVlFQ7QPUmQ5RLbd4ts/2svP23GPwJp4s+obDvV7IFv8aeuDF
	 ElhyVGjJvNCx7ZUuaxpNPAeJbkx2pjznd0BCXW9/LdC1EDda9xDLKI16NGOgfEFuA8
	 nWAQebuYnCEedQdo2YSzQOPsyOm/jCN/fnM6g03ZRaaZrETHkls7Lwdz6nc0rj9abd
	 gR3lbE9275baLjjnHs3M4aoTQUsqSP8svbugq36GTZCW3muzeRrwLTSHYsaYy6zy/l
	 cx2MdiD4kcpPJBJekbyQ4ubpDHPzu7lGM0awn9DbG4J0a8/UHuyNLExG0zXiv3ssoo
	 Wbsqq+2BQ3m6A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C29391B055;
	Fri, 11 Dec 2026 16:40:06 +0000 (UTC)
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
Subject: Re: [PATCH iproute2 0/3] ip xfrm: check reply lengths before reading
 past
 them
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179700720565.797133.11675854590393941133.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 16:40:05 +0000
References: <20261209033739.2472028-1-dave.seddon.ca@gmail.com>
In-Reply-To: <20261209033739.2472028-1-dave.seddon.ca@gmail.com>
To: Dave Seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, stephen@networkplumber.org, dsahern@kernel.org

Hello:

This series was applied to iproute2/iproute2-next.git (main)
by David Ahern <dsahern@kernel.org>:

On Tue,  8 Dec 2026 19:37:36 -0800 you wrote:
> The xfrm printers trust lengths that live inside an attribute: a reply
> that lies about one is read past, and for alg_key_len the key buffer is
> alloca()'d before anything is checked, so a large value crashes ip. A
> stock kernel sends lengths that match its payloads, so none of this
> shows on a dump; all of it is reachable through `ip xfrm monitor file`,
> which walks a file of netlink messages through the same printers.
> 
> [...]

Here is the summary with links:
  - [iproute2,1/3] ip xfrm: check the AEAD and auth-trunc payload before the key copy
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=6dbff5fdf6c1
  - [iproute2,2/3] ip xfrm: bound the anti-replay ESN bitmap by the attribute's length
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=872591e6a53c
  - [iproute2,3/3] ip xfrm: bound the security context by the attribute's length
    https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/commit/?id=6819f8761136

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


