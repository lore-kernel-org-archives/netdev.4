Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393617;
	b=1e8KW7FkEQQG0XOWBNtPLCJgtdJx/Gj0nOozgtEY5YMovGCHSNohiDL4cGTRAu7209Hk
	 ufiX6AHOF2wqd/471OUsxuCf3sTrR4Kz9fXTFVOUJUb+sYP7Ek+/umAyNkKSpd4Jr87vB
	 jPeCySUnLlrTpw1o0Zw4w8WqVZmAYWXhmO9CuaqQ/p/FD2OZFrcY0y0L6I83SKqME2Zi5
	 iRJUcv+So+/82FR+6mm7RKC1xtbg7+2+gVtvkUxMZFmCMXEiztcIMbXOPhDu79TAtnw8q
	 M2gPBT4DvYfCPY6xfApQQ8eoLMKDva+Zs0pbGiLd2cFVm/LylRsRHg3evkX+Sx8nIsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393617;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=nQVFnlSlusQ/vhF9F6LKNWx9pEqpwD8bNcK6OCkc+kc=;
	b=D+KfZQzDetIAfJ/KmEzjQ6mNg5J4MIHzxzxVE/jUlOODtSGF8ypP4G1OtvOrGqv3AKyI
	 F9WArMqv0lETBv6r/oeM/Bd2HYDFxTh7pkZfd7dttwsqD5iYXk+SWPtSoJZ9Y9tYuygje
	 Ru2QRJPdKG8z0dSg23nPBAVwSquwPN9Oy1XF6nerdx5awdMutfM3pMM+u+IWWoAUCr2w6
	 I9y5ZFumf1kDmr1tkvSOGK+keGl2U3ruY687oGMHeOpmVo5RV4nb7px6BGKnkxrsiObW4
	 tljdjNEqGTF1U1UdASAIyPflUiBLEuu0/CvacSMHVfyziaJLuGWB2GWs09HyCIPzt5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nS3vK/de";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB2B606A33E
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 04:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nS3vK/de
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 616491F0156D;
	Wed, 16 Dec 2026 04:00:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797393617;
	bh=nQVFnlSlusQ/vhF9F6LKNWx9pEqpwD8bNcK6OCkc+kc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=nS3vK/deWL3Mvis1CEXbbGK+zuVlWgrk8QAz3r0r/LwPGfnz95wDpMXfP1do7JUUT
	 dmXmRtNGpDDbJkf52nmO8smDhZ8PwaRzg8J0NQt5LMByMMhFFmXgjcxTAjdZ9B02cs
	 BwPhQO2cZNzGj+VxYLcl1TVu1nQpgbxjAOxSYUaXw4W96DDXwdyufsJo8YloRrRYQU
	 EWNFNn7GRAkTmhsIofGHTO1cVbZUsezaq57T6v78T4P0SnE05MTf48Q7gIWrE+F3ZS
	 CACk+UQQhaW/iE4/44sL+kgdXz0gIJywh1IxGaXUEGDSyF0gIc0xZKFizb+4qPSzAY
	 mm8dwji6KTGww==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A65392ED48;
	Wed, 16 Dec 2026 04:00:17 +0000 (UTC)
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
Subject: Re: [PATCH net] octeontx2-af: cn20k: fix X2 rule in X4 slot matching
 all
 traffic
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179739361589.846116.16549187751160355778.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 04:00:15 +0000
References: <20261210031941.1808953-1-rkannoth@marvell.com>
In-Reply-To: <20261210031941.1808953-1-rkannoth@marvell.com>
To: Ratheesh Kannoth <rkannoth@marvell.com>
Cc: kuba@kernel.org, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 sgoutham@marvell.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 10 Dec 2026 08:49:41 +0530 you wrote:
> In dynamic profile, ntuple slots are X4 but an X2-sized rule is written
> into them with the key type ignored. This was applied to both banks, so
> bank 1 (KW4-KW7, all wildcard) could match on its own and steer every
> RX packet to the rule's action, ignoring channel and VLAN.
> 
> Ignore the key type only in bank 0 and keep the X4 key type in
> bank 1.
> 
> [...]

Here is the summary with links:
  - [net] octeontx2-af: cn20k: fix X2 rule in X4 slot matching all traffic
    https://git.kernel.org/netdev/net/c/888dd019ce95

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


