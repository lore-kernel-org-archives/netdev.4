Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793633;
	b=vBuZYJN5XhIk5th4kUnBWwvsCH6ctbmWyV13IX8DRcFVHC4IUCZe8w4vaXan72sUCP38
	 F/2t/IvjycpLkE8uDRBSB2fWrVXvfAZITdL4SNYrf8PhZ0SlLSZ88kkc1xoktI2GuGxE3
	 7WFwJgNX1p59USrye0jjypuT/ITGXuf9modCEd1dPd6vZlJy+Cq2dqCdDjWMF6grbhu8l
	 JgLWyTU71nwSU+rAcsToLHTvdxLfe87YPOcxrDDHygfzEQzgEIMGrtQFTWVsXnlsAq5lJ
	 lnwpAkMQhr6sh227gcifz2byzuzw5r/N/dnatIrvsLlLENOdoGy22JDVmHKUMifMPlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793633;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Rvomdyi+xxpFZUZFyvH8boETUsE2Jmb7LAAgYgxI1Bk=;
	b=i9IH+RnBoCw4F1WOmaOoO3UnZDSUNREomDVM7hpFPJM+wUM0HGYT0AcdNyjkjdtOqUdM
	 RVs4P1ZRyCVWOZeLek5I1GbLC3dGaB97/7K5Pi10Y+YLY5AbQ9r0Ldkt88q300mqX4tVt
	 0blPwRs2De21JKo6RNoxdHD3tgfdq9vlSF/MNzZekscrUYDvDOL3DKu9zko6d5je56pf9
	 75AgYZhQitDCnFlm4ntdHRdTteu2ylBzTIluhdzMCOQPraO2DNKf4/zNG0LiG5ti4QUqI
	 /uV82nLu/kXpyL3/jk+o9HPj/bIHt3ocZTHQ0PugU7qI0Sx+15tHwm9TQUNIeV7MVCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DvGjEFmW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A02F606A320
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 05:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DvGjEFmW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E36BB1F00936;
	Wed,  9 Dec 2026 05:20:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793632;
	bh=Rvomdyi+xxpFZUZFyvH8boETUsE2Jmb7LAAgYgxI1Bk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DvGjEFmW7JWI74Yf9R9WonHwPKuHQOXVZepz1bMcQAauNGDaMXL98JZ8IqAg9P6rr
	 sezJU1lU2sYnMfWDR7ztpLlE25fmaGcZhpaauwoXJgEbyeyk84x8Ax8qgJJ8rALOho
	 uBSQqqi0ufadpYm7Jscq73F4jCW6mRiAS5X++OtKI1A/OslGWWkSrmYIUVVohbyQu0
	 OR+AEfIQux5t9TtNBhIM3M+jm/xnmUgDIwapGT+G3aKOrRBmklm4/WQfdEHYPe3DcE
	 PMWmlVt97hp7nGdcxvlkrNiiz7Kn0Jl+gghsNrjzalVchK4uzcng0qagME+hfPDzCX
	 72BxGtr1t8dWQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3CE23808236;
	Wed,  9 Dec 2026 05:20:32 +0000 (UTC)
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
Subject: Re: [PATCH net] tcp: clamp the u64 delta in tcp_rcv_rtt_measure()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679363139.1636849.13739258279710628689.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:31 +0000
References: <20261203202930.14580-1-mason@kernel.org>
In-Reply-To: <20261203202930.14580-1-mason@kernel.org>
To: Chris Mason <mason@kernel.org>
Cc: edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, josef@bacik.io, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 03 Dec 2026 15:45:36 -0500 you wrote:
> TCP autotuning can leave the receive buffer too small if the sender
> takes more than 71 minutes to fill a receive window.
> 
> tcp_rcv_rtt_measure() uses that time as an RTT sample, but truncates it
> to u32 before tcp_rcv_rtt_update() clamps it:
> 
>     tcp_mstamp - rcv_rtt_est.time = 4295000000 us
>     (u32)4295000000               = 32704 us
>     min(32704, TCP_RTT_MAX_US)    = 32704 us
> 
> [...]

Here is the summary with links:
  - [net] tcp: clamp the u64 delta in tcp_rcv_rtt_measure()
    https://git.kernel.org/netdev/net-next/c/3d7d0b7b0471

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


