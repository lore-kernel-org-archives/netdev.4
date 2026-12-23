Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984007;
	b=nJ9gDtrrtekyuI2G+lR1Jz+kysNNasE91aa13SbHKntSv+THLlO1cMfCIEAErQUyBth+
	 HniUHZ5+3argQTn0zwknzXRzksET442MINy3Ib5PjovQuSAnFXuwR4v3pIliYqOqx7oR2
	 r9RhJcvRiMNSdy45QNjkHPEVtupEQi+GwHxuPtygvEDtA74IR7VDopFht8USB60/X4ljO
	 M3npOOz761xbfJXvxQPE3+vux9gp2ZkHMODee899INwjwv8hFTwNWqJ3iEkVVYZBYj663
	 /B3NdOsUtAdFRsfkk7hM/FbCXlSRXJLmxVWpjKfpnB9JacvM/zQjBywD02d44L/g/mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984007;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=DVGby3zJsyq6FfegogYBphyOAd2OZsWE6W8gActaDh8=;
	b=G3TsER+wy74W6MWpDjcgSO2J9YT4Jqxo0Jh1YbsWycL4BsioSHTEOpVoujwpGA4s+Ht8
	 epa0EUDgXnhsa3V6JuGUYQb3octAN9iIre+aIwfks27Z6VxPBcZlVFf5uhXlQYYIzC6QM
	 36v1LbLqbODyHJZGdyrtmHcSERLb7OwsN4mFXGw59bYHztHMvcvGtcIpuWp6rb4gseHxV
	 SyFeVaStdE2pGSdpYhz01EQKlC+FAofdDSLj/4PDrATY4jqOOh/qPlmJ3OvkONZASELUJ
	 Ush/PssUvakXA/gB+L9LEeizqYoUZ1wE+AXJPz8FpUgCRkxvsRuK3CxocWXAPsVAefg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bn7Uxdcj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6455606A33C;
	Wed, 23 Dec 2026 00:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bn7Uxdcj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 475B71F000D9;
	Wed, 23 Dec 2026 00:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797984007;
	bh=DVGby3zJsyq6FfegogYBphyOAd2OZsWE6W8gActaDh8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bn7UxdcjcTVFitFUTIpZ/zi9x36BOv+9FsLpTRsp6iTF1ZH6JbWp0KkKzPo81RCy6
	 lN+0sucT7ApItzP8J+Pq3VySjEvnhXJ4q6GktAA7A99TYatVRfZj62cniUuvV/qPaK
	 S/LxU9m33wf5jc0M+f/gXhz2BcT7XCdHsJBTb8k+aW4tcT9EQC4IBCq9eSPALXw0qh
	 lkBwZdRmke6pYXaR/d3Kc3eB3bkZKc5mkoBn1C8BV4nZniuwVXzUqZkCpuTgpJhLzC
	 jTh1uTpCOQ6xsV4k2UIIVCgc60c+2X1LdQwgHVHFif3+GXA5BiAJb7j3mtc9KygrGm
	 GNcJJJlzVVg2Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32ACF3808236;
	Wed, 23 Dec 2026 00:00:07 +0000 (UTC)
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
Subject: Re: [PATCH net v2] docs: networking: ethtool: Fix the C33 PSE
 substate
 list
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798400576.1355307.12558121205583076993.git-patchwork-notify@kernel.org>
Date: Wed, 23 Dec 2026 00:00:05 +0000
References: <20261219100114.532-1-carsonwhite060@gmail.com>
In-Reply-To: <20261219100114.532-1-carsonwhite060@gmail.com>
To: Carson White <carsonwhite060@gmail.com>
Cc: netdev@vger.kernel.org, andrew@lunn.ch, kuba@kernel.org,
 willemb@google.com, kory.maincent@bootlin.com, corbet@lwn.net,
 linux-doc@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 19 Dec 2026 19:01:14 +0900 you wrote:
> The kernel-doc directive for ETHTOOL_A_C33_PSE_EXT_SUBSTATE names
> two substate enums that do not exist, class_num_events and
> pd_dll_power_type. It omits mr_mps_valid, so the generated page
> does not document the underload and open connection values.
> 
> List the eight substate enums in header order and remove the repeated
> introduction. Leave the PD_DLL_POWER_TYPE state unchanged.
> 
> [...]

Here is the summary with links:
  - [net,v2] docs: networking: ethtool: Fix the C33 PSE substate list
    https://git.kernel.org/netdev/net/c/5a448d46a7cc

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


