Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475209;
	b=wvyvAnKDFyVWdpsYx91TObMRNHOnKHLXvmyEJ2TlTPoFo+2nNMBATA8nfyJatltGR29g
	 dztVsJmZF4AaxyIuFQBe7p9eK4ntECj/wHVsRQ6G70ICvSsgqd6umaHBtKSXe3Lwn0/+7
	 h1IHYLYwjZN8Oqjx0spHB50XqK+APRKLpETaS0UYpb3lzF9xedQljmRVDVfQ95yAtNctB
	 +LJXJpm39BUeqr5M0igqs8a0KHgHs/lCPwZsp7cJ45g7DADU3itcv01d27ZsV10NA1Pvj
	 yEKc7gIYeJ6G5fUmSV/KrJ8ghy1F/BR2jMXD3mzhN+PsKxQaLf02qy/Tmm1aW8tWkUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475209;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=3v+/Hmu6qT38s3rzzHSj11sh+yD0i6kp5X42qF27c50=;
	b=23NDfEiKKcZFEpnI+vEymW7EEgaqp0blO0J1WgNCbIp9xX0C8VWD5NcfsRr6Mb3CrTRa
	 iEQe/t/3PdF9F8BByuCw5/CwQzA9+pvc6s6xnPqukkvgkyKt/N7TmPkDTkbdZ3wd+HZvU
	 iddhCGUj4b8c0xXoLO3hKIm7U7cvYG5SwqQuwEGbthRYplzxMF78+hGjfAVO+eA1N3LGC
	 P+U7/vyNJ8hxe1lCzaN+ZZXg/IcY7U8t8KOnvRQAhpvm/z8tFOerXteKSnWYC5X1pb3xq
	 mP50504rQNI/5LEkosS42ep/OIliuUDy+NK5dIa0H6gxx56iFwbC5vTRLGqygiboueg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxuM5Z7i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D021E606A32E
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 02:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxuM5Z7i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64F201F00936;
	Thu, 17 Dec 2026 02:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797475209;
	bh=3v+/Hmu6qT38s3rzzHSj11sh+yD0i6kp5X42qF27c50=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=MxuM5Z7iLWbdkx0nIsU0bBMIlSNW/nw5BZdvteoUT98eTrmHqIGJqmDrNEj1bA7Kc
	 6reAuxLwawHjA9lPT1uq9cTod7y3JzYtg2OWU4LeS2IjoLibaRkBpmM2oITdb6QT0Z
	 7hqlglj8FIsyr/ObATc+kqzUMJ5jNffm/jWaT1v8TvEA+OqEcPQAcgEeOXlOyvBa/d
	 F47kTMFT4RdzW5ve9cogMYJWAWWRPeE/R9yPgyPz7Ky/mRPij150frg2WDiWQbxylY
	 3itpZcpNr1YIh6XsjXdohZeBFpI4NjL8Z29kM6jn3sAI5nSOgP9bWlrHdWJnlWDA0b
	 2KKCekeFNPQ1A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 599C63808236;
	Thu, 17 Dec 2026 02:40:09 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net/sched: protect indev name lookup with RCU
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179747520789.2072046.18360597111233615938.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 02:40:07 +0000
References: <20261210-sched-flower-indev-v2c-v2-1-8ca0f8d95d1d@certik.com>
In-Reply-To: <20261210-sched-flower-indev-v2c-v2-1-8ca0f8d95d1d@certik.com>
To: Dickson Wu <dickson.wu@certik.com>
Cc: netdev@vger.kernel.org, jhs@mojatatu.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, vladbu@mellanox.com, sbrivio@redhat.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 09 Dec 2026 14:13:33 +0000 you wrote:
> From: Dickson Wu <dickson.wu@certik.com>
> 
> Flower filter changes can run without RTNL. tcf_change_indev() calls
> __dev_get_by_name(), which walks the netdevice name hash without RCU.
> Concurrent alternate-name removal can free a hash node while the lookup
> still follows it. An unprivileged user can trigger this from a user and
> network namespace and crash the kernel with a general protection fault.
> 
> [...]

Here is the summary with links:
  - [net,v2] net/sched: protect indev name lookup with RCU
    https://git.kernel.org/netdev/net/c/8781069abd89

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


