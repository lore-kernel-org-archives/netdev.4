Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745424;
	b=tfrX+HwkKEYZwRRCpQveJKykMidC+nMFSmXmu1A3OjksPx+IgcASXEmBQ9EIlxq/i0hg
	 0lgfi6zlPr37GuUnPoME0lVu1CRqAJuYcFNeRhGSLkA2pVZjkFULgb4sB4uArZoamHppO
	 WFzrGDeqkMTuGxBnP7TCyyC9KWi0RjzHe4Q0FhOysr0x0zLhBJhLH5t8ZyaSBGMfWX2If
	 Og+C7k66NcWkmqVoQDFRojS/YA9UIBqwkze+aOh6v5qU47Q9KtvAbazSQFDnU43ApRPGV
	 qN4EthB1kZFighbr+0P3LfjakJzMYcFlrrgL6z6vB+T2TXzjE9JZMveOHLLAjCT5/Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745424;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=y+ICQ1Iju+vs6+PNGAD8IVwTqeffoYNBe0VKosrhJH8=;
	b=MsRk1HtODIMnbpt+/q1Yf5amdlgQc5cR7ZM1W3l54BpHb8ly4WFMxRJzDZgV2nfq00OL
	 V5VvumxCWtbX4DvPJtcPQ6ITvV++WgF631Qdyl6C2xGMawy26rYWff0fprA45k15PlDVy
	 hEOFPbbUE7DNtaztbArzoRRdlqE5+tMB1uuV/AIHFXIc6exAl1mTUg92ZHt+g186tdMrk
	 1tYzN0aw+UIPlgD+TqujasNlVE10KoL+ar330CmvvRoCfpeiiqKx/C5BHxcNf9zCYwqtW
	 JHvI0PEIQ1KJJ3K+X76KiPL/HPcs7F2zLANlsUrVst31UlEnL5eiALpCkZ01efCjH3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J3II9cz/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0FF9606A6A4
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 19:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3II9cz/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD5971F000D2;
	Thu, 31 Dec 2026 19:30:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798745423;
	bh=y+ICQ1Iju+vs6+PNGAD8IVwTqeffoYNBe0VKosrhJH8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=J3II9cz/1tow4EBS1gIOmGNbvRikJ6wumc7mToYGQTdX4igNiuq0+uUU8uhg83Nzx
	 nMR3eqedct+cj9PyuLDnMm6G6KwH3xo7IsHxoBklleOkp1a9F6JwdwU+LK2fwtnFYu
	 MTxiuecrv1bl/ThhfJoW33BhTMlSTR/nEHnpM9t8Q2z6Sl7a3OkDHtIoUTBapvmh55
	 rmYc33KKAoQWlFY9JOSouknVdYWFl5hEIav++88NvUPderHKdL+QBZihHfnVmUIb/n
	 WMrw0fubbFeN66LalU/QGeDDNKUk0lfmuIhJ9RA7FGEZodS/4TkL/KH+uvUy3wcnoe
	 U7RJqht1XkYgA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6BD7380820F;
	Thu, 31 Dec 2026 19:30:23 +0000 (UTC)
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
Subject: Re: [PATCH net] ipv6: Do not mark temporary addresses as permanent
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179874542228.4157065.13286637397474599655.git-patchwork-notify@kernel.org>
Date: Thu, 31 Dec 2026 19:30:22 +0000
References: <20261229091217.664217-1-idosch@nvidia.com>
In-Reply-To: <20261229091217.664217-1-idosch@nvidia.com>
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, edumazet@kernel.org, willemb@google.com, horms@kernel.org,
 dsahern@kernel.org, alex000young@gmail.com, patrick.difa@gmail.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 29 Dec 2026 11:12:17 +0200 you wrote:
> RTM_NEWADDR marks the address as permanent unless the request carries a
> finite valid lifetime. This is also true when the request replaces an
> existing temporary address, resulting in a temporary address that is
> also permanent.
> 
> When keep_addr_on_down is enabled, addrconf_ifdown() removes such an
> address from the temporary address list, but keeps the address since it
> is permanent. A subsequent deletion of the address calls ipv6_del_addr()
> which tries to remove the address from the temporary address list again,
> resulting in a general protection fault [1].
> 
> [...]

Here is the summary with links:
  - [net] ipv6: Do not mark temporary addresses as permanent
    https://git.kernel.org/netdev/net/c/ea17fa2a0064

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


