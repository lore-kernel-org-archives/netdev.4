Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845805;
	b=quk3RkmYi6Ml3xLcRMvRCepROeWxIOKDsq6iqxe4JA38Bu/Uv6DNQsEBATn4qWqVr5jy
	 RPxjiHrNS18oC0MGH39RuExFUjtFD1nIYR89/oT1C7+tQ3mqqOs3/5STTr/g2flwTDQSX
	 xRj+rUhy4mc/DwL+NpA2/hbYBbTBfS4ebCMNLxHGCKnvVXtLgrc4fSW7BW1wQGD30Zgkl
	 FOC2e6qYH2RTSTmdqiWm+OdpjyT/QW6Im0h+LE8f0vLX13AKQy5tFfF7+MhIvMHQc3fTz
	 wPEZJKRtMXmn47OaJ3g2fm3DL3VNA/kh4Hq74l/yjPZYH3BEwW4rh07yJ8MBmwzyDpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845805;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=kcJyOXo62rqV6XvD/AMLFEML/YTWEd7Ks290yrfJ3C4=;
	b=F0HUdfH2SXRKyafSV/ZTe6ZXIzcoPGnV7R6UI0ZZ+JfMWDAC222kLaIXj7mtg77HlEkC
	 u9HOPmskebgsabTynGU7cp4HNurDAwJ2cPe0hwP54b6Mc4nNyzXnN4suhRTugSudLvkOM
	 sza7wRTxzVFq+i+uBeJews8fd1mwPH3Sv2YnVpCqKwJq15LPtTvy6AGoU6D+sCsnMrQGB
	 +MXdd6ibgr/FmrLpiSmVCS7AbfXwKTSO8f+b2I7TI0ejMFh47DirWDR8zZtWcH6cHbZkS
	 fL15SazspkjlUB6t+9dCmFLsDvkrBA0rGMl4P28ksbky2BPaf9CqsjVT2oCh3RHFfVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcL9Wgjg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A38606A31A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 19:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcL9Wgjg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6651C1F0092B;
	Wed,  9 Dec 2026 19:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845805;
	bh=kcJyOXo62rqV6XvD/AMLFEML/YTWEd7Ks290yrfJ3C4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=LcL9Wgjg562y+wF1onCKyvSgNcJoAMbh2itXnyE1Z+C6uLUdRkZzA9aDn5XpV8R5t
	 XgQhqmH+M3zPqB5jsv6v0jnf0vBzlT1p4rwgn51ntGR3Sjm+IBD7k21xhn+jArdhV1
	 D66gjV58gBp9MamDrkgJb8dGAgWv0y6/PDCtDIwdWBzrjgs/lid1Va4aVNW02EyV/Y
	 SVY+YTsxzQiTbj3UNNTQT6r3Gex3tAmcQ2eWW0nIj395D4U4sLhn/vaFgTvoW2Umzi
	 GOG1RU3tVa6dNGhjGxzAQsr2c7QnDy5NOsyjVS5ya4KkQK2IUq0uKsfoG19nyDrjaF
	 OjB18DBEHkBHA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59CA33809A8A;
	Wed,  9 Dec 2026 19:50:05 +0000 (UTC)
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
Subject: Re: [PATCH iproute2] tc/em_ipt: fix error message to stdout
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179684580416.2594554.6547154577252954328.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 19:50:04 +0000
References: <20261206215944.3469261-1-stephen@networkplumber.org>
In-Reply-To: <20261206215944.3469261-1-stephen@networkplumber.org>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org

Hello:

This patch was applied to iproute2/iproute2.git (main)
by Stephen Hemminger <stephen@networkplumber.org>:

On Sun,  6 Dec 2026 13:59:43 -0800 you wrote:
> Message should be printed to stderr to avoid breaking
> any program reading json from stdout.
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---
>  tc/em_ipt.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Here is the summary with links:
  - [iproute2] tc/em_ipt: fix error message to stdout
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=4674eb8e9b78

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


