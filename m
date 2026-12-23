Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984010;
	b=MOUGO0NAhCoAd3B22+eHfYsgxa+mRAtTG+TXzYKaS/kKo8s3GkKuSHGKLktes+zRlXVV
	 UTIwFL9xdEwzyhifPft7dfZotA1Xl7fpD7FTo5BU7PokbRF0NN9SR4t97zxeeO6FQidFH
	 IOuJM3p/jucr9kB1s5g1EMr02ZPC1rCDF1QQq4T27IYixsFtnRR2LxbOxxhrQtFFmTo/H
	 Vub7ZZqO9rwmUsbqxWAm10xsYSommtmdIoF08yx9yDxRJF5VJ33zQ1Ln8qAw39yI0kS3B
	 ryGHYirKkuGCGJgLPCj8x+zFJP2TaHoAPchKBpcIXyIXx2ZkbWWH0K47ZsVG8dD7HWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984010;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=uv1XZ+MBv6JRvNS9N4lYdfIOXbsVJLKKfj+l3pOneBk=;
	b=PsYmxawSxRT/0HXWCGJGCHq7jqBT3SmGuZvVSK7yGb3nW+Ef6hhYWQwFZe7k0RMBZ91k
	 G5QU7JLXCSjeueUe8tEX3t/7vZ7W+NEd4tkvckZ1cKt1Y5Z2uleeDGkWmOtkx0bz9TqsG
	 wl4nhGzWQJMug4d47SkCz5uz0m26X3VKIPgLU0HfMvdV/UvqhymZIh7/pnFyHyEbNgurj
	 9E4oH0Ce3hZXCKVMjH7u+QOvFQ79WoodZASmZNskI7H3BFAUD1dNk2HFb8LqwT4CSpQeU
	 hvFKga+PgmJeJuACcxCsDS/3DvvVrSBFZj6gcSViPV0UfXv3jsP0QGnyCBaR7m9cPAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2Y97SKO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B49F606A33D
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 00:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2Y97SKO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FCAA1F000DA;
	Wed, 23 Dec 2026 00:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797984010;
	bh=uv1XZ+MBv6JRvNS9N4lYdfIOXbsVJLKKfj+l3pOneBk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=g2Y97SKOq9j1Wp4KJIijj4Q1oo9t3j4ZOL/9sZhhhUUy8vFEULYcxJWZ2Ti3Qdhal
	 sHPYJdIFBSkncLolb7oCsbIQ8Dy6Wt2ohYG2p9BHXXDz+jYXFUalUg57Oz8APWYKii
	 Rj+F93AibTZCa0MCidWqE+rqIsqaAcixc0bN2uoA3T/EqkJTzJL/usapPiOfm86CeV
	 x6FNsd2bIjWS2Uxt0hbC2nseoMk0ZiZKH0iEzJVS/UtH2gUI5daGy4koH7VabtiuMB
	 DefEnLs2B/B9WmHfRtZfzGRviTePJtXzNBJ3731BLdY5dCAxyQLhlJ5xyhwZV+ZyeY
	 LxlUgMzpqvvuA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32D983808236;
	Wed, 23 Dec 2026 00:00:10 +0000 (UTC)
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
Subject: Re: [PATCH net v2] i40e: free the armed xdp_buff when cleaning the Rx
 ring
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798400874.1355307.16271719463890118226.git-patchwork-notify@kernel.org>
Date: Wed, 23 Dec 2026 00:00:08 +0000
References: <20261219172829.153772-1-mschmidt@redhat.com>
In-Reply-To: <20261219172829.153772-1-mschmidt@redhat.com>
To: Michal Schmidt <mschmidt@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 tirthendu.sarkar@intel.com, aleksandr.loktionov@intel.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 19 Dec 2026 18:28:29 +0100 you wrote:
> i40e_clean_rx_irq() legitimately exits mid-packet with the ring's
> xdp_buff armed ("if (!size) break"): the remaining descriptors of a
> chained frame are processed in the next poll, so an armed
> rx_ring->xdp_ctx.xdp across polls is by design.
> 
> If the ring is torn down while a packet is pending (ifdown/ifup,
> ethtool -G, MTU change, PF reset), the drain in i40e_clean_rx_ring()
> drops the pagecnt_bias references of every Rx buffer slot, but the
> reference that i40e_get_rx_buffer() lent to the pending packet's
> head (and to each registered frag) is not accounted for by the
> drain: the head page is left with one leaked reference. Nothing
> clears the armed xdp_buff's data pointers either:
> xdp_init_buff() at reconfiguration only resets frame_sz/rxq/flags.
> The first frame received after the rebuild is therefore misprocessed
> as a continuation of the phantom packet: i40e_add_xdp_frag() writes
> skb_shared_info state into the stale page and i40e_build_skb()
> constructs an skb over it.
> 
> [...]

Here is the summary with links:
  - [net,v2] i40e: free the armed xdp_buff when cleaning the Rx ring
    https://git.kernel.org/netdev/net/c/1f1e9f64baa9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


