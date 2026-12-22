Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981616;
	b=X68dWk8nuqNd7telHQRs0i3AOo/ej/XmwhvuF6WZqVFw4l5OyyDaIcwea7NoaXilSYrG
	 0HU1o23HWF7HNMu7UEKkA5xqm76QpvcMxJ/tAQR7cd4kEWjK3N5wJ0A1tnod1WLFGRGnQ
	 z2+1lte3lswUuuKSjuFP2FPABBYlmYOzW19/ZQjkKAf2urfdKjW12P2pghctIjtatRuKn
	 NW/u6pk0StlZkeVpan7AtP8x/d4OxAPXTP961oyHIQsxVTrCehQlLTVKJN5HPBBlbevsc
	 WCqXr7mznEW3Awe3BjoLLXtPm4wIhW5oZAAfGvR4RULlEBWAVe+7nSIoS1fjxJvsN1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981616;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=0UmRk6AdTT52GOUSBZYC7NX77A/ac4xCc3K9CoT0kwU=;
	b=Mysau7vZJ+SZR/SAaX2P/lfW4447nBlvVH+Wf5a0L/e0xgvQRt0qsYjkpPTa6yIaXxDl
	 vetjI1mgGeiRFt4h+T47qmmkLWtBsyg1E9gORbyoyz7YrICn+yyQ+YRvIuducDfFY6C7j
	 4LLyO2qS3fsTPJxkBYWpgsUyiSIv0Rmula2iRDJssgDVh6PwISRSPnNDpyF4F/x8HRNTU
	 gypBkBSg+3yhzaRznh/6/JBcNLpvEGlQ/JOXPmtr44fMQHtOt2nx45UWrjpOeVQSoj3Vm
	 8joFdcDf5pXHsxMVihW4rem1u/8/eVh+04HVlX+f7sZPxd54y26YaZjMcZgdkzdzeNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I8X/jjZ0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619D0606A338
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 23:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8X/jjZ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F26DE1F000D9;
	Tue, 22 Dec 2026 23:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797981616;
	bh=0UmRk6AdTT52GOUSBZYC7NX77A/ac4xCc3K9CoT0kwU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=I8X/jjZ0e7P5MxsdPnFH7Pf+ByoHEX5iMhLBRAtAlO7+BuEbfVpqK+fO6oGQPyQzz
	 NO9vOy32c+v8jTITgz0R/UN3DYf1c4iGpoNE18waNWlCAE+bdQi8SYhGh5zKLZtKVx
	 S2SqilFNclebPiZFkZ/bgOyRkZxtS1eXgo2wk7Ha4pJGDnjZlo00HkUCKOIz5RTU29
	 PwhFOKGeFRvt4eLfeBcbyIsxOXEF/SBfmYIRRKH+TszJ6uRmP81VzVoS7z3PhUSi18
	 6pqO2wskeOklh0BZZgnulAXBxpI0Y+VwmNlJE+YVxnw95pxMOK91uuv24UfEPVTwYE
	 zIXXNSoyJOQPQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9DC43808236;
	Tue, 22 Dec 2026 23:20:15 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: mvpp2: don't arm stats_work from ethtool
 get_stats on a down port
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798161449.1339459.11930695409581952993.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 23:20:14 +0000
References: <20261216-kbug-l2870-v2-1-6b497121cb77@gmail.com>
In-Reply-To: <20261216-kbug-l2870-v2-1-6b497121cb77@gmail.com>
To: Zijie Zhao <zzjas98@gmail.com>
Cc: marcin.s.wojtas@gmail.com, linux@armlinux.org.uk, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 miquel.raynal@bootlin.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 16 Dec 2026 14:03:30 -0600 you wrote:
> From: Zijie Zhao <zzjas98@gmail.com>
> 
> mvpp2_ethtool_get_stats() goes through mvpp2_gather_hw_statistics(),
> which re-arms the self-rearming stats_work, even when the interface is
> down. Only mvpp2_stop() cancels the work, so it keeps polling the
> counters every second, and removing the device frees the port with the
> work still pending, leading to a use-after-free.
> 
> [...]

Here is the summary with links:
  - [net,v2] net: mvpp2: don't arm stats_work from ethtool get_stats on a down port
    https://git.kernel.org/netdev/net/c/0c64f31787c9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


