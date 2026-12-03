Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302282;
	b=Ik4lUb5ZxQhcr1cqI/z99x/SSOUukP65IxvmDqeTpR2GynlVCoFwvckn3zCfIkR+TSuW
	 xwC+5rPRwWaCQ2p9rbS7iCXem5i3/eL/1izNqJ6RU/N8FbIyuZTYLN1wqJ2CdZRy9BaZE
	 qS2i2Z+te+iDzO3OrzrL8kkZPMmY3qLdztbDbXIUx7fh1VmlLV4Mvpc3mdCXkxxvpLjvY
	 Pkfni2067/pUbQPmhvsK9agv4VhSWcl4sHtl+gbi8mnIq8JcwPiSomuhF9FY/QRyGn0QR
	 tbv4he57payPa9GcTydGzWLUgut44G9fmniIu3i6ma18pRzGPbPoDlD2zO1oUCapNLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302282;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=H0UQGldmc5FiUEyCgr1TkO9uDDls+fcBC48YNPhl5NY=;
	b=I1zN94XaffHaH4Fig7L4JZTWjl9gSWbY3U4AD4t5dWIE/wRDY5yCzxlSOYgTIP4YeZnW
	 rnAkFeyVXgIqx15FCQa3t4/539aYWcCo5H0EGNINhZjgrkLN6SvpwhnwPvcZ5uA/jzL6A
	 bi0NPkIXhDsvLCXLL0Z2e2YVCEJ6YFepclM1O5yVYQV2t3GkK3JePUsEw038WrgWK/5zX
	 d9SPLPA+hQYkS4bFA1WkqFTEVWN6/xOcPgEIP63w7KrunIYccrT+lEGKuHI8sYKfuPwZm
	 ZoCMMlLXTbzmcm6/8i6m3si/KLJEISorVb8CyoAixYzhB8gvh42ToNBhovHKmJP9Uuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eU17cYAP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C369606A32F
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 12:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eU17cYAP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 884FE1F0089A;
	Thu,  3 Dec 2026 12:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796302282;
	bh=H0UQGldmc5FiUEyCgr1TkO9uDDls+fcBC48YNPhl5NY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=eU17cYAPTM3her70Me4FhAdgnGgqE/H32JBZj/ExS8OCwiLLOA3EaOGSMMONb34/Z
	 UbFRrh4pa81EuDVDeU9A3CEe/vgDnOnvWEpA+NzC6aV08eNtF7rISg2ljKoiGs78rj
	 HAnnRskA9B6E2UnN8/T+6c+Dh/Y2k7Y46UyLkvnb3xWOw8toREV1Y2u87dThkTVBc2
	 dwsCyfdF/MLMdFsSD5nDNegmshscf2ZyJNvDv4McIKtw+YGhgcHEgoMl7PjmEI9lcC
	 KNo6vFmWUcj7Akx7v0IscwHe4i5qzttROhvhLaMqD0D8U28Uo6AbwDHZ9ZMLDk5uhK
	 vvLKQaASlXn2Q==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Maciej Fijalkowski <maciej.fijalkowski@intel.com>, netdev@vger.kernel.org
Cc: magnus.karlsson@intel.com, stfomichev@gmail.com, kuba@kernel.org,
 pabeni@redhat.com, tushar.vyavahare@intel.com, kerneljasonxing@gmail.com,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Subject: Re: [PATCH v6 net-next 00/15] selftests: net: adjust xskxceiver to
 drv-net
In-Reply-To: <20261127150527.1122049-1-maciej.fijalkowski@intel.com>
References: <20261127150527.1122049-1-maciej.fijalkowski@intel.com>
Date: Thu, 03 Dec 2026 13:51:19 +0100
Message-ID: <87v75a1q9k.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Maciej Fijalkowski <maciej.fijalkowski@intel.com> writes:

> [0] moved the AF_XDP test suite from selftests/bpf to selftests/net.
> This series hooks it up to drv-net, so that it runs over veth in SW CI
> and on a NIC in HW CI; so far our HW runs have been manual. We keep the
> existing xskxceiver cases rather than start from scratch.
>
> xskxceiver ran the RX and TX sides of a case as two threads of one
> process. drv-net needs a process per side, so each endpoint becomes a
> process of its own, and the two talk over xsk_peer, a small TCP control
> channel: READY separates the steps, PROGRESS paces TX by what RX has
> consumed, ABORT stops the peer after a failure, and SKIP makes the peer
> skip a case that its endpoint skips.
>
> drivers/net/xsk.py runs each case between a local and a remote
> endpoint. The remote one is always an SKB-mode xskxceiver, so the remote
> needs no zero-copy support, and both ends share the packet generation
> and validation of the cases.
> - Without NETIF, they run over a veth pair, the remote end in a
>   namespace, with the local endpoint receiving in SKB and DRV mode
>   (skb_<case> and drv_<case> variants).
> - With NETIF, the local endpoint runs in zero-copy mode once per role
>   that xskxceiver -l lists for the case (rx_<case> and tx_<case>), e.g.
>   rx_SEND_RECEIVE tests ice_clean_rx_irq_zc() and tx_SEND_RECEIVE
>   ice_xmit_zc(). ntuple rules steer the test flow to the AF_XDP queue.
> Every case also runs with the local endpoint busy polling. The single
> interface (loopback) mode is removed.
>
> Over veth, the cases that cannot pass are expected failures without
> being run: XDP_ADJUST_TAIL_SHRINK_MULTI_BUFF and the XDP_ADJUST_TAIL_GROW
> cases, which hit veth and generic XDP limits, and
> HW_SW_{MIN,MAX}_RING_SIZE, as veth has no rings. We can keep them, drop
> them or run them on HW only. The UNALIGNED cases are expected failures
> without huge pages.
>
> Patch 1 fixes a stack overrun, 2-4 prepare the split, 5-8 make the
> endpoints separate processes and remove test_xsk.sh, 9-12 adapt the
> endpoints to two hosts and list the roles of each case, 13-14 prepare
> NetDrvEpEnv for veth, and 15 adds xsk.py.
>
> Known issues:
> - On ice, the RSS reset over netlink fails without [1], which NIPA
>   already carries.
> - BIDIRECTIONAL, STAT_RX_DROPPED and TX_QUEUE_CONSUMER do not run on
>   HW. I think BIDIRECTIONAL can go, as the rx_ and tx_ variants cover
>   both directions.

This passed the NIPA run, right? It would be nice to get it run AF_XDP,
so we can start adding all the missing testcases! ;-) Are there any big
blockers on this version? Or is it good enough so we can start iterating
on the tests?

FWIW, for the two patches, and the series:

Reviewed-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>


