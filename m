Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184009;
	b=hMEGEpNLTztiCQxoJsHHelZFwwM/1XuCiAwv+KoVRPK1/GL8+d5vYA/5U+JaONowsbEg
	 +plxVMM/BwXJfrjf88VjPq/hLCWW68gI8/VBfoPsbXOvRh9StbuL5yY4bTDSckATvAIUV
	 72YEfQaHfGe1FOBsVJzo3isOWC1+c8+vo2bT7VEEqoEbJD2gRWOku4LVUW3JQM942oUyk
	 DhIrAhmVUwoSST3tjHwCh8QW2K0UIK6FYQ3lwVBhdWHMLke7cKDWbrg1l1FxXM++hvw8v
	 MuNjCGAUL6jKH5h8B5r25I3Z3AnfngGqxP65gbgeX2egTxtxF8YuIwouAp3FGHUiTeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184009;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=RoubOOEOFwffaOJe3wiTAl/jvz2DwMKF9Tgb4cOHFPo=;
	b=vceZpW2XfFTfAce0HRWVLT3fN7uYoOsT4gaKNe1rkoYjiiQZgDStlQQFzGkAo3l+Ho0J
	 9HCmG2VzEbQYaqdArhpp5rSZN344igsa1BWRsEnB2E4LXIYTCzuMz+tge4Dkri+VKWz6D
	 gkK9TslYpFzTVwjEJ0VfX8dj/wimfJnwly/duuALxPErVD0fHNg7s7KFC1Z/scbbfgEVW
	 bZ/0d5G9Uqgo03h7n1JSIgiZexq/MJajIR1WY+VSv0W8CiKlhUiqp1tW4pTDCElLKJ0Gq
	 iRZCYuDKVcnlh22nGyLh1N5G8Db4hPbYXCYGXti07KfJCzi2+MgCNM8qv2wnT9FmTwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ku/ZLh8t";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA04606A333
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 04:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ku/ZLh8t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 047941F00893;
	Wed,  2 Dec 2026 04:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796184009;
	bh=RoubOOEOFwffaOJe3wiTAl/jvz2DwMKF9Tgb4cOHFPo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Ku/ZLh8tsPaZQL664XZog8+JjEHWUk9SZJ5uRxgpvobADVj7tn0NoN+wVw7sEpfiG
	 6aHVg8pHtrQj+NPPifgqqeqE8CAvymLzFEvaYvzazhn6n34ueAqHm8kZ1/wbh+3/y3
	 C6UBWY1uqHZ401TO0K4xotcJRnFLkP3tb6cuLD4I3mpSk3+mB8Q4/+9Cix9wa2V51V
	 12VRNwpi9vGw8xKtk2CnrruU+1tZGqaofOTXB1r/1DkpWhZ+EQAlRGBcH84sjGhBGS
	 HivbZGMJAbyGlorshyuuV4r5vXkM6opAlFzIQ63z85acqRPR1UTHlGD23UOdCd+zLt
	 DNbT9j40X2U9w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB8D6380821E;
	Wed,  2 Dec 2026 04:00:08 +0000 (UTC)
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
Subject: Re: [PATCH] net: marvell: prestera: Add fini function under label
 err_fdb_init
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179618400747.1171047.14754865936806884184.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 04:00:07 +0000
References: <20261126112825.3957800-1-fuwh1120@163.com>
In-Reply-To: <20261126112825.3957800-1-fuwh1120@163.com>
To: Wanhui Fu <fuwh1120@163.com>
Cc: enachman@marvell.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, serhiy.pshyk@plvision.eu,
 taras.chornyi@plvision.eu, serhiy.boiko@plvision.eu,
 vadym.kochan@plvision.eu, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 26 Nov 2026 19:28:25 +0800 you wrote:
> prestera_switchdev_handler_fini() is missed under label
> err_fdb_init. Add it to complete the error handling.
> 
> Fixes: e1189d9a5fbe ("net: marvell: prestera: Add Switchdev driver implementation")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> ---
>  drivers/net/ethernet/marvell/prestera/prestera_switchdev.c | 1 +
>  1 file changed, 1 insertion(+)

Here is the summary with links:
  - net: marvell: prestera: Add fini function under label err_fdb_init
    https://git.kernel.org/netdev/net-next/c/0a837a30e55b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


