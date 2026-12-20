Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777607;
	b=Jn6HWNorULnypu2JPHNxniF89ini9gROdefZ24inpjLesOpvU2ccqHBTcd9HQuYJiMt0
	 FoePShJxMLNCD45441ghPyCOOG14sTfdHq/4b4NooSmeAtbU2iCWR0++E/TfeIeATffsf
	 ndcPdX4oKT6S5QfkDLyfjjqOS58mK7Xn102CRqEgYFphDvg4f4j1FYSCTO/zkTYYqL8/H
	 zWIgEwtU+t+5HtNQXaWxcfG+BsXilGl43BrHnKVBqdA+g3Svbg8eUuXgO0DclFKh5OYD6
	 I8XErLIbsV+fH3PGly5QBZzuRn9r6aY+oFHfBGXCA3raMV5B3wGvotYlJmw0zYNrB/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777607;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=vmK/jDS5rEM2WKQc5BPrwKTZyvkU3PwV2G/uKZf32nM=;
	b=na1YISZVoi8dBzyon8beT12op+7Qs3FY+BYeeNtRP6gjN3GuMvINQ1GkWChX9AFMNemc
	 AwQhZr5ABN4BRaaMBiaX97CuhFK3FRRmE9lt+RfMdpPVvssciAxQ3Prdh2dQDnJgOHHHn
	 hpk5TqaBAvoosdaPHxoAU3Iywm/IfFsluGG3fMb+UuMlMo3sfOxMWOCJ744cqzPooctPm
	 giHuLYxSgnf8vbRrleiIA7YhBzjKfq+Z9i9osHYoN626P+A1QJgYJD7S3sDUu8Zua0Lfq
	 Zpzw375OzCluoYTYLNKZPLYFbZyqKQDfTNFMpTEfJHzEnSG3nkQQcnqHMywcG9cBrZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iN4Vpyxr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7C31606A336
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 14:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iN4Vpyxr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C5661F00AE9;
	Sun, 20 Dec 2026 14:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797777606;
	bh=vmK/jDS5rEM2WKQc5BPrwKTZyvkU3PwV2G/uKZf32nM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=iN4Vpyxrph/ic3r4zbFPY3FpAIxcBP7UXzuVLt89+A2RnOBOvRyG4EIiy6S6q8YsP
	 o5ULKXV0I+EipWlULxO8+c33Sty0a23PPiLVkEeLQbiuJy+cDmR/Hfr/WhIPqHKa9v
	 P2laaqf6OoMiwQPzaMfVzd0Riqpv5Hf3e7GYhmnAa2zPb4QY1o/VeJoY1m8s4h3sru
	 22GQrDZpHe3HgMN/UMOOTHa9w30CI/hrATMkon5qbBje4b3ahsl2BHzP/jpWZMb+3e
	 TLtYKtoT+Ld35YqzCyRikfKCSAm1rXV0OTvsX8RTRMH608QnTPlATyyrNoXrbsLnRi
	 i0dOVvjYtTseg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB783AA93B8;
	Sun, 20 Dec 2026 14:40:06 +0000 (UTC)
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
Subject: Re: [PATCH v2 net-next] MAINTAINERS: Add ENA maintainers mailing list
 and
 drop David Arinzon
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179777760526.2807366.11878053935220716928.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 14:40:05 +0000
References: <20261220122053.1971-1-akiyano@amazon.com>
In-Reply-To: <20261220122053.1971-1-akiyano@amazon.com>
To: Arthur Kiyanovski <akiyano@amazon.com>
Cc: kuba@kernel.org, netdev@vger.kernel.org, edumazet@google.com,
 pabeni@redhat.com, dwmw@amazon.com, zorik@amazon.com, matua@amazon.com,
 saeedb@amazon.com, msw@amazon.com, aliguori@amazon.com, nafea@amazon.com,
 evgenys@amazon.com, netanel@amazon.com, alisaidi@amazon.com, benh@amazon.com,
 darinzon@amazon.com, evostrov@amazon.com, ofirt@amazon.com,
 giladben@amazon.com, ysarna@amazon.com, shaibran@amazon.com,
 ena-linux-upstream-maintainers@amazon.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sun, 20 Dec 2026 12:20:51 +0000 you wrote:
> Add an ENA driver maintainers mailing list alias so patches reach the
> current Amazon ENA Linux developers, not only the named maintainers.
> 
> Drop David Arinzon, who no longer maintains the driver.
> 
> Signed-off-by: Arthur Kiyanovski <akiyano@amazon.com>
> 
> [...]

Here is the summary with links:
  - [v2,net-next] MAINTAINERS: Add ENA maintainers mailing list and drop David Arinzon
    https://git.kernel.org/netdev/net/c/215f5e69d898

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


