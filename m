Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640208;
	b=TKtRAUieQbAAmwnRxFD04QM6TT6dsQOWZ/9G+K+VXsa2jlzOxvNOIT1uHOme6J0ZEJ68
	 Hd2zblMOcCRFwVCLD+fUr1cOVaDOS08vkFX7PEJa7JnJIj3S+UK/DelHscDDxLLh7/JiG
	 cYB8tNzTESToOg/SCBtuad1bPXqs3C/hRk5zS7jzoMkGPrXd64jnR/D8cRVy45koq68xR
	 dNAPDibE5HXZYbGoAbDS70RnCsB5eeBJI85OrgMyumLuRKnmal0NAO/oyLdSXOr+SeKfA
	 9qmRqYDXvxnXpxJV2q9T9LOAe4G2eszXblVf8MeqSXUcDTQbpA2GS4MWOCoVeVlZcaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640208;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ikjJp2gDNCRCccF2REN7BTsjiq/JFEoxR4juef9hG6c=;
	b=gWZqL05tFetue3i19eJ5cAnkL/R7Mw00kBFkrUDpQ/A5IIjr+U2bkyzMNMxYKtHEDjX/
	 whAX9Riw6tE2YeRs9DONPv4lnz6FKNWL4MEQRImceTz3Lc9+Tsnqg7UvAG3UAh2fmMllH
	 933/IgquI0aymWI9VzsK+9/IjnaQxkD17BFrCAZ2bASBwpu0nf/a3tJ2p32hAP2lCLWAf
	 7vsNoIcpg5XeGwNdg3Zy7CZCKQUViODNvPJ1Tl84TSXK/Iq+aNOl4Xwvchyt4tyJllQcf
	 8i77B/brnZhsocWeb1Jjmkom1Ifu7H4+K7WOPDlpMDE0x1yAwLPBPAtJcxXur+zZymQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XmjNdWJ3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259FC606A32D
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 00:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XmjNdWJ3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6BF91F000D9;
	Sat, 19 Dec 2026 00:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797640207;
	bh=ikjJp2gDNCRCccF2REN7BTsjiq/JFEoxR4juef9hG6c=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=XmjNdWJ3b2qzE/xXa1qzGsXhoGjJLJmGxgHxIC43UzqhONElE3WOdJBAX+BiZThJ7
	 tiUXgLFIgJKh4heTU4ELiGtiMzvnVQdKSq/e+5P9s8yNvClFzC00iRPZUzdbv2NXMJ
	 o+80YcjjfqbKC4FFdLDJLdIrFYRE5dbGE0Po0zJGNvaadkwd0A96jyRGee59sRWb5N
	 bQuhiM31e/EgtDZQKqAMpG+ih6U5KqBx9GOEK+eD1klh7km48E3pmfk/mXNV2bqTf2
	 mHAbsPsZK2g8alAERQFO1PCbMKj4pNx7gg2gc2shxpgyrMRgrSpZFFwNAeDOYQFoU+
	 gw5uVuiV2zVoA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACC0439301A8;
	Sat, 19 Dec 2026 00:30:07 +0000 (UTC)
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
Subject: Re: [PATCH v4 0/4] net: thunderbolt: Various fixes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179764020625.2056426.3767990070622685252.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 00:30:06 +0000
References: <20261210073029.202930-1-westeri@kernel.org>
In-Reply-To: <20261210073029.202930-1-westeri@kernel.org>
To: westeri@kernel.org <westeri@kernel.org>
Cc: netdev@vger.kernel.org, YehezkelShB@gmail.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, Sanath.S@amd.com, Basavaraj.Natikar@amd.com

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 10 Dec 2026 09:30:25 +0200 you wrote:
> Hi all,
> 
> This series fixes various issues. Tree of them was pointed out by
> Sashiko during code review, one was found during development of those
> fixes.
> 
> The previous versions of the series can be found:
> 
> [...]

Here is the summary with links:
  - [v4,1/4] net: thunderbolt: Fix race condition when the link is torn down
    https://git.kernel.org/netdev/net/c/c5701070bf54
  - [v4,2/4] net: thunderbolt: Stop queueing Rx buffers if allocation fails
    https://git.kernel.org/netdev/net/c/340c625aace7
  - [v4,3/4] net: thunderbolt: Prevent Tx descriptor leak in tbnet_start_xmit()
    https://git.kernel.org/netdev/net/c/895a21400d36
  - [v4,4/4] net: thunderbolt: Free partially completed skb when the link is torn down
    https://git.kernel.org/netdev/net/c/0a45107a1f45

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


