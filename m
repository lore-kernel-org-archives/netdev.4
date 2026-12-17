Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527411;
	b=oKuv5Mwb5Wol5uHhIWGr2Kl7l9OXE3lQNls8TIO5HrM2/Z6X5wVTRioPFyNB2ZZcHC46
	 2nKgDZ372IG71krc1xp0bZ8UQChErckkyhjRQmUJBNbYufIScRuHOMXA9rax+t70/YrzR
	 Wft4KBxgtFgu2eLi7ATb1XoefOGYdco4dAxlot1FiptqTl5SK8OAhiPP2z2Md/l3eNATq
	 jb/EnMB14eIroKvmjFWeL3PACPOC6B/Ak0ojh0oZjpMpThyNBV4imHlXrZ+ZqkUyUwwiU
	 9eLfemewxxRIlwVs7HadaxnECNXA8RTH/6tV9mHL6yfAy44W+Uao2Yb0k23U5kb39pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527411;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=d5E8qPguu5PmnQ7fHeiqqSC9/rzUpO7t5ieOCAbDzP4=;
	b=QtNJo2YkIKuWVAbF8wbib1SRA/lNaRfzpnvya5m9ihj9I1HnjTsszAXMy2v4W+opdb+z
	 wacohKuxG93WijliuDlvJ7JGjBpAuiopValez85Ovq29fTqaE2EpPV1X3/Q2R72xfghhP
	 aSUT5Dt906a32bhIJRn2KkRYTY5HnwQ5Mf5uyI5h8z7LSn6d7fTT3wRxQ3zSFKdC6pDmj
	 xXl/iPvMHHxZ0i1fuBJS9dEM7aaHRsosKQSnQnkjPS0gNXqhRoiHDf33bURwYmKx01jFd
	 odqMxGYeHFMVOaVYpRy5WRGf+kSiTIZE3D30mWvAKmGAga2e2uo6ELP+Kky7rkgFhog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CnC+w/cQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338B0606A338
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CnC+w/cQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5B5E1F000DC;
	Thu, 17 Dec 2026 17:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527410;
	bh=d5E8qPguu5PmnQ7fHeiqqSC9/rzUpO7t5ieOCAbDzP4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=CnC+w/cQFBqgJb6B3mygYf506K0AYCvkQmNJOx2ZQ7114WTveOln6JRKt6eyvPaSo
	 EtG2J3ZpI3J4q9+DDULJ6e89EjYGOtfH8++Go+Oq9e29P+Wfa3AW3bW+yOfZmQknMQ
	 /WBwjiDfZcuQIsZAVttCC6UCCmMdfioougp/ApsWIrYjYBbkpD42DsMLZGHQaIW5Sl
	 9xFyFDDT7FfJgMTi9+Zv8UdS4lp3klsu1xswPm8EwaX223WiNLWNYDdsEGTVPQKsAY
	 LMxQCTvIx2SwvC54Mmiom7EsSL79TN8yjZD1FP2cRYUQMzG9YsK3hQvZwRMpEMzYLN
	 +yoMKkD/XohDQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACB64380823D;
	Thu, 17 Dec 2026 17:10:10 +0000 (UTC)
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
Subject: Re: [PATCH iproute2] lib: grow the hostname cache to 256 entries
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179752740948.566927.783388579401451008.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 17:10:09 +0000
References: <20261216192854.580098-1-stephen@networkplumber.org>
In-Reply-To: <20261216192854.580098-1-stephen@networkplumber.org>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org

Hello:

This patch was applied to iproute2/iproute2.git (main)
by Stephen Hemminger <stephen@networkplumber.org>:

On Wed, 16 Dec 2026 11:28:54 -0800 you wrote:
> A 32 slot cache is too small for a long running "ip -r monitor" on a
> busy network: a single /24 overflows it, so entries are evicted while
> still in use and the same reverse lookups repeat.
> 
> Use 256 slots. At 280 bytes per entry the table is 70K of bss, and the
> multiplicative hash spreads a sequential /24 across all 256 buckets, so
> the 4 entry probe window does not saturate.
> 
> [...]

Here is the summary with links:
  - [iproute2] lib: grow the hostname cache to 256 entries
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=2b30f8301a46

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


