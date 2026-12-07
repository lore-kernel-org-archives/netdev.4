Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645406;
	b=gerJ82lzE79RWOz0ZquT5iT90jxE0BRtc/wnvpAVFuIQ5bqgmogTlW4zBE5ANXzKWmyV
	 9wEu6dzzr5hlsz4kSPgbdqZrs6hY732ySjKSkMDefevT64g2mX9DxgQV65skF8BwDLlYZ
	 i3cUZJnLt/hUJUyZiZpgjxuTY6pqnTaFvJw8plgu65e4TemBK0oUCzMf1xudG0/sa4RW/
	 LMbTCwEedoKE/GUCipZRHQT+L4UmzX4ZHbdN34tW+wKu8oZQx9RfzOlT4zFdqIhaGJ4Zz
	 RUF024TnT8CnrrblInRlyTqKlCzMP/ThRyLFR1myv0dkyXQ6zoQFaPXYQkikqeG02Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Y861rT7oN8Vf2ec10fgCTPEwxZLM80rzfcuoIQ9JEfU=;
	b=z3e99Af5V4io5yVGeJYOctdaMCgqm6Sh/oxi3wO4dFDejdQ0B0tQ+X4AR9aBnOiyRYEd
	 MCI/o1FaZIDwcZ96HlPtAqKJOmJl91dzjGcLX8ZF+5QkZgGy/y6i4N+DeesEMwBsi7T0M
	 9tAT8ImXQW9gJxDmokJmCwC5kZrRqKLQHAILYuQ3Eq8RuU6O7EeJYEfu0npz3bgW2fr8Z
	 /RToMRAqpnLc2J4rV90xEKhzsNWI11/7uDmrQwPoTALWC1Uz8snMuClZzyhloDmMrXiTy
	 MsyHmIpJABzJtSBxpddiZRJmkkPX0zbrKQMoNBznepvnEEYt7yjlxMdUgY4M8FtK0gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGw0HzcS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51AB3606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 12:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGw0HzcS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEFA71F00A07;
	Mon,  7 Dec 2026 12:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796645405;
	bh=Y861rT7oN8Vf2ec10fgCTPEwxZLM80rzfcuoIQ9JEfU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=LGw0HzcS+5XMTci6yI1vdgFZPl8IRghKDBaSLozV0w5UVeYO10eA0KhUjJ1IjDevR
	 4oH4xpbXawQhd7K3+cjScTWhMzxBQVVZ7P2nQLPlcKYPKqziGNltzCMPA6WR7hvIcS
	 Xn3Gku0BJZ4aC3CK+jSHuQ0lpcsaQohUKcy0AA0ZdASOsg3oyDY2w2pLBNUIguqzfb
	 /+4YCY7sTebDZJ2fpj1qOMx9RzKLKg2SJKIQqUU9disoWsWDl+XUsnIrbI5BNrbhHZ
	 VSeE0ybEkkuDnQp8NjpS9jrr88KBBTNLOP0K4AdTjhvFj6JU4Vdd1Gh8KjT7GQLMt2
	 3Yu0vn04Ursqg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B763808236;
	Mon,  7 Dec 2026 12:10:05 +0000 (UTC)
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
Subject: Re: [PATCH net] ethtool: Allow the channel count that a memory
 provider
 needs
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179664540466.3615424.15630394677358085431.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 12:10:04 +0000
References: <20261201115458.1254880-1-bjorn@kernel.org>
In-Reply-To: <20261201115458.1254880-1-bjorn@kernel.org>
To: =?utf-8?b?QmrDtnJuIFTDtnBlbCA8Ympvcm5Aa2VybmVsLm9yZz4=?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: andrew@lunn.ch, kuba@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, willemb@google.com, netdev@vger.kernel.org,
 sdf@fomichev.me, horms@kernel.org, maxime.chevallier@bootlin.com,
 almasrymina@google.com, kaiyuanz@google.com, simona.vetter@ffwll.ch

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue,  1 Dec 2026 12:54:56 +0100 you wrote:
> dev_get_min_mp_channel_count() returns the lowest channel count that
> keeps every queue with a memory provider. One more than the highest
> such queue. ethtool_check_max_channel() refuses a count that is lower
> than or equal to it, as it does for the highest queue of the RSS
> indirection table and of the ntuple filters, which are queue indices.
> With a provider on queue 42, going down to 43 channels then fails with
> "requested channel counts are too low for existing memory provider
> setting (43)", though queue 42 stays.
> 
> [...]

Here is the summary with links:
  - [net] ethtool: Allow the channel count that a memory provider needs
    https://git.kernel.org/netdev/net-next/c/849eb20a5906

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


