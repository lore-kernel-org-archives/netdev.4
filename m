Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312207;
	b=QIB24ukhmQmIm4M/boVJk/eUucb2lqEWjBl2ycDEcBq9umFATY7OxdS2VCOE4OXe7Q+Y
	 3vWE2Cw6/JAMEBPFODymj0B06RJqzSCyAMZosDCI9TasaT//jAi5BVC1MgMVA2zobYeJb
	 +yeWjfqcYtcjthcO8kYDlP02VPHv5cvy6lfg8UBF83TARqeGsYuhxoKtzc3iWTIA5Lsux
	 1h5vXqi47Y7C89G1YdvvcX7JVj1bOhOSCQFmMLD+nZutC1+NeiPZPZ4fydRB4u0GkMO2n
	 8Cq8Y6zSO1VM13DfjLyqvUV1/cYws5wXOAt+13LvDghms4913Ins/I/rNy9ttjQIZSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=tOsgiECvG4WpHV7dr1IlvHq/cwJOvMLEy/I24YCoPEE=;
	b=CsUVJ4WhZnu+53/CCBGxIWNrzZPfGCvfeU+cYdcyZTv+vefUJ9slmDzMq3YjSW2UOp1M
	 mSFczTIARYyo7rB/2LFncO6i2gzD92aVyTB306Qxzo5pMnRwDl0/cjppf+du/s/R9TeWS
	 6b8VTJj54d47DBnHidn/hGMpNzWmPvGHoKGXGdjPQCHW1qPB3ZBcslUufqgZluUBdlQHP
	 5cepxJfA98wccaLrO89jsp4HCXCzteSmbWL/4DBketdshnpExwTcjpnyOX6Ay/2Xh1XxC
	 UcIsQfNiCLzd6ps1g5vXAJA52ff36v/KDK+Tvz4zgl0yikEhygR90ZQKP91/oGHceBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPEUXXeN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943B8606A32D
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 19:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPEUXXeN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48F181F000DC;
	Sat, 26 Dec 2026 19:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798312207;
	bh=tOsgiECvG4WpHV7dr1IlvHq/cwJOvMLEy/I24YCoPEE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hPEUXXeNktddBq+W3o3v6OyC5Ysax6GSSd5nQf2EPz6xqd9jgjtse/Fkf3+VytDBm
	 I/4sseFmxGXJeWAVk6ya9nVfTJYjt97LZaU3n8uDk1P23WT9rF0rVsaIC/PfUNyQLI
	 QrHBAhMPv1NKAcL6QiSq7G62Tw7n9f2ZSBv/m6UNg9P8ryL5UJXh1hStdVkDT0Hwog
	 uV0lQxF/v9Oru3MfOMiVCIzvs6cLNm29OW1ICBQtNT3fTRhccXGwUkcFypEfTs9jf3
	 nUZELK3mAY305V2H8xWG0Idewy3aNQ6OZUxV4p3YIfBuY5tvWlKK5rNGpqi5hRUDWl
	 XLEpn7SWpe+nA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CF5C380044F;
	Sat, 26 Dec 2026 19:10:07 +0000 (UTC)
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
Subject: Re: [PATCH net] tipc: fix use-after-free of the neighbor monitor
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179831220579.1000550.801642307812774453.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 19:10:05 +0000
References: <20261222183307.698638-1-zhangjiayi1014@gmail.com>
In-Reply-To: <20261222183307.698638-1-zhangjiayi1014@gmail.com>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: jmaloy@redhat.com, tung.quang.nguyen@est.tech, kaixuan.li@ntu.edu.sg,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, kai.aizen.dev@gmail.com,
 netdev@vger.kernel.org, tipc-discussion@lists.sourceforge.net

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 22 Dec 2026 18:33:07 +0000 you wrote:
> bearer_disable() calls tipc_mon_delete() under RTNL, which clears
> tn->monitors[bearer_id] and frees the monitor at once. The packet
> receive path uses the same pointer without RTNL:
> 
>   softirq                          bearer_disable()
>   -------                          ----------------
>   tipc_rcv()
>     tipc_node_write_unlock()
>       tipc_mon_peer_up()
>         mon = tipc_monitor()
>                                    tipc_mon_delete()
>                                      monitors[bearer_id] = NULL
>                                      kfree(mon)
>         write_lock_bh(&mon->lock)
> 
> [...]

Here is the summary with links:
  - [net] tipc: fix use-after-free of the neighbor monitor
    https://git.kernel.org/netdev/net/c/692fb3e3077f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


