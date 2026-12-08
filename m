Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739322;
	b=nORhYw9P4b4S16CY8M2GqsTAlNrDT+ob9Vy3oXyR/QqrtYy3iO6SS5IqLXMIhu+so/+u
	 QfdW/j85zqj0hr11MCa2ajy+lVpzF6SUdF2C13qpSi18+tFvU7Rl5oxHGMiX+tRiFHd1H
	 ruCRt4qnP1PyqcZ1neRd5ZfujLrFk57AOz+cPzW5a1lJydANZZypCy6vBwtRyRFFkb3BV
	 Q/oUx+2SDd3Fe3E/YxPB4FMcCnOWbBf3hUhCYxCDZfd/j9yJqrgyDqzNGrEOpqZ7MHWpf
	 PntxQNvOgsivWr0v0cMsjCQuSsiszR74PyRq2Ovgmyiu8eKWxUoHwVC7k8MRmhgGsWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739322;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sKrH26jDiEpmkqdkilWvbsKjJ4cI6gaNBnhl73+swT4=;
	b=2QZRzcWzRRMDAXfQ9afKwhUD2XKF2ccMte3Uep9f4OkIg94OrXJdcWKXPAO82OCuV/Ar
	 r2XwlpBNdwctp+tb8OUcLb6D7yIaCDsbzWeR6VvtiHihtXte8jCc51VJWG10L5IQOV9y6
	 9zFLh7DC8j33+BATn0d0tuN14M5SjmccG1fWDubU0SmgyhrwIkoycI/AwxfZgdxotP4ph
	 ivh1tgW1Wpg0xwsh4eGd1IKvlmOsqBo/6DulnMYVEuVdLwOFH8F34AqAobyxryuFrolOs
	 gyS3yy7wO2ToBqar5cH+XKTUtKIoaOhC7Z02EGjOzUptG90NANn+QcJWzCBDrikVstQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HAvTr1/B";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD22606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 14:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAvTr1/B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FA491F0092B;
	Tue,  8 Dec 2026 14:15:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739322;
	bh=sKrH26jDiEpmkqdkilWvbsKjJ4cI6gaNBnhl73+swT4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HAvTr1/BOOp94nk3xYbe96WdY1xuQTeaUla5hhf01oerKWkc4udmy5DUbS33mjcdJ
	 xCPJWl6sJ+sg8NnMcrstgWiyDoRzTf36uwZqa2CV0krFP5ZPu/9+wMgUUMOUZWzhMz
	 cUFzDYBNOhYs1dthnar/uYltZLGnLdl8z0d6C8O6zk5bK9oTh6UwJNMAwAI0UZ9t4V
	 Piw+AOYe+4Ckf+c/uKyEc6qrOBUCLI5PyV7VSTDEtR+wRuY8pbkHK28B5sNiNbsziO
	 9AltzU/gQyYs+7Gm7Y4TcUeKHLiYVfRPsus6n/yzppYs+VMn7yQKMXNmjyFGugWAtt
	 nGh1qY4qMj6Gg==
Date: Tue, 8 Dec 2026 14:15:17 +0000
From: Simon Horman <horms@kernel.org>
To: Haoxiang Li <haoxiang_li2024@163.com>
Cc: rmody@marvell.com, GR-Linux-NIC-Dev@marvell.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, michael.chan@broadcom.com,
	netdev@vger.kernel.org
Subject: Re: [PATCH] bnx2: Free temporary statistics on netdevice
 registration failure
Message-ID: <20261208141517.GR192805@horms.kernel.org>
References: <20261128124827.1272924-1-haoxiang_li2024@163.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128124827.1272924-1-haoxiang_li2024@163.com>

On Sat, Nov 28, 2026 at 08:48:27PM +0800, Haoxiang Li wrote:
> bnx2_init_board() allocates bp->temp_stats_blk. Free it
> if register_netdev() fails after board initialization,
> alongside the other board resources.
> 
> Fixes: 354fcd7774a0 ("bnx2: Save statistics during reset.")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>

Reviewed-by: Simon Horman <horms@kernel.org>

I lean towards this being for net-next rather than net.
It does not seem to be a critical bug fix to me.
