Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653007;
	b=jfd9Ds916wwhjwEF7UoZc0xfDtjl8JeisMuJ6N5EzniFa3ryYmJJQ7bXWYXL3Qw1AQXC
	 Xo0uIl0xYxeyLg9Pg/eXEelRFjYtgg7E1kvm/d9+R5n5txoUgo+Em1NRwOOzCuyAGWk8q
	 SuxZbTLIJ+Yw8prQnwmwMId/tCIYkhUzX2eVjauKoD+FtZ6Ue0WVTUSrBXOhRNh0rY5bu
	 8ilx29rDU2R2lOJQ2k8f1JcDM2VhEA5q46mukuLCmyFyJ6GfUfVNYKIKDtAu3ldCSa8T5
	 lDw36fd4+WN/Sp3AfGpzq6+4FuiBBNViGfM7oauHt39wOzmB3lM2pFxUbzO1KrEWzOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653007;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=bnx+bWak/CMZhFooozqbswXxuwUSc6AK2zQODxjOA68=;
	b=01Q9Y6zp1hGpnHtuXm0ATCvGIrya5QMXpekasrk1Q6C7GZdLb3n0BBsUeAau0wBOwoG6
	 OQrBYYZcxLxJf0oHGkMqqTPvtSAP9zqewqrEDaXripIRBcZ3b1gwe386XvTJDII20WjgV
	 tOvBySFWNY5fkg1GvqaKG6kSj+SoLhWz/DSBytsFJZSj3ENaJytWsGwmaNfpyTzmiMYVA
	 Jr/dWXFthXpVfb3/deFuRvcOVq8R7nrR5a8OSKi5AirsO7tKYypx59G706DqKFfaTB0dA
	 NAZkL0V6F6BBwk89CEi+G7ztY9vJTxsqrX0c6f/1mv1IjjHRvNBdcZ7ZjB+2uUruZZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="edg4/PAE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A73A1606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 17:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=edg4/PAE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 438421F000C2;
	Wed, 30 Dec 2026 17:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798653007;
	bh=bnx+bWak/CMZhFooozqbswXxuwUSc6AK2zQODxjOA68=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=edg4/PAEy6NK+T9WBV+Ljd5GP/WPI2N1YAcxuB91M3hUeVmDCqlpwBDw1FdDJ0QLY
	 vT26vruUwWu6Wh/CT38rlh8/Or1VocM9jyi0+9JLcrXo10CngdTl4UWQbty1oG96WM
	 n7pJMAAtbBNP5OExodkFQX6EnZrjtwY1bY+jNL9HQ0OiZ/6Ze69fyh+qEt48L36bHd
	 beRLE9iRaM3jnwGKQA/O8nM2jW9FWe5ixtwZeL8+NcRvPFncAyQzzLa77trlRguOQ0
	 e9UBjcTVQvwAYVollQhNyMNkASjWdaKjm/q2PMVngij8Xspy0nu6P76K+Y03rIl67I
	 95jUkc2m19IqA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CC85380820F;
	Wed, 30 Dec 2026 17:50:07 +0000 (UTC)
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
Subject: Re: [PATCHSET 0/2] Fix missing iov rewind on error
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865300603.3607860.4691208401819394838.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 17:50:06 +0000
References: <20261222213917.288217-1-axboe@kernel.dk>
In-Reply-To: <20261222213917.288217-1-axboe@kernel.dk>
To: Jens Axboe <axboe@kernel.dk>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, kuniyu@google.com

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 22 Dec 2026 14:38:14 -0700 you wrote:
> Hi,
> 
> Ran into an issue on the io_uring side, which stems from netlink and
> AF_UNIX not rewiding the iter on failure. That's inconsistent with the
> norm, and also unexpected for callers.
> 
> These 2 patches fix that up for both of them.

Here is the summary with links:
  - [1/2] af_unix: rewind msg_iter when a datagram send fails
    https://git.kernel.org/netdev/net/c/07567eb64505
  - [2/2] netlink: rewind msg_iter when a send fails
    https://git.kernel.org/netdev/net/c/054042d3b845

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


