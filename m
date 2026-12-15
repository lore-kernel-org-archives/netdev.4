Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351606;
	b=rkvkNzrphcTd7u4rS5eug8LsKucE0fYKypG+HTrrsEeY4ow8SPgnrZLtTq+sPZHJI4/2
	 0NQgshaD5plQvjlmLEGw2u5P0LOaeraoWgorbF6csKurow1sv9kLWNDs+C+DU2PPjv9EB
	 8dUtvaY/XEx4txXBru7C9kcv84jJDpvkwo+3UWQ323A/AoiwOTmClJf02UtJVLZ7peXMy
	 UvsAp5ysHqhMH5Eqcp/NQnVX/rcl1bXfX3FP6SfkEydWuzyrK8kC9/rzSDrgQFx6UJZhT
	 TYeL/NndS2NEcmo1LlMmwZH0xa8m8xasJhsbP3oBGMuy6mBQRylGyFhFFHfuK31qBRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=7AnCrBi9wfPrRbRlgWN2QVLMg9tatL0XYPttX3uSB1s=;
	b=XvOCvfxvUta7QbBwIIT7UOq5InJP6l47b9OVPmpq2IcnccqECROj30nZmfClDROaniGP
	 9MBnvKu11AvLmsmqyf5gYHBEa34Ixfjs63CjAssWUnBRiNrq7IaKJ9uYyURX3i547MO6d
	 TDVFUt019VPj3lpQnWNgLv62THTugw/5JB/qLRfLpZ/Swa0jFNuBeow4JX9u9186nTM/F
	 bqZ+wWMmTOx/vOU7n/hdkW/73qNhVMrQ1DKsEWhqDehMApBq7nu0MtkyW/Qc1YMbOWhl7
	 OHXGeNswr//d+CLbnqpOTHf/xVkzTCY6SI3gtItcwUQGPHJMxZlo8WpeK3du48HfvGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGVT6qcf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8342C606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 16:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGVT6qcf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 282411F01564;
	Tue, 15 Dec 2026 16:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351606;
	bh=7AnCrBi9wfPrRbRlgWN2QVLMg9tatL0XYPttX3uSB1s=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ZGVT6qcfS3RJQiGgMsHZopjbbYEuxMiMpvUpRi65FPoJ9ku2NM/qHsmqzAPEIvW9c
	 mcRIYZkm3gR0oXe45YIW6ZDJMeZIaapwP/Qaj7p1dBMl+1FMAdXk1pEUKO6HT+rydK
	 yG1U/7khKfBCZTIxg0a1lNZoiW6WUuCe+F2jjgBDBycEj40lRqyLg94gj15ZxDkBaT
	 IM+uVMubtr4TgMP3MhsRGUFXN2vna6TBDK5mriYBAmvBxbE+etk3ha1GYZfg7pA72f
	 XbFioQjsCt4YZzzDlfmBOUsqWx3+S+cZa5K3mNMuT5BUkHOMcl/tnncnq1uRQg2f/h
	 b9FY82QxjdTzg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB82392ECFB;
	Tue, 15 Dec 2026 16:20:06 +0000 (UTC)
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
Subject: Re: [PATCH iproute2 v2 1/2] ip xfrm: drop dead buffer size comment
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179735160490.523468.10770619829802410586.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 16:20:04 +0000
References: <20261213192029.1501441-1-stephen@networkplumber.org>
In-Reply-To: <20261213192029.1501441-1-stephen@networkplumber.org>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org

Hello:

This series was applied to iproute2/iproute2.git (main)
by Stephen Hemminger <stephen@networkplumber.org>:

On Sun, 13 Dec 2026 11:19:49 -0800 you wrote:
> Both deleteall buffers carry a commented out copy of an older size
> above the define that is actually used.
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---
>  ip/xfrm_policy.c | 1 -
>  ip/xfrm_state.c  | 1 -
>  2 files changed, 2 deletions(-)

Here is the summary with links:
  - [iproute2,v2,1/2] ip xfrm: drop dead buffer size comment
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=f3e2b35c6d77
  - [iproute2,v2,2/2] ip: do not overflow the flush buffer with an oversized message
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=3744590956f3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


