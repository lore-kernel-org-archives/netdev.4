Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781305;
	b=MPLNeKnoMaLzTgv6C232xGRoSzn3UUKH32KkqNuT1mxH3fwUsErKAirpOxcjI4dAXca3
	 boB6GqYK1qT9CsEJZ+siKqDPiWhv0Xsg9zM4AkdViNHNQGqOGXreI/HSTZve5Wk1oE1SG
	 eKlGDSHiR58xBoh+DFTeAGF8p8uvr3pvKpcgISXmzECGjajZYUSrg/Uo9VYdEnWnfVIMY
	 0GKzKE3wZUqxsp8+XohfOFX2bz64zDAFzkz5iuyXQYD6qqFTWC/QuF8afly6GM0wOWaJs
	 m5hyJt4UjIR8Xabz/jG+VFMOxdS2z0IDdEOrV7CWGqgxrrhyDiTQCcbYLBns64OEI8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781305;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=msqX6m3SyOldRTQ6VdSsevpEbBilJ3T7Co4PMdLu02c=;
	b=j+n0I1LsvuuPvlbmENKdsISQD+LCrbBGZQfxiSK08IddWKtzfK20wtKyuzPvOIHc/ANr
	 /gn0J6gNSirfUxxqcRuhpMjZ3js+4V2cS91PZtbayGGcBIg/UwLKDd0aBPax9WrFk79um
	 rM3d6//owf4XMBT3RqOpzajip15/phOG3fZASEAjBk3zxUEzvNX9KG0QmR2G3jHeN2ISh
	 MWijuVvgmHMQSMcXuEzwzhRA1yCiKbYXOVrKCP+ngaeVIkiDFVnYmMF3Scb4hLM88BL6h
	 t0raTJXfZh2SaFgkY/89/i7l+CrpKn1x430Mx/oZCFHgRNDX0NiL40GfxkSTsON4F6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jsQdRdp0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F49606A332
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 15:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jsQdRdp0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E42C11F000D9;
	Sun, 20 Dec 2026 15:41:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797781305;
	bh=msqX6m3SyOldRTQ6VdSsevpEbBilJ3T7Co4PMdLu02c=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jsQdRdp0RrI82JrRCKyOfJ02woCI/D9/OvEmI4MS53lWiGx6Tg6CCAzA/Zu8GEWQC
	 JVPHUyePu4dAOfR6+AieS7GZES3y/rSTI3nLQtYtOZ5QJbxZDxKVI1EIZ84rb6EEPr
	 wWhCxnlm7EuPmuTGvnGQwRKtrldTrtpPNtCRdeSEcZW3snzvxAwJfknH250vS6T3GT
	 ilVBzxwSz2Kql4TCSGffegWUF3nswI61HJtOLwo7RgCV7kb7Tqvwxz2RHjBpTLFN/o
	 gpLrQTeL0R7rJSo1yv9eIX5XNPKBNM2yhRSaYxwCl9MRDVpcy8WbWtsNxH1f04Q7WB
	 G8J3XuvKRjkJA==
Date: Sun, 20 Dec 2026 07:41:44 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: mengyuanlou@net-swift.com, netdev@vger.kernel.org,
 jiawenwu@trustnetic.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org,
 duanqiangwen@net-swift.com, linglingzhang@net-swift.com
Subject: Re: [PATCH net-next v4 1/3] net: libwx: preserve queue stats across
 reconfiguration
Message-ID: <20261220074144.0733c30a@kernel.org>
In-Reply-To: <179772808712.3147.1062224198621724391@kernel.org>
References: <20261218064623.7307-2-mengyuanlou@net-swift.com>
	<179772808712.3147.1062224198621724391@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 20 Dec 2026 00:54:47 +0000 netdev-bot+sashiko@kernel.org wrote:
> > @@ -673,6 +680,7 @@ static int wx_clean_rx_irq(struct wx_q_vector *q_vector,
> >  {
> >  	unsigned int total_rx_bytes = 0, total_rx_packets = 0;
> >  	u16 cleaned_count = wx_desc_unused(rx_ring);
> > +	struct wx_rx_queue_stats rx_stats = {};
> >  
> >  	do {
> >  		struct wx_rx_buffer *rx_buffer;  
> 
> [Severity: Medium]
> Is u64_stats_t the right type for this per-poll accumulator? rx_stats
> lives on the stack of wx_clean_rx_irq() and no other context can see
> it. Because its fields are u64_stats_t, every update in the RX hot path
> still goes through local64_inc() or local64_add().
> 
> On 64-bit kernels that has a real cost. arm64 and riscv have no
> asm/local.h of their own, so include/asm-generic/local.h turns
> local_inc() and local_add() into atomic_long_inc() and
> atomic_long_add(). On x86_64, local_inc() is an incq on a memory
> operand, so the compiler cannot keep the counter in a register either.

Seems worth fixing. Please note that net-next is closing so v5 will
have to wait until second week of January.
-- 
pw-bot: cr
