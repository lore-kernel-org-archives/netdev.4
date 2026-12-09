Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793613;
	b=zEpcW3TgRCtFd2EqWo8p1oJm1JbUZS62YKqBlv5UnByPjDOKUKyj4MpW0kkEnIQ4dEwx
	 wWIl6hBadhuzuPjsJIvDzFuJrEHrS/hJO9L5/XDd/VOxOnXOUjsqrCsAJscRLfiACaODU
	 6m3RVWVHym6bxVMQmNZHUv1l4a3iFbLZndRqr3s5fFMh8EmG7Gn/i0QkTrk/ufcKoS57J
	 UVFv8JHxMsaCy+xVkmBACj/vxBBT3stDBMhA/QZQIeehWU8MwC5tq7eX1ehSN9Lfx5VIV
	 08z1oQ3Pr0ZD6ukk1GQQMO3AZciPqLayLUrVxvAzFTbY683U7J3FLzr7wse9z85c6og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793613;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=NLIGIsutVrcAZ3V8+GgIZVpdMna/4ExTjI6ZPpFoGYo=;
	b=fu6uZutDy4ubCOJyQD4jGlDHx/HEQY27pFags/BjX/DYh4BZprDEA1eQ+8GXOHGD2l0N
	 twX11FXZce3VzGCiLGiWT1TFCTU6M2RKf60ayiRA95aWCr4UDdRxz+12whF+ugssRz1Z1
	 dZhXeaX1ozaqBFULmOzIdKsdLY6gy3BkwNLk6ZXkcU21HHoTbjqMwXaCk5Rhz654TusZV
	 ml7XSQiFIThAJm298mPEmvxVBHUxWsxxQqTt+xUFxivFwp+9+h3L51Mr1cajHgktd45O8
	 y/AXxk6D3qoY79u+BHxO6eguu8yr23Qr51YR3HMPw6qFlOzMv3LTKSrPnsJQEU1sYzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Te+Ps5R9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F637606A696
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 05:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Te+Ps5R9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63C181F0092B;
	Wed,  9 Dec 2026 05:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793613;
	bh=NLIGIsutVrcAZ3V8+GgIZVpdMna/4ExTjI6ZPpFoGYo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Te+Ps5R9pnKBVmmKzqXbOxoipXsNeX/szMnUDaPooS0DuqDUXx2Qu1ciG9zoKZs32
	 rWzmscu8LONLVF1xxnsXq+G0+Q94Svz3rIhfCZlTW/04L1BTfB8Tm/Uf5VvV2Oq3Fn
	 nLDQgI16J7wtG26bQpQUx2kxMiPBsDHuwQvxkFCOUksgh9cMKz6Tevyu2O7ZYDSX6n
	 gvUOYWTsQtS2VEuIqkANxiJN0iQU/ZdsGZsK5QMoIM5LZZS95nUsZXDqdiVbUFaXzc
	 uVjzelbbwMR7u9ZLKk1+06r6klORts3KJU48XQeOEua8n/2+kzpF+/hPl21lDCyQDC
	 gqyQGy0PGN9gA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59BFD3808236;
	Wed,  9 Dec 2026 05:20:13 +0000 (UTC)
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
Subject: Re: [PATCH,net,v2] ice: Fix uninitialized ndlist in ice_lag_rebuild()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679361189.1636849.12569201351520792103.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:11 +0000
References: <20261203081338.2175-1-lirongqing@baidu.com>
In-Reply-To: <20261203081338.2175-1-lirongqing@baidu.com>
To: lirongqing <lirongqing@baidu.com>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, david.m.ertman@intel.com,
 daniel.machon@microchip.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 3 Dec 2026 16:13:38 +0800 you wrote:
> From: Li RongQing <lirongqing@baidu.com>
> 
> ice_lag_rebuild() only populates ndlist on the non-primary path, yet it
> unconditionally passes ndlist to ice_lag_destroy_netdev_list() on exit.
> When rebuilding on a primary interface, ndlist.node is never initialized
> and the cleanup path walks uninitialized stack memory, passing bogus
> pointers to kfree().
> 
> [...]

Here is the summary with links:
  - [net,v2] ice: Fix uninitialized ndlist in ice_lag_rebuild()
    https://git.kernel.org/netdev/net/c/4cb319e4c63c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


