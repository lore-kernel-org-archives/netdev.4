Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298209;
	b=bjUD69s1I4prPSfnmqxX32Kg+aOpljOKwtWo2kwKE7g+43QGC63W7uIFkhTe2RW95VN7
	 IBtRCWZMmGCgJahRTCLsxI6QbFPrS6ZkSjcGN1HaIKWN4+nr9DQZM9DrsxO+6zwVsPWk9
	 IRm7R7Q/vgmWDsFUk+u5HOj6fks+Ny+CgCW2Z7bUJBBCTIgEuu4WrvnSU5kZN/FqYQNyd
	 Iq6LvxkFwjuFS2I6kLpkuIYIHfhbrm6qlXEtSsVZCrYvsJHxo2P9I6JnErN8ptJWlHjHj
	 dunkuXshlnRqqYE8WTIJeReO+LCwjaIJGLiiTdltLMjZ1LAAE7fN7MMPNsoDlulnlVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298209;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=8OHCZLDnuH0QNw+2lLoIGccMnEnXjXcJ8/ODOtiH5W4=;
	b=f3nD9hxIRjclGIDEcHoq2fhETy+0Vv9D/kqy1RsA3wn+l1fqSIt2NfrkDrGY4/hX57TO
	 F+hncv5o5mTBAxe0xU9liNykiD7dFZ93jeCjXQiHj0TnUCSwI1KzAdeYox7eLMnt+lpNz
	 K/dFuO5GaGQdVnndQJA3DXZJVPeeDrXgcONx22mVuAnZEtBJIIgo0ox1Xp5aYuqs/V9Og
	 gEYSJqWBWJaHR0z/ejJ3ZX9JgXjKmoT1RGC/lb98syV+6ZLXOqdLPhACBkhI0n/vdEumL
	 H/m95NOjS/JRb+WF/5SBsMDvAqPq5KCkE5mGe1QDzCmm06r4P66/W5eXUzDJXZSPXFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1wcKVk5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF01606A32E
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 01:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1wcKVk5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F4AF1F01564;
	Tue, 15 Dec 2026 01:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797298209;
	bh=8OHCZLDnuH0QNw+2lLoIGccMnEnXjXcJ8/ODOtiH5W4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=T1wcKVk5DXxWIwQtLJ+QT6X8CUUOYSoElRIEXgCsvFMHM5hXI55OvTcromoxWpkIs
	 45CsrVz/5qktAPwdZ7czOvB9GUGJkr8PEqgm3xGk2FVkgOH0+zMeto1SUzNfJlj+k9
	 7aWK9eKukCdKQbJBfdOhKihKlLhKET4hEbwdHiV2xCvZLgV90X/1y7C07dcGC0N2XQ
	 U+nH7m/bmtnd6nvk5NoKJ0KIiIjbJA/RKOqJj5p3CR3ShzStmiInhkND2QxWH1o5a7
	 Pr1XG7aCu5j6xn0udluwhnZycm+5Uiv5qnJikPgyHSwmMcdOVvw3K69+ZoV2uso98C
	 K+sw9moa/ftMA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 710393805DAD;
	Tue, 15 Dec 2026 01:30:09 +0000 (UTC)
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
Subject: Re: [PATCH v1 net 0/2] tcp: Fix VRF bugs for bhash.
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179729820814.3783616.14596726608837719475.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 01:30:08 +0000
References: <20261209114629.3120399-1-kuniyu@google.com>
In-Reply-To: <20261209114629.3120399-1-kuniyu@google.com>
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: edumazet@kernel.org, ncardwell@google.com, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 joannelkoong@gmail.com, rshearma@vyatta.att-mail.com, kuni1840@gmail.com,
 netdev@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  9 Dec 2026 20:45:37 +0900 you wrote:
> Patch 1 fixes a bug reported by syzbot, and Patch 2 fixes a sibling
> bug found while fixing the first one.
> 
> This series is related to another series that I'll post to net-next
> to forbid SO_BINDTODEVICE and SO_BINDTOIFINDEX after bind() / listen()
> because it confuses SO_REUSEPORT logic.
> 
> [...]

Here is the summary with links:
  - [v1,net,1/2] tcp: Don't allow changing l3mdev between bind() and listen().
    https://git.kernel.org/netdev/net/c/3626f6e14648
  - [v1,net,2/2] tcp: Use icsk_bind_hash->l3mdev in __inet_bhash2_update_saddr() and __inet_inherit_port().
    https://git.kernel.org/netdev/net/c/c104c8e6afc3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


