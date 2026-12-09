Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796775276;
	b=yk+Q0GE5OLb5IDHq0J+CW/qQl6LqMjTguWFmE9PQJe5SbY1zNdnnWbfGOu6R3rd1nTS/
	 wb9w9WXUV080Yg0nIjGgiAcoLA9ABEk6YOpLVMihgMUYRTntLknRSvp/K2QfeiYG5CjQp
	 XZ108u+Ic4Gm0yPO3mzNxdiIpfh+UkkE36QCE4nf3LyLKesm9JKCPwBBjTuIHZAXoRrOU
	 BzU4zXjU5UNkXtQ+JOtaucOxY1k98UZboRbBzOTxk97uqpZ7P+Ad4CixH99r4FFdrYHdF
	 r5h1SEIZhWiCkcDP5APY7ZKccc+qE/HBwf841osT0SVDNfw1ZAETmny1hDgnwafrd5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775276;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VVrYWsiK+0aeBvkSGvfp0HwpS6sxTrkxQ6AtNvPxP3c=;
	b=bDUDkUFs1bLcdZ3XoZt3osOp9/cz10DAC4I6OUz/vO1cRwgSD0DmTovh9pfcdL4U9YgP
	 2x6lbhgTrhqWc/sjrtEUQXWiweGsODh85dxB7B7saz36CR1iUg3lS6+AmHld8WxpjnIXI
	 Y7Bp3UOe33zWu3kFBXjiPIEpu9w4cMGEc54F9j/Pr9LhbVoY5/lK0BmSCd6+Qsth5TOs7
	 /HAwg9Hj8t2kGdxYOu4lDiJks3F9uXzHAWYh0Sl4RXHyxlNzYdqIyWAb0b1BPxDMllUa1
	 oP7N3zpRX526uywNPVR0L4T7oWrSo3VsLQtvxdIH8pXt71bjfSdsEvLE1rsvUnr/9Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+gkWYau;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CDD606A32F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 00:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+gkWYau
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 143541F00936;
	Wed,  9 Dec 2026 00:14:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796775275;
	bh=VVrYWsiK+0aeBvkSGvfp0HwpS6sxTrkxQ6AtNvPxP3c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=H+gkWYauV/njoziAJcVLpFrfV8Wx8L8uXu2+F1ec84TssqhrUlyjiTIUG45xyqHnZ
	 eDIPQHuBInO7veVz5msZRX0DlcvyH4dNLrbPA65H4VaczEPK8o+2giDtWSVU520B7k
	 xCQyMED2P8h+9VlDsSp2q6TNpFMEL8R8X7CqIwd1sMKq3G2SEOzdSgz6U1Pqsr2o4E
	 26F3BzgI+D1lDaJwzJeFCDplj+V+pWmAmYDMXM7WWCKZOocKyY9lhMsTaZx6azrzbA
	 zYVM/Rrb7483ZJYrv0N8U7+dVC3GKKtqfY/tHZ7kW6FxBY6FJWFg6PlFcnoH2D7ky+
	 JGVq8EX9hrWGw==
Subject: Re: [PATCH net-next v2 4/4] net/sched: sch_cake: skip the dissection
 for a packet of an active flow
From: netdev-bot+sashiko@kernel.org
To: julius@bairaktaris.de
Cc: toke@toke.dk, netdev@vger.kernel.org, jhs@mojatatu.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, victor@mojatatu.com
Date: Wed, 09 Dec 2026 00:14:34 +0000
Message-ID: <179677527466.3148.3013502397833250393@kernel.org>
In-Reply-To: <20261205151156.2702805-5-julius@bairaktaris.de>
References: <20261205151156.2702805-5-julius@bairaktaris.de>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message argues for a performance change, but its only
  number was taken before the change: "the dissection and the two host…

--

net/sched: sch_cake: skip the dissection for a packet of an active flow

This patch changes cake_hash() so it can skip flow dissection and the two
host hash computations. It does this when the skb carries an L4 hash and
the flow already holds an active queue in its set. In nat mode the
conntrack tuple is now looked up before dissection, and packets that have
a tuple still take the full path.

> In a perf profile of a shaped download on a Xiaomi AX3600 (IPQ8074,
> OpenWrt's 6.18 kernel) before this change, the dissection and the two
> host hashes took 736 of 11380 cycles per received packet (one profile).

[Severity: Low]
Could the commit message also include a measurement taken after the
change? The only number given is from before the patch. It shows what the
dissection costs, but not how much of that cost is saved.

It would also help to know which flow mode the profile used. Was nat
enabled, did the received skbs have l4_hash set, and what was the
IPv4/IPv6 mix? The new shortcut in cake_hash() is:

	if (hash_flows && use_skbhash && !nat_found &&
	    (!hash_hosts || cake_flow_active(q, skb->hash)))
		goto skip_hash;

In nat mode, nat_found comes from cake_nat_lookup()->nf_ct_get_tuple_skb(),
which resolves to nf_conntrack_get_tuple_skb().

The skb may have no attached ct, for example when ingress is redirected to
an IFB before netfilter PREROUTING. In that case the function falls back
to nf_ct_get_tuplepr() and nf_conntrack_find_get(). It still returns true
for an established tracked IPv4 connection.

Consider an IPv4 NAT router using "nat dual-dsthost" or "nat dual-srchost",
a common OpenWrt SQM setup. Wouldn't most packets there still run
skb_flow_dissect_flow_keys() and both flow_hash_from_keys() calls, as they
did before the patch?

The message does say that a packet with a tuple takes the full path. Without
the profiled configuration and an after number, though, it isn't clear
whether the 736 cycles are recovered on the profiled setup. netdev usually
expects before and after numbers for performance-only patches.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205151156.2702805-1-julius%40bairaktaris.de
