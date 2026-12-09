Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786542;
	b=Qq9OZs8VMmbAud8KUHGONnB/E0NBCKFHAgq9pebTX/twzMv5bt5Uu5+Am7tMizEFIhTK
	 rUkqmOmkouXsl6HjHgSJp5ns23LNouXZ/GrU3XbI5gq69aFVOE7j6gwB33nJT1oLh3WhP
	 vfjgNE2epG4j4ARXxbHlOGBUhsqBUf59a75HTJwQLzsrLBvO8GSr2TzgPQYs2HFD5S1mm
	 4dr5pNNpkAjcawvyzRSJh8zVpTdw3H3FgLrnZIP9aJ0jXinDxJUDxBZwBpxcU8VyCZSi+
	 w+7z/ZBZUJ+4d9fMfyDcvEwULxong/co2ovGaql0FXM4iR5QZ5omT8X+wCme/X2gHMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786542;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:Date:
	 From:To:Cc:Subject:Message-Id:In-Reply-To:References:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:
	 X-Virus-Status;
	bh=xdob3BHFWfsq5f88nFRLiIe9mJ7+q65tMrub8P95RWE=;
	b=xOp2G1b9X6nBkN63bD17UNA/8HXr5DezmMwee2EeHVIeUD50VmEjGTGTd+6khFTiUByv
	 9k6qRQGJP0i8r0U1s3cbpr5FxDMISc8fnJuj7UCFbfZtaUn+cdnF4f29ofF0weUQKmQnD
	 WqO40LUjAp3Ka33RAGgqc8+53/JLOJ2y0iLys5VgmFxuybL5Z+fdQmvR/mJDhKHIW53yE
	 483VoLbPSn5+CI5KqT+YuvQRvJe1EfqpPwq+At6plYe0P6rq602oC7LY82NL2HEVVTVlH
	 KQIAeLL37+JQa/l6WWiwHX0iQcteDAnvSVhYQrQt4ZRc77rZGKz+nLscowm5blA6tTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=T1wt9o8j;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=PW23+lDq;
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp-2015.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ECE2A606A320
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECE2A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=T1wt9o8j;
	dkim=pass (2048-bit key, unprotected) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=PW23+lDq
Received: from smtpauth-2019-1.uniroma2.it (smtpauth-2019-1.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 6B93LdE0011065;
	Wed, 9 Dec 2026 04:21:44 +0100
Received: from lubuntu-18.04 (unknown [160.80.103.126])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id 67E5D1202CA;
	Wed,  9 Dec 2026 04:21:34 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1796786494; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xdob3BHFWfsq5f88nFRLiIe9mJ7+q65tMrub8P95RWE=;
	b=T1wt9o8j/7IpQIyjPZgLqepYLnV9mKq4FgsIL6B/5cP5knd0/TkvK0ILsmO9SdjHB/VJKU
	/eola1d6OSrg6EDQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1796786494; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xdob3BHFWfsq5f88nFRLiIe9mJ7+q65tMrub8P95RWE=;
	b=PW23+lDqXeZrpDF2jaSKE3ZO11jvdoUD+WUkW7FAtoGmJj5fKMkZ5Mhg0A6x062N0UrELI
	jX+lUtgSnpPl1hnBz+HA3BG59C4HvgHgQrcOMhkBTrBUn032K/EGZyMWSSLWeEHBFhJm9u
	uAKerfA+58xM3Tc6vUivJwICz3Xm2Zs0ra3TpNRp0749UDC2sBP+lC6CMviBBWYUHcPKzd
	tSeE8U6PtIg5EOgRgQPOI2aA5//cvdPCky978yUYD293FWs7Zt5hb0WIaV5/pEync6FYOa
	w+zxx3kqpagaIekFECg6aqfeH9Y+soIYHYp0yyQAx6yZy2tYbri05/imHK8jhQ==
Date: Wed, 9 Dec 2026 04:21:34 +0100
From: Andrea Mayer <andrea.mayer@uniroma2.it>
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, willemb@google.com, horms@kernel.org,
        david.lebrun@uclouvain.be, alex.aring@gmail.com,
        Gabriel Goller
 <g.goller@proxmox.com>,
        Stefano Salsano <stefano.salsano@uniroma2.it>,
        Andrea Mayer <andrea@common-net.org>,
        Andrea Mayer
 <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net] ipv6: avoid recursive routing header processing for
 VRF-local routes
Message-Id: <20261209042134.70225e5685275bb0c6ecef59@uniroma2.it>
In-Reply-To: <20261205-ipv6-srh-vrf2-v1-1-422e7756101c@certik.com>
References: <20261205-ipv6-srh-vrf2-v1-1-422e7756101c@certik.com>
X-Mailer: Sylpheed 3.5.1 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: clamav-milter 0.100.0 at smtp-2015
X-Virus-Status: Clean

On Sat, 05 Dec 2026 02:39:41 +0000
Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org> wrote:

> From: Dickson Wu <dickson.wu@certik.com>
>
> When an SRH segment names a local address on a VRF slave,
> ip6_rt_get_dev_rcu() uses the VRF master as the route device while
> ip6_rt_init_dst() sets its input handler to ip6_input().
> ipv6_srh_rcv() recognizes local delivery only from IFF_LOOPBACK, so it
> calls dst_input(), which re-enters the routing header receiver for each
> remaining segment. ipv6_rpl_srh_rcv() has the same path.
>
> On systems allowing unprivileged user namespaces, an unprivileged user
> can create this setup and send a 127-segment SRH, overflowing the
> kernel stack and panicking the host. An SRv6-enabled VRF slave can
> receive the packet from a peer as well.
>
> Take the existing iterative path when the route's input handler is
> ip6_input(), while retaining the loopback test. Local addresses outside
> a VRF already take this path, because ip6_rt_get_dev_rcu() gives their
> routes the loopback device; VRF-local routes get the VRF master instead
> and miss it. This applies the existing hop-limit check to VRF-local
> segments in both receivers. Before decrementing Hop Limit, invalidate a
> CHECKSUM_COMPLETE receive checksum so the transport layer recomputes it
> from the changed packet.
>
> A reproducer is available on request.
>
> Fixes: 1ababeba4a21 ("ipv6: implement dataplane support for rthdr type 4 (Segment Routing Header)")
> Fixes: 8610c7c6e3bd ("net: ipv6: add support for rpl sr exthdr")
> Signed-off-by: Dickson Wu <dickson.wu@certik.com>
> [snip]

Hi Dickson,

thanks for the patch. I could reproduce the recursion here, and with
the patch applied I no longer see it in my tests.

In a VRF, the patch changes what LOCAL_IN sees. Today it sees the
packet at each local segment, with the patch only once, as outside a
VRF. Input rules on the destination address no longer match the later
segments. I checked it with a drop rule and an NFQUEUE rule.

I think it would be worth considering a fix for the recursion that
keeps the current LOCAL_IN behavior in a VRF. If the change is wanted,
it might be better as a separate patch, maybe for net-next, rather
than as a side effect of the fix, since it is visible to user space.
What do you think?

Thanks,
Andrea

P.S. My RPL series [1] changes the same Hop Limit block of
ipv6_rpl_srh_rcv(). It conflicts with your patch there.

[1] https://lore.kernel.org/netdev/20261206184514.38-1-andrea.mayer@uniroma2.it/
