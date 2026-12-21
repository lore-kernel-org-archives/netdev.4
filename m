Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895809;
	b=WIanEH8nF4FFMAhEMH83vSJPXspWpmY9LFawmpM/x9CRnSJdIVUCHCSr2qCUEyyzGVjs
	 gYnAcLLV6J87NhsLln83J6uqouqID770yHiXZBrpUJab1PwlrF3mxJWkNJLZCKrnS2+CI
	 toOHtztyFOdsHCLdvx2D6lXZ2v+nmfmIACBIlgqP/WznAFXgn7tDA5kktskqjfsiMHZ0Y
	 7zTsBPIPoCiOH+jWUA7BE3+3KtkiYdNaiqrzYRh01j3RbiFGr98MzJlbQ2O/gOD1Z+ggw
	 6lDS+GVVBcSsDrUtYqJ+sV++RmINUOOHP6oj3cq1mIVnCgpjxClrhYu01RzNFKUNgrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895809;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=jZJ6V6f5YFQTjn6zZO+lqi/8oFS1H4RtKgeS069VAF8=;
	b=ERO8YASoIQwAv/wxGyn12HeL2ds8Po6hUWe2xjQMoQK+zkXixSEJXrypkkmy3Ly0WPdl
	 hj5Iuq6At14rC3bzKecocO++r+XkEwUSpx1JwCBQSHmUpbdauj4BdybfGN5i7YDD6l33B
	 QOOZbV1cv4Hp4G/x0PbdEOdqvOvYYEbBYHs5Zu7KM6y8IjCNozX0Jl84CDmaoz3W4DWQL
	 AMf06tmuzhURD79jaB53WvgikOTFR/Yoi5Z98HrMF2mibwoaq15gyC9Y03N2Q0zFaGhhO
	 lng482N9w9aBSZyL1bfU66RlC30qV6SrPGtUJHon5lAwx6mWgSjmqGPD76Ik8jvt9Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ox3sI1Zv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C272606A336
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 23:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ox3sI1Zv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 785A91F000D9;
	Mon, 21 Dec 2026 23:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797895809;
	bh=jZJ6V6f5YFQTjn6zZO+lqi/8oFS1H4RtKgeS069VAF8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Ox3sI1ZvMPoIF9+XLbf9IgbxJGfFdRzB38Oo95S1kmWIHjRsbOeVXr4VVssIcdqzS
	 qAN+J6jEZFUtttq+SMO6dX9ltYgpFpORLssT8ANK1l1gfXdoREWxEXgtWZYEB3izy0
	 jt9z6dWlLMsCZZVFG6kFqb1kCo7VNEGFyEFQI8hni9v6vh3xhHbElwvR/BHbr+csUU
	 GNQK/Ywq9qYn6TM7UH2xtBkr1MvoR1/8xk/+fFtBYXYXc/HhPAfIQD5ZoIBlx3rkzS
	 hMBPHfSlE1Py2/iEZO5Ehlz9hMBc1Lnf5XD14/56V96acNlvp1GY9JdmH0fg76wTZp
	 rE9UQYK82fGAg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FBE03808236;
	Mon, 21 Dec 2026 23:30:09 +0000 (UTC)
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
Subject: Re: [PATCH iproute2 0/9] tc: small fixes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179789580825.458298.5309725025407112554.git-patchwork-notify@kernel.org>
Date: Mon, 21 Dec 2026 23:30:08 +0000
References: <20261215200559.1930298-1-dave.seddon.ca@gmail.com>
In-Reply-To: <20261215200559.1930298-1-dave.seddon.ca@gmail.com>
To: Dave Seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, stephen@networkplumber.org,
 jhs@mojatatu.com

Hello:

This series was applied to iproute2/iproute2.git (main)
by Stephen Hemminger <stephen@networkplumber.org>:

On Tue, 15 Dec 2026 12:05:49 -0800 you wrote:
> Thanks for the reviews Stephen and Hangbin.
> 
> Here's another batch of these minor improvements, this time targeting
> iproute2.
> 
> Nine small corrections to tc. Each was seen with plain commands, which
> are in the commit messages. No patch depends on another, so any of them
> can be dropped.
> 
> [...]

Here is the summary with links:
  - [iproute2,1/9] tc: ematch: accept a match that ends the command line
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=e13b7e167e90
  - [iproute2,2/9] tc: filter: do not ask for a parent in get on a block
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=4135f6d88771
  - [iproute2,3/9] tc: flower: print the whole pfcp seid in JSON
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=e0880ed44302
  - [iproute2,4/9] tc: actions: stop after a failed get or delete
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=98ee94b62dd4
  - [iproute2,5/9] tc: police: say why rate with avrate is refused
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=4645bdcc89cc
  - [iproute2,6/9] tc: tbf: compute the burst time from the 64-bit rate
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=528511046a2f
  - [iproute2,7/9] tc: red: send max_P 0xffffffff for a probability of 1
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=bf46e796fc9c
  - [iproute2,8/9] tc: filter: refuse a pref above 65535 in show
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=66543397045e
  - [iproute2,9/9] tc: refuse a handle that is not a number for basic, cgroup and matchall
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=c24fdfd4e312

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


