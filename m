Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789412;
	b=UO2GYsYVG4yuKvyh8hP0I3t/BEAmsVaAlqLuVPRLNjPxdoa1KefCsmIJDWyhzDFoH+vd
	 eQWz7HJvjSUDgyYM9dxZbli0O7nJJKZTIUfMJdovdDJkfs62ZdB6ZkF5x9hhjbXNKQEQ9
	 EwTvE0yP+5yQGMeC8pyNMDrxdKyAL/RhCIWnlCBTY3vi/pdrGW8mjXt/dJpEwgtOYiacx
	 CImuC4lHyuHyiOn6KO0zTtOeZZMapJNOnCt+k3gkfYYGglK1RM2hQlTqglJsG72vUV5Tc
	 us3RZEty6ZX+mBiby9o3rPqiDnale/LCFebnaP2rnlrYtvIyWY8vXVhfFl62v3AkyEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789412;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=XVzEKFocIEtVQsRII68Sji4PCHtfadR/5LZnGl2rFVs=;
	b=v24VqE4VfiGmtrSzqUQt3TXijNgDngtntf5KyNoQ0QBibFC6nK4HqJB6+0O30q8JBPqw
	 583I5ql+CitCI4Kd1soGP9/m7urwLrYLxq5iOtAURb8u5GGPhI/x2ffJcBWIAi1i8hA7T
	 JaCzsfL0CctyfpCrD+wNfqswosML1iWzZ+EnfDt/rimPntj093libE0s13Gx6UN1b8gQT
	 HtfI/UPPhnIf+nCDsmKkWOsmvj7FEOsMcuRNovL/wI9t3fFepEtfrbCLjlj1eoT50sWxO
	 RL3Xo/f+aWJrH3JtM2BZi4ezcIvDGOAQW+TbdFOB6VSa/qE9oMtOrlH4tQUe6TNgrzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aa4ZIaOp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C599606A33B
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 04:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aa4ZIaOp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEA971F00A13;
	Wed,  9 Dec 2026 04:10:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796789411;
	bh=XVzEKFocIEtVQsRII68Sji4PCHtfadR/5LZnGl2rFVs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Aa4ZIaOpvxbUBVYCvtWUrfzIoBRD7BpzvWmO4QzrVcY+eV2LnNWALiYx3g2zRx3kg
	 uqcrVzdtLdQ695C7D8XnrsYqi9AoNbliCpuYQ8EuFKtNYdQ4PfTYqwvPDpyVcp/z2n
	 VNW/qgVCp4zgKp7W0zL/YazcipKJakxdXNMJIzdMCqNO+4I2Z+mSSwFdv/k0Os01SI
	 5QZ2QEzFh7DiHPL+E9O9LKvIYcBtZG1ku7Q/y2u4YBpAG4ius1scUL9yjE+0rqy3GB
	 lOZ5Zu3XHeUg7FdwDCbqKNDvhooYKYUjxR26ELDE/v6i98Ir7jcA6AwGjdZ2BuU6Ac
	 Qt6hX19+ie24Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C613808236;
	Wed,  9 Dec 2026 04:10:11 +0000 (UTC)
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
Subject: Re: [PATCH net v2] tcp: avoid table_perturb overflow on single node
 hosts
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179678941040.1613294.8313059214206827174.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 04:10:10 +0000
References: <20261202-tcp-perturb-kvmalloc-v2-1-03af5be7b237@amir.fyi>
In-Reply-To: <20261202-tcp-perturb-kvmalloc-v2-1-03af5be7b237@amir.fyi>
To: Amir Hosseini <me@amir.fyi>
Cc: edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, muchun.song@linux.dev, rppt@kernel.org,
 netdev@vger.kernel.org, linux-mm@kvack.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 02 Dec 2026 19:35:03 +0000 you wrote:
> From: Amir Hosseini <me@amir.fyi>
> 
> Since commit e67b72b90b7e ("tcp: use alloc_large_system_hash() to
> allocate table_perturb"), table_perturb comes from
> alloc_large_system_hash(). On 64-bit hosts with more than one node with
> memory, hashdist is set and the table comes from vmalloc_huge().
> Everywhere else it needs one contiguous 256KB block.
> 
> [...]

Here is the summary with links:
  - [net,v2] tcp: avoid table_perturb overflow on single node hosts
    https://git.kernel.org/netdev/net/c/e9d9699e2350

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


