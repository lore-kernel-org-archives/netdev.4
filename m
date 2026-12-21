Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895811;
	b=1i8dm1qiLXXPXincaxF27cDS+MQD6xAtF9fbbhVx4fbxIB5RolekbRvPKg4U/v3klvJi
	 WvTxGJ44p3a8vSgW6XCak7HCUWbkYBoYMMWY5p3NV3ZKsXXcqPCFdfekU2H1Uf1hdzf+x
	 ZwLbYO5DVpg0jKFc7qBTPUEoR8abr7QX2EkcPRPcpbSJpDtE6rj/BqzNCU9ADnJEN5Cvr
	 oPCkP48CIFskzURq7uTTPGWsCo/A3rt5ny9PjpCVulaz0y+7CI4w6mNT/sJKrQVeVigy7
	 L/fPVPOfqDSGS4WAusjKa7gIzA1oq6fYNSQ25sUGi0p7W0fhVn+cGQKIBNE7yJ2ZKew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895811;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=JhQMByKoIhOBFSA0CtxMOGY+Blmg4I54ZnzOspxs4U8=;
	b=SCmpk/DIkrZgpd/bTAU2X0V58tcbCwglo23oozxRvVsuQzfIqMZchLV9Q7hrlW9CI+9U
	 NhTdbpx0SKKgNc2sgwvJWC052XLYCK/RprOlCDN0RLoWOWcd5kbNpB53b1BKzRmtz08Ju
	 +6nxWvKP4KI+OPPOJAlnKLuwFoLR3blBqGDQZA/msq3D0QcDAaB6OkTmUUxFRhjQc/EC2
	 u98ukaC4teHYRYVH3vJbuHVms9jzHxuKW6a4kCNJs2CJgxUnezLX3FkqaQCQPkjjEuauW
	 OClWjrN/o1oq4+3Y8Z0z66kVCooq0GhcoGAPGcGnKWuoU75+gZsmmi08DLajYOzdDvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDSsJT45;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28773606A686
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 23:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDSsJT45
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04F621F000D9;
	Mon, 21 Dec 2026 23:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797895811;
	bh=JhQMByKoIhOBFSA0CtxMOGY+Blmg4I54ZnzOspxs4U8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=dDSsJT45JIRSiTuMADy6xY0zeS0INsa+48vQePZopRmE+g7B0YILY7LBPSl7gEAPa
	 XsnGyH/FkU+NaYFaAuLCINQfyjBsZ9znwHYI52Ympn8vPQ1ZdfImohEtIGG+paI2YA
	 8jFwfLLpV/lfvhpn8za/fJnMj0DvnxOIM32JEz6+dpRZ0Ta6Fq7EP0VlmO0M1yDl8R
	 EX6Ay2++w405REZAvMSZgLttEH7zHIcEg213oj85Tuk/fgh1axXWR3yAkq4QjZU2Ze
	 zpTujsg6LIYHjZvVG4XPW7wgb6aSbiw0WOEBGvQYV96oe+wU1VDE6ht7blXfPDajW+
	 4jF4tifiNP6iQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C7C3808236;
	Mon, 21 Dec 2026 23:30:10 +0000 (UTC)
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
Subject: Re: [PATCH iproute2 0/7] man page and options cleanup
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179789580949.458298.1126272461262691646.git-patchwork-notify@kernel.org>
Date: Mon, 21 Dec 2026 23:30:09 +0000
References: <20261221201021.409664-1-stephen@networkplumber.org>
In-Reply-To: <20261221201021.409664-1-stephen@networkplumber.org>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org

Hello:

This series was applied to iproute2/iproute2.git (main)
by Stephen Hemminger <stephen@networkplumber.org>:

On Mon, 21 Dec 2026 12:09:13 -0800 you wrote:
> Small series of patches to fix man pages.
> Found by doing make check on man pages followed by AI scans.
> 
> Stephen Hemminger (7):
>   man: tc-flower.8: drop stray .TP before NOTES
>   man: tipc-socket.8: drop stray .TP before .SS headings
>   man: tc.8: correct the OPTIONS synopsis
>   tc: correct the options listed in usage
>   man: tc.8: document -Version and -help
>   ip: correct the options listed in usage
>   man: ip.8: sync the synopsis with the parser
> 
> [...]

Here is the summary with links:
  - [iproute2,1/7] man: tc-flower.8: drop stray .TP before NOTES
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=6cce02cb5b25
  - [iproute2,2/7] man: tipc-socket.8: drop stray .TP before .SS headings
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=e2a943e9dadb
  - [iproute2,3/7] man: tc.8: correct the OPTIONS synopsis
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=aeaff6c2398b
  - [iproute2,4/7] tc: correct the options listed in usage
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=ed446d114b8a
  - [iproute2,5/7] man: tc.8: document -Version and -help
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=03ebac7675c1
  - [iproute2,6/7] ip: correct the options listed in usage
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=a79e845d18cb
  - [iproute2,7/7] man: ip.8: sync the synopsis with the parser
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=22b558a9fb08

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


