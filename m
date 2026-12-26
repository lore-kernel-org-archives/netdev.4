Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798327810;
	b=l/ruEnckBJ8mgvgeIiOywT8+sqfYrVcSB+ewr7J0U50nwKe4wTbLoPEcbo+uC1NDQZ5+
	 dA7e2V0gAztjiv2B9+NwCCbWjxiDeknu0YKF4EXvLGfNUxOnN4q2RlE265tNGiPXkehy+
	 ttkT2RMMVGfuXboufRJND0rRDzwesmYP6GVvtoVZZkPR2CAzjkiFoIaP/MAC3dws/+zqe
	 cg9Z/Rd1ka/QbUGsSp4KbSZ5QgVIj6wXkgRrxMRqCGoi9aOiIcOtgH2vuZE8jHm+mhpdR
	 EY53BPjusGJXrftZgFT3OE4Nipqz5LSlZpjE5AGzgc7N1odRBZOZVS+InfTKeDBt9bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798327810;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=wP6lmVTWrZDsd/IFydgV7dWIyqvhgrAe2wPBVZIRJvM=;
	b=g0H11h3UDPRbWYN5Fgcd3XFevMuCO/ivQHRuWi7vHLlZ2Zcif+PtOF3E8p1a87hR+DNs
	 Q3PjV8UPO1KdbiZbWVcUxCdcQdFM5ZQK7WJdbpUUGqwAWOOliANxA3o81Fm6m0YJd7SnC
	 Y2l1XZ6S39HG375Gj7U0FDMchwKYtgzQIsVftvQ83OxhUhHFYaJ0tReeG9hGyvdAz+9VA
	 krI4mPTA8vb1N3dKiqAUMDIhCvOgHvjAzVfrlFlLH+4ONWiuNlWWg34AtRyPQYda5XNHu
	 pkwYk6BGMZCHcBDT0MAHcc2gHRYyD7QpbS1NHU3qMuDELydyB9WBoVGIwX57Z5FScgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3yPXKhg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F340C606A31F
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 23:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3yPXKhg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 859E01F000D9;
	Sat, 26 Dec 2026 23:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798327809;
	bh=wP6lmVTWrZDsd/IFydgV7dWIyqvhgrAe2wPBVZIRJvM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=H3yPXKhgL4FdAk/8LOCiCwvbvbG0h5Lvcykk9smoTRZClqFhav0cV+612LP9geiGj
	 iA2ZmaowC2LY2h+TKyfgwFvU07Uk3P9dfSt4X2jg27cMn1sbiZgYTh4Y+5zv3WJ2Yz
	 wH1D03/V+lXyHVQKDuhiykDCbLZUVjFwMquScHC8Zx+5wEPsNbmH+wQVfISq6YvI5N
	 v2OdoSDUPaGXM9q5Pxzte1RAJSfl7w33axqRbGOjK17w2u/BqBVatkazgkXkk0xA+b
	 Z6H5PqwmxwfjUQu03oIFXnxvXyRi8l67fZcE7JCZDBtKAJsiWeph2sJlKpM9bnB6ri
	 xEONPNzr46l2Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79BF8392653D;
	Sat, 26 Dec 2026 23:30:09 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 0/2] ice: fix devlink rate tree teardown from
 DCB/mqprio
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179832780804.1075103.7496373514306983779.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 23:30:08 +0000
References: <20261219043108.70389-1-przemyslaw.kitszel@intel.com>
In-Reply-To: <20261219043108.70389-1-przemyslaw.kitszel@intel.com>
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, anthony.l.nguyen@intel.com, mschmidt@redhat.com,
 edumazet@kernel.org, horms@kernel.org, davem@davemloft.net,
 andrew+netdev@lunn.ch, jacob.e.keller@intel.com, poros@redhat.com

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 19 Dec 2026 05:23:00 +0100 you wrote:
> Two fixes for ice_tear_down_devlink_rate_tree(), the function that DCB
> and mqprio use to drop the devlink rate tree before enabling TCs.
> 
> 1. A use-after-free: the teardown leaves stale rate_node pointers in the
>    Tx scheduler nodes, and a later devlink port add writes to freed memory.
> 2. A possible ABBA deadlock between RTNL (held by the caller) and the PF
>    devlink / VF table locks (taken the other way around by representor
>    attach/detach and probe). The patch only trylocks them and returns
>    -EAGAIN on contention, and skips locking when no tree is exported.
>    This also removes a self-deadlock on the devlink lock when DCB is
>    configured from probe or devlink reload.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/2] ice: clear stale rate_node pointers in ice_tear_down_devlink_rate_tree()
    https://git.kernel.org/netdev/net/c/87e599b26e19
  - [net-next,v2,2/2] ice: don't block on locks in ice_tear_down_devlink_rate_tree()
    https://git.kernel.org/netdev/net/c/4e6860454183

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


