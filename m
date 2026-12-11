Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965218;
	b=n6WXE1xQyB2Yai5MNIInTgBv98CurlN8Y3jiNCi5KEt1PUArEytPbRfLMy7YU6Hspv6k
	 yblm9lTnGfBOT5qdXAoF/9YlPDW4H43zBn5meEin3eZLBFxj+/zDgQ837v4ia1vmQoszJ
	 9mNm/XK80eT0cTgGIEyzSSmECAwFHZJMKN5bDPkpM9dfgwFpeMoUSMgSthcMghJN1yIH4
	 OhzoDYFs3/7sWVXXtBtIxykrBbPX0gYnKJlCRHSJ/PSU6gm5aHOtz7UhBVWPa4gr1tdo/
	 N6RBpaZDpF7neDFb7f8KL+qcxztop1xH1hfK0m4Tki746N/thmP0PGeMEja+bu+u75Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965218;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=k2FqySmn7ItJR1/5fThL7yMpMHSuAz3IYtwD496dI2g=;
	b=NSydNGJh/xw6WS7lhi6o0Z+stWL7zYx95v70ULoI01MAlGrhFnbAnFrgrYa5jXkVlNCU
	 6Xo/sdYptKvVNst32/qnzoIoeRKNus4G6K4loZXx3HasdhiNcGtCuGPcjv+C1HuPce1oW
	 BHse7QUdW9hSpf2svYU4T0mEl1+9e6igafmHtBGi8SgLJQVr9Z7Bv+0jjqh7oV8xCD6vV
	 4o4aIGiD7WPS+7Kpyd2EQE9fHNFDhZ9k+X0wl9cTLJb1qXaZszSV+mNZUedIE4Q/pdWvp
	 uXmIkzpI7LrM7S7bev2BLM7pL4SqL77mmOKmIeJkF7IYcxSDx2GbjvLhF7+XfXiF9yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kxuc7Nmm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E538606A698
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 05:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kxuc7Nmm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25FCA1F00A04;
	Fri, 11 Dec 2026 05:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796965218;
	bh=k2FqySmn7ItJR1/5fThL7yMpMHSuAz3IYtwD496dI2g=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=kxuc7NmmD31+LBuSFt9qJq6IqdlGd1og4UyHzczEVE6MYc6Mfzg28Ujf8zugGsD7G
	 ewIGZ2qspvqs3UPRbIcrOe1vzx100Jp91OBYDm8I4CldfqJge9SMiCGcKER4J09YrW
	 37b1RACbtxaCTvq/8XTyqz4srAsyfq5/IB4fcfvqwg9YlKp/jv9QnnqJG7QtflXEET
	 v/g9vx33FRlma/tpIwVXFO/030W9Zg7DhdoJGjMF32wgWq0raf+RlcDFyC2HnTOAbC
	 Uv/wMLr7G7OsxIyvApuUw399g+D694G07s1KUPQJEtDuR+GzNYR89+t5JuylHjXngw
	 RcjaFGwVgZKzw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9DC3800449;
	Fri, 11 Dec 2026 05:00:18 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] net: openvswitch: read timeout identities
 with
 rcu_access_pointer()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179696521665.4077431.3530386609996374967.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 05:00:16 +0000
References: <179654229702.483753.11741678047883542912@skku.edu>
In-Reply-To: <179654229702.483753.11741678047883542912@skku.edu>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: aconole@redhat.com, echaudro@redhat.com, i.maximets@ovn.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, willemb@google.com, yihung.wei@gmail.com, pshelar@ovn.org,
 netdev@vger.kernel.org, dev@openvswitch.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun,  6 Dec 2026 17:05:10 +0900 you wrote:
> ovs_ct_copy_action() keeps the timeout policy of the action's conntrack
> template only so that skb_nfct_cached() can compare it with the policy
> of a later connection; the pointer is never dereferenced through this
> copy. It is read with rcu_dereference() outside an RCU read-side
> critical section, so adding a ct action with a timeout policy makes
> lockdep complain:
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: openvswitch: read timeout identities with rcu_access_pointer()
    https://git.kernel.org/netdev/net-next/c/0effa5335ed9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


