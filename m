Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797732628;
	b=SHCILyVK+gMVZzXivAH6XQZtqSNtHBJtWlVt3L6uAb3QlDRvi5jx5dVHJRMK+vah5Ijq
	 0d9qBQ9O8nmugESRTTFtVXL+D7JevLDZmwFetztdQdwDp8LOx1IB5nipmx0G7+NSbCaLH
	 /eShY5HefZB+UzeXmSaBIOqwRJbfG7XlvxpwY4JhP56nCWdVRGcaFGBBRjQqopAhQ30fS
	 1zwF6lDh0dMCOlAgUW7gpif2AubxLGzdRvalce68J3vpGREpMve2HG+e7Rk4OfL1ewX7A
	 LYllZNWPQJEnCz+scTbs2zG2wJP2r1srWHQerOySQUwBkkOFzUsl+cj6mh/D2XIdCmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732628;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=0NuvxrULKt/pT7Yy085j2+KqOthprj8ogixQ1JCYmHI=;
	b=luJKlqHdiFwfvV1EAoL53xNuAcgfLI+xmk4X+b1vnvpW9GlHsJpT2NJ+Vy2deRUc53MJ
	 H9HU8sB2rR0aOcOwMw5dSiQ41VLilwmxUdbjaJlvMNG4HNzF96R69F7HbbDfhc9Ruv0OZ
	 v5uH+tz+yP/oK751T3eO3sNYuOj4nlZ6UyaWevBMUjUUzChW3YKPPTjCcybWoY+LwDgo+
	 uJfHFeb+b8y7aOKnwYEZLloFRfnDWnbH3ZQLRD3pzLmSn/IQAtx8xrIhTxgbUxXtQwxZw
	 MSJm9f8PWqAJrYAxiyPhN+NrUvz4/mskLOEapxNCPwOwXmFHxw5QZ4SywkuSbM8baoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Chn5BlVr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB7A8606A686
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 02:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Chn5BlVr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B70C81F000DD;
	Sun, 20 Dec 2026 02:10:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797732628;
	bh=0NuvxrULKt/pT7Yy085j2+KqOthprj8ogixQ1JCYmHI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Chn5BlVr2KH4X2RvCiCP5cqaxndiAoC89gAubg7QulJfyCUJ7kAJO7TlOhvaZizP1
	 Pt0kA3E/VcsZmMwNqBkMH/HAXgs82fWEeR8ATPQg6er4x69ESu6YK+PW7Zix4lfR+V
	 dZUIRATgVNtcVUlmFyuQihTzWTfy/+wEZCT6PSz64DQapgO47H4AtO42/iKnTUT8fV
	 uIW+YtE1R06AI80r3HV/sCeIzfbRvftd2r1AwOlAWZ+fa4Re8NbDAiD7bVygsCOI/Q
	 d4hGxwD10Sg9gOOih0lVAxyabqPPvLVUz5M+U00Ay2mIZPTXFUIj4C+R+/EJJVNZUn
	 CxA3ZdZAk1q+Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACAAD39D5FDB;
	Sun, 20 Dec 2026 02:10:28 +0000 (UTC)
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
Subject: Re: [PATCH net-next] liquidio: omit unnecessary memset of netdev
 private
 data
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179773262711.2575760.1086274722854615687.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 02:10:27 +0000
References: <20261217105015.30630-1-tklauser@distanz.ch>
In-Reply-To: <20261217105015.30630-1-tklauser@distanz.ch>
To: Tobias Klauser <tklauser@distanz.ch>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 11:50:15 +0100 you wrote:
> alloc_etherdev() already zeroes the private data, so there is no need to
> clear it again in lio_vf_rep_create().
> 
> Signed-off-by: Tobias Klauser <tklauser@distanz.ch>
> ---
>  drivers/net/ethernet/cavium/liquidio/lio_vf_rep.c | 2 --
>  1 file changed, 2 deletions(-)

Here is the summary with links:
  - [net-next] liquidio: omit unnecessary memset of netdev private data
    https://git.kernel.org/netdev/net-next/c/6b7617552318

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


