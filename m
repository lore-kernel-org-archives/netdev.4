Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797982210;
	b=tzdZ0W0JcTGUWzTXOAMTurdPuXi42pDXBaQT7guq5epfOIZkvciXPC8SmsS5AYOVMLh5
	 RJ8g+0TSAvKZMlRaHJyGEPk3NqPxiCDg0uByl78+SDx9v9owPl0vTK1+3kyi2/BU6102d
	 UO+X+mmrJ1IXf/0xI2rPc74rauBuNUymdanqk8+F1hxECpEedG8+xbt+VrcMcDo72Uy4h
	 yPLSBWsEVGGiv74pDE1y422QBvrOIVp3S+4fMMgq/9C5PyYRzM0bmBBYUNmiJWdPxrzSU
	 wj+YDc24lHiZk2qXq4rkhmYQ5Xg6WIu7shfvveNpRR9UPN77kP8NeMaitU06iu04sWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982210;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=a7t0qBYqa6kAl6sQKO3ZgZEGMwLlFNG0fTYNBsAMzrw=;
	b=5kBGxiXKJVQ1xuwM2PZfnKltBJw1eipWu0/4uDbzFwsTtjqVMwfuCCfE75YtEX0JxQzR
	 +qVZZQaqgSZLg8KcVm8qzrtDvpYX1v+KeuRcWee9gBG2v22+9GSLtpz/T7tn0mtobMYof
	 7OKhxykaV3imruaai+fDKDPf+DPIbsStt8l4f1J7j0f46rvWAMGFetDjS86CgT78+3ohg
	 wQ0T0xCJvrCDy5dFZl/TVQ7s5qbecwcpJFFz5H11OJUFm0Rqzn7a6NOrwSdLLAv2NUr1N
	 Y61Y4Wli4RzKGNqAvzJh/hDFfBZNINi7LWN9uIYefjoKuz1S3y+/hin4tmGc75rLjog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezlYjgjj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A02606A33C
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 23:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezlYjgjj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BC521F000DC;
	Tue, 22 Dec 2026 23:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797982209;
	bh=a7t0qBYqa6kAl6sQKO3ZgZEGMwLlFNG0fTYNBsAMzrw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ezlYjgjj5X9boLlmgOODj9fbHsCAjbSPUhyD788I2CioH8HjeOuQNgSig+0EGl6dJ
	 qRqaWkE4EiVUBgdos7DrqjJcp2/bcUa62q73nJ9xwVzBguYEah8VDU9zkEXAZyYE7g
	 Ql49a41/+bgyNjjpXJerQOsMUOV46EdUmzV9m0gguA1u1hKqeKeWnt63nJTdI4/eII
	 9/aU8B9zb1q+IqbIbYJ64osX/QSFWLx/uzRQMrj1nO5Oai9/EURr/Kru6kvD1Jscrt
	 w5ycse4VHdAoefcYI6c0kNotDFtIm95gjmEKupSLD2W6jAHBtQTB15p9l0BQRKClJh
	 Pb4YSZV8iPNiw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FC663808236;
	Tue, 22 Dec 2026 23:30:09 +0000 (UTC)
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
Subject: Re: [PATCH net] mlxsw: core_env: Fix recursive locking when a line
 card
 becomes active
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798220799.1343351.16976851462896231007.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 23:30:07 +0000
References: <20261218164825.3544605-1-sashal@kernel.org>
In-Reply-To: <20261218164825.3544605-1-sashal@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: idosch@nvidia.com, petrm@nvidia.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 vadimp@nvidia.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 11:48:25 -0500 you wrote:
> mlxsw_env_got_active() holds line_cards_lock while it calls
> mlxsw_env_module_event_enable(). If the MTMP register reports a nonzero
> module temperature but a zero max_operational_temperature, the MCIA
> fallback in mlxsw_env_module_temp_thresholds_get() calls
> mlxsw_env_validate_cable_ident(), which takes line_cards_lock again in
> mlxsw_env_validate_module_type(). The line card activation then
> deadlocks on its own mutex.
> 
> [...]

Here is the summary with links:
  - [net] mlxsw: core_env: Fix recursive locking when a line card becomes active
    https://git.kernel.org/netdev/net/c/6e395498bd92

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


