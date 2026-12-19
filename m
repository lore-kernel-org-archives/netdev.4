Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711008;
	b=WMnW3fOMtOini0jvm1S7D+HLPQwBjhLEXWQKgugDUdK2Te8KcZgwbUz1kigWisZBVdEp
	 5D2Mg3lOLRKQSvcUjO6HWFxxA6H76Ebdv49Ik6OhF/oQFnVsnNOXVP12zAEmFBAFNVFfz
	 SrK1/s/ZoqIdtAGTaTY2dEkJcAWntSVfCBYt720nsc2HcPFYo4a9UGpNyVkWZbEIPHCPK
	 KcQ0ZIJpNaNSOe9nABK0RAgkGNWKz/6vYDo8B+JnnP2/oBLNk5mQZ5SivO04s4brMCGha
	 LXerQreWgTojMtBzHCnAOK5PLIR5u6DLhLrk9mo1nNMbBeowZRA6VrEVLsoRu5ZrD3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=8/K+URN+tkZshfUAdZtIDl++jvw54EEg/B0almKgB0U=;
	b=TYucoiSLnWaDg3NjUE4J6K034F4F+dCYmyPuyblNEfSpTRqk9IljEOTUKPILyguwuIoZ
	 Jk67qkJhbLnMlXKZDniWwkabLTsRmyhGoamn5p5I52LfaiZsjloXq/ZIVWqLGH4oMxtdv
	 ZnCFIekPrKI0GwB9NBxfC7WOmKOEwTiM7JJtCz4qYrb9kRV+JbAA0TMfKC1uknb19Eu5U
	 11aDxqgNCj8w7ZzQdeHxfkff/zgzM2oCRPER6bfcPXrJ+YKvrblv4gKlPFS0oYN+UUY2R
	 XMJRPprzX9zA2qCiQP5O8OZ7HIDDivY9DsBunf5dZCvHw/ECVabBJsAgEhcG/GSJOvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A5SbvFNV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64CF1606A33F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 20:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A5SbvFNV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F37CD1F000D9;
	Sat, 19 Dec 2026 20:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797711008;
	bh=8/K+URN+tkZshfUAdZtIDl++jvw54EEg/B0almKgB0U=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=A5SbvFNVu2Rq73s6gaj3rlNJuqSbrkCcQo4GBXvC+RmlbtJkBCp0ZDCvEQBsCzn77
	 JvzOmrrZne7LUkLcwVLX+iWIB1Qp1COhlECbU3KkJPgfKWilsuXIt14OyRVIcg5jZZ
	 M/q4eeVOL8/ad/3RtShiYGB5PKlTM9Iv8a9/xzDtHj9eLedw6Y51bCAyEc1mTona0J
	 1ORUSTr/aZy6ScdAiXTtZOzg1IQdqldGdyKpkrP5UXFkZnbwvP20jR6LGLaNufkmtO
	 EPmvrGxvwnmCPUjfCqcOYb+PD1/K/8sZEMAatLtyJTrP7sOh92oT2JZZ0rpJx6nVLI
	 nJJnWYTu0xubA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D3939D0C9C;
	Sat, 19 Dec 2026 20:10:07 +0000 (UTC)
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
Subject: Re: [PATCH net] xen-netback: set SKBFL_SHARED_FRAG in
 xenvif_skb_zerocopy_prepare()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179771100649.2458928.17162698440835392789.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 20:10:06 +0000
References: <20261211155652.4156412-1-pointerliu@126.com>
In-Reply-To: <20261211155652.4156412-1-pointerliu@126.com>
To: Zizhen Liu <pointerliu@126.com>
Cc: wei.liu@kernel.org, paul@xen.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 jonathan.lemon@gmail.com, xen-devel@lists.xenproject.org,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 11 Dec 2026 23:56:52 +0800 you wrote:
> xenvif_skb_zerocopy_prepare() currently sets only SKBFL_ZEROCOPY_ENABLE
> in skb_shinfo(skb)->flags, omitting SKBFL_SHARED_FRAG (unlike every
> other zerocopy producer in the kernel which sets SKBFL_ZEROCOPY_FRAG).
> 
> Netback TX fragments are grant-mapped DomU pages that remain writable by
> the guest while in flight in Dom0. Because skb_has_shared_frag(skb)
> returns false, software checksum paths such as skb_checksum_help() and
> skb_crc32c_csum_help() skip linearizing the skb before computing the L4
> checksum over guest-mutable pages, allowing concurrent guest mutations
> to produce frames with mismatched checksums on egress.
> 
> [...]

Here is the summary with links:
  - [net] xen-netback: set SKBFL_SHARED_FRAG in xenvif_skb_zerocopy_prepare()
    https://git.kernel.org/netdev/net/c/f9586e5537ad

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


