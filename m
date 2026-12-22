Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979206;
	b=sETE3K2Pb9lPZKpN7CD9qHI4SAZSEI5RFaYt3b1+Rgry13XKkZVi/yVtSD/wakpl/niB
	 IZM1az/wtdINZxRtsMRQVYzdRpud5omuD4iWLadiM2hglMrD2lO6fkTc86c0jtyKHprOS
	 AT86OCDcqLSc/Kxvn0aUv2GGzAT6/0fbumSh4X7+dnnfybS9b0CqedrHSPycpdh853vuZ
	 jw+SUCcL9LmehliVHctEbFmc52cwYigQdqYb59EmxpNIey//NtcdqTEzCiRJ7J3tvwUnZ
	 fRt7OfNMkU98ToCYuyWHVaIDhPtdw/UxMdRoIzTlxiW9YHrxelZFbM9uSfLwMlNkqAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=TmHHH974J8n1PJo5pikd+0RUPQIj2no5x9O553z7keM=;
	b=F/h1gj4d4KioK0WHKBg1a7yXLhMGmVoISYQW08gl42jCyczfFoWEFZ6G9h4I1uGSNWsI
	 RYYe3Hym0f7ngLs2RvbT2Ww774wwVxB6BGxZHZO9f5vwxV96Sq95iEbqtB7Mxu89D1j0E
	 jl1eryfekFSZ22wk+f51dD/5Mkl+9QpERHQkNp7TMLIIFnzkwV6IkRbw04v5YfIOn8O9S
	 d5qHxp6XXQ8WmqLQEoBS3OkoBdTmK/sEaX3KWZNdDWbqi7OWVXvj9QZsPs2ETHrS6e9bA
	 lm+OhmCRhb2rAkxev8RgmDab3zjDLhK5bsTSiWnzFZ1FeosyY6Uf5WsPIQu/L8QnfQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Cq/nYAmP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC77606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 22:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cq/nYAmP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F28091F000D9;
	Tue, 22 Dec 2026 22:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797979206;
	bh=TmHHH974J8n1PJo5pikd+0RUPQIj2no5x9O553z7keM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Cq/nYAmP/+vBY/3GqVrv/Y+mp0BsJlzrEvfZ4eTd86N+6B1N5XYG7GI/f1iV4oZ/T
	 aiS4ozQXk7KuvIldfOzC4tXzPDT/lO1hadQVjVCUcySwM4tNi3BsilmNcd7+eN+gZc
	 x5gKKLTMKfex7oXqVRkMn6tMPXYZsmdoEnDLLkl6K5ef+KR/UHXmWbp7/vY8QyKGVv
	 IPoJI1Jl3NV/dVY6Cwt8m4TBNdu8zn2BO0l7TDzkyYfIKYDqVIjyYIm20MbJbSZmVz
	 903H08rwOXqdciTm3vL2O6zsRZBvleT6BRVGVetoUR5y2mC4wjRBXc6VEoJjoZ9t6u
	 oaLOhCAgEmLOA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9E173808236;
	Tue, 22 Dec 2026 22:40:05 +0000 (UTC)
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
Subject: Re: [PATCH net] net: thunderx: Free the RBDR page cache array on
 teardown
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179797920475.1323545.2445514677464715924.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 22:40:04 +0000
References: <20261215-kbug-l3390-v1-1-b5ef623e80df@gmail.com>
In-Reply-To: <20261215-kbug-l3390-v1-1-b5ef623e80df@gmail.com>
To: Zijie Zhao <zzjas98@gmail.com>
Cc: sgoutham@marvell.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 15 Dec 2026 16:24:55 -0600 you wrote:
> From: Zijie Zhao <zzjas98@gmail.com>
> 
> nicvf_init_rbdr() allocates rbdr->pgcache each time the queue set is
> enabled, but nicvf_free_rbdr() only drops the page references held in
> it and never frees the array, so it leaks on every RBDR teardown. Free
> it in nicvf_free_rbdr().
> 
> [...]

Here is the summary with links:
  - [net] net: thunderx: Free the RBDR page cache array on teardown
    https://git.kernel.org/netdev/net/c/6993daa63f84

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


