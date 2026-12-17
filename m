Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527412;
	b=vx9Oxz9S19YVmISlnVKh+QqHO1zOMN03lhGaSxXP62YUrltVu2rEVwn+uoN98A+ZnGQS
	 xwP4vuxVyRuvBRLPiIPlT2Ml4VW0maSMOY6F7bHg/dbMOQMzyVDRydJrFZXCWUEvNmOk0
	 mfr6jWkNM6GJ7dmTup9y7ZZTbe1tMXtrPnq1BpXbxi7OexyYlYpSw8bVx0xoYnEnt8NaC
	 lJNTglZ+U1QazGwP0/yRwijRurqAG7vMhk89ESrdlPDjBY9BJPKOlXviL/ji9+JhWAj8G
	 YpVOKdv9Eq4vVyoi1pOJ6+gDrPrB2rriSysnxd55UbScewf4YuzyLPTaa2XzXTd86qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527412;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=w18ZADP1dH5pPAK7tq6KO1FX0+M5v4jrSLTtA5RtCwk=;
	b=ay41mdbc8hoS3eeh6BCSrFgEloX9fcFwSujbv6HYxl72mwQ3Bnav+uHXE8B4cfo5rHRu
	 oR3nJRMDRntxUnUvmMXzgKn7DkBkVIAOEyUiZXOH0FD0jf73UpmjwvXGS2Gjo1kBOc/Lx
	 TSRfJZFqSCPZjPRNmmcE/lpnC3bhd2etOJosDDCpBG/YOWbzxEUo9doHdMCMafy7tBux6
	 kSI9YJvhBXRvAgu+rr5bjjyg56de3Uqtnbglcmeu6IinOlzhTOU66YBqZSUolAKLfN6tw
	 9i0+1QNdYCUjaOZYLy2ndREBWam5YD0DdoYYnsiy/H9O6f1CvHiCuS4DE6s8SzFcV9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K405fV/H";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864C2606A680
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K405fV/H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D5D01F000DA;
	Thu, 17 Dec 2026 17:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527412;
	bh=w18ZADP1dH5pPAK7tq6KO1FX0+M5v4jrSLTtA5RtCwk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=K405fV/H6v7lH0t8/tUh+S3duS1r+ZRjQ7SkOz9H+iEPH9P2C+lGoJ4GhqWZqAQBt
	 QtHInWgUefKStPFuer11K26x2cV4l/UaQFVCUWXQQFRN6A4qHhJ3Digkb8ztWdF3IR
	 +l1MkXBdMH9svGcABpx9RbAQHvyCim9NUvNVefCoNpBOYE9V1MH8bddW9hNTu0yGyk
	 megMpr8yFD4HAEtJJ66rk8LQeYoWOonUnEEF47L6TmhL33lBQ4Hzelf3VcyCnHgr3L
	 qduDZPB53vU+izk7SZzJkC6UhTAjxEQCVD/0iIYiVSPMr6htz8hI677+oka70zrFmU
	 GHSI3BXxCUieA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32B6D380823D;
	Thu, 17 Dec 2026 17:10:12 +0000 (UTC)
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
Subject: Re: [PATCH iproute2] ss: don't report error if SCTP or MPTCP not
 loaded
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179752741073.566927.6099262362878763880.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 17:10:10 +0000
References: <20261216221037.932274-1-stephen@networkplumber.org>
In-Reply-To: <20261216221037.932274-1-stephen@networkplumber.org>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org

Hello:

This patch was applied to iproute2/iproute2.git (main)
by Stephen Hemminger <stephen@networkplumber.org>:

On Wed, 16 Dec 2026 14:10:36 -0800 you wrote:
> Revert 6e635576 ("ss: report a failed SCTP or MPTCP dump").
> Often sctp or mptcp modules are not loaded, and the
> ss command should not print error if that hapens.
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---
>  misc/ss.c | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)

Here is the summary with links:
  - [iproute2] ss: don't report error if SCTP or MPTCP not loaded
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=63596e651379

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


