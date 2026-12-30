Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659013;
	b=jHMjqSBS6CGogIwpaFWPYk5mLvAdRwxl6bZ3/3M8/3H6gyGIG6YFuyWOyd/1rR1iTCvi
	 CgvoHYrIOhTptsVn44PDWlDxJioZkQG04QuvKfNlqeSMEA34ecCDtHRXyCA8Ty2DEjl2p
	 u6bsd5QCN55V41w4XE4C70B49mWB5HBHjTegqfOjdwucWukMXjgx3VT8DWu2ItZNTHv72
	 2/Md1JmoKZs0qj/t0GOMxPr0R1Dc3Yqu7Rm6pi6zQpqtjRthLuRForsNWdO7shzEoUTHR
	 NUXstIxSejn+NG9Lc7mA6/lcazmGSY6tmYzF20pe07D2u8ERjmaoPeI634KKnCFu3FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659013;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=d3fmP/nh27OCzs4SbqWTH8UcBpy0OVlGp63OUm8a1AM=;
	b=X6+N1ToJFYMcxTA2+zST+b2H6nmwDGLN+6x0oY4rkZzFE7KhTPleOkh2k+j5gDs75goI
	 8lWvSRujPXQW0OjVOfP/MJA5olkMuvyOisfSovl2+lq7eCfit9ma0nF0NUoxkjIwgSz8f
	 9Z5Pkb6Y8cKDDUs2X/cpNTiKTYo0Ul49iZCL360bWP81eTK1oqpEaVJd0SH4EQevniBOH
	 xOnye0jA60edW2RvZUHRu5fpBhR/iHHmeG82Qy7vhfITGieXKFJwWnpi+rFSbyEk7TPLw
	 7IsX0OBpQwfOuGJfK94Dc5f/I5PqaRhx1VW9jQgwMxviOCyxuqiEwWIBkuBVKteqkGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="D/H+FS6T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3568606A690;
	Wed, 30 Dec 2026 19:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D/H+FS6T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 445451F00934;
	Wed, 30 Dec 2026 19:30:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659013;
	bh=d3fmP/nh27OCzs4SbqWTH8UcBpy0OVlGp63OUm8a1AM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=D/H+FS6T5rE7SH4Yc4tdUFJsmLmcG9agLIYVbiLa6WNM2QqNODT75/O7/wOr9CeyC
	 j05sZVaSSX1bt007VePaRzyY0fwc4RD55L8KF+rW7l/t64oxtgDVLYeZd4UiWmirN/
	 emtXgxnin/LTSI10f/lLA3dS8fuE88Z/RNlgWsOkK3r1Q1Cei2hm6788RYh93RKk4a
	 s8E8Jz58MzLejR1DoDCOewZZAmBVyyb4Onu1ag+SotEjCSVLsRAyg+p4k9E508DM9h
	 f9cGqSaleg+cdLqbIssDrJR9xQfGG8emaA81znFRjM1UQAdtl1L0+8eERhFDKdkbaL
	 8mK2rJEkO2OPw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D077380820F;
	Wed, 30 Dec 2026 19:30:13 +0000 (UTC)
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
Subject: Re: [PATCH net] docs: tls: fix name of the TlsRxDeviceResync
 statistic
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865901178.3646847.8739735313105837663.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 19:30:11 +0000
References: <20261228123827.2248746-1-bohdaq@gmail.com>
In-Reply-To: <20261228123827.2248746-1-bohdaq@gmail.com>
To: Bohdan Tsap <bohdaq@gmail.com>
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org,
 sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, horms@kernel.org, corbet@lwn.net,
 linux-doc@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 28 Dec 2026 13:38:27 +0100 you wrote:
> The counter is exported in /proc/net/tls_stat as TlsRxDeviceResync,
> but the documentation calls it TlsDeviceRxResync. Use the real name so
> that grepping the statistics file for the documented name works.
> 
> Fixes: a4d26fdbc2a5 ("net/tls: add TlsDeviceRxResync statistic")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Bohdan Tsap <bohdaq@gmail.com>
> 
> [...]

Here is the summary with links:
  - [net] docs: tls: fix name of the TlsRxDeviceResync statistic
    https://git.kernel.org/netdev/net/c/8da61ad81761

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


