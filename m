Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904863;
	b=DU4INMBxj0ila3cDCCGCNKrhk9wb7ebHtOFd8AM6Qw7CX+Qim7JgBKuivoxtSfj+dOLp
	 1Tl31Dz3o1Sq4SZgokiNwHJ75xkeusOMr1DKXkLHvBxx2xY0JSNDnUH+8TM96yxb+Mc9H
	 E/wcAdmLnmFmxTRxAsskSI4+ZV0z2x0sJ/Vg5bMqnhEpqOGMFX/MXSRNEGkeJqdvzcbS7
	 rJF0tQmbCV5XCsoRWIffUpaTQcsHxLbZSII8DXKDdPhlnNqvPDfzaqaWkF5CSm9cAG9xi
	 Q2V5ytMZCjEva+Hc5jMgIb8OdBTdsBkvws8HoGrxoCWnCCHdwqc5F2VO//n0d81sOLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904863;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:X-Clacks-Overhead:Message-ID:MIME-Version:
	 Content-Type;
	bh=z83Fm4W1gCJHFXYT6Qvb2RlfsdGc7JUkCsnD5gF/3Hc=;
	b=ezIjYH1cuHD5e5SxerYpV9Nke1YRxpXYN1gcXb18hjOegFqYZA4dEyaZ73VkDJhPjbaS
	 9qXXfoZHPagCzlsXEEDluKg2EKamM5ZFBbDvKPjwGaPhLZH7Yp5OJ6/f6uWI8bcPgWCS+
	 Pc6dEeMKXtBcgtyWeQobzj+GxrgXI1fTgCnNlo4507lgwNucOvopI+1mjLtT1b6CeCy3k
	 /0Bzx7xYB3FAO7dQInUGM1tf0LqJNphrLJ1zxDAveo2bHK747+ms87JhiItCOQcWnMETb
	 1Rivz4Tj30KadWM1Y24HXt8X0mm33g0vjNM7//lq34mLNO1aE3B3+Pu6e2yWDlSuSww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=BdPxD8iI;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A16A606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A16A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=BdPxD8iI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796904859; bh=meJiVU8GeokDAR6ht82Gr5THF8lf+MQPJBTU9xQ8p0c=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=BdPxD8iIK56fwEEDcRxicJ7wVVsV/V8gZHpJJyzmc+YDpOb1uepPwqCAx2DdK2RXJ
	 ll7BSJifA71rCPBLFDLN9Ut+j5YFu7iF/aJipfpJXzGD616X7jkIXO88zZEuR4NxhD
	 jfxeW0Mve4Mdn8cLijxeuHjB+ukZlOjlw+YDFE4a9xTKv2zXxW5Gvw30KIFwQ9JBJc
	 /i4l79kDWsFaziRvMrxPnNSDNErYMM8+F7ViNztMziujuz4ISHeWEmZiAOaU3fY/c/
	 1kG9AK1VEMgHR6508C6PW0bCiKoGsTT9R2EilWh7sOVWGFqXXqms2qfE4ytB90kOUc
	 DIzsixvGgSuvQ==
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
To: Jamal Hadi Salim <jhs@mojatatu.com>, netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Simon Horman <horms@kernel.org>, Jiri Pirko
 <jiri@resnulli.us>, Stephen Hemminger <stephen@networkplumber.org>,
 Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 cake@lists.bufferbloat.net, Victor Nogueira <victor@mojatatu.com>,
 =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, Sashiko
 <sashiko-bot@kernel.org>
Subject: Re: [PATCH net-next v17 4/4] net/sched: cake: resolve the flow only
 after the split is admitted
In-Reply-To: <QDISC-BA27.v17.r0.20261210000809-4@mojatatu.com>
References: <QDISC-BA27.v17.r0.20261210000809@mojatatu.com>
 <QDISC-BA27.v17.r0.20261210000809-4@mojatatu.com>
Date: Thu, 10 Dec 2026 13:14:19 +0100
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <87mrqds57o.fsf@toke.dk>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Jamal Hadi Salim <jhs@mojatatu.com> writes:

> The Fix: 3/4 bounds cake at enqueue, but a split can still grow the
> ancestors by the headers replicated per segment without passing their
> enqueue guard, so refuse such a split here.
>
> To make the refusal leave no state behind, segment before the flow is
> resolved: split cake_hash() into
> a side-effect-free key extraction (still on the original skb) and a
> resolution that runs only on admission.  This also stops a failed
> skb_gso_segment() from leaving the set-associative table updated for a
> packet that was dropped.
>
> A split an ancestor cannot absorb is refused, because
> qdisc_tree_reduce_backlog() would grow it without its enqueue guard
> seeing the sum.  The list is deferred to free so the tail segment's
> sock_wfree() never runs under the qdisc lock.
>
> Found by our review of an earlier revision of this series, and refined by
> Sashiko's reviews of the split path.
>
> Some context: tag every deferred segment with QDISC_DROP_OVERLIMIT --
> skb_gso_segment() keeps the control block at cb offset 32, aliasing the
> qdisc drop reason into every segment, so tagging only the head left the
> rest with a headroom-sized value. Read the flow mode once with READ_ONCE()
> so a concurrent cake_mq reconfiguration cannot extract and resolve in
> different modes.
>
> The reconciliation's length is signed, so the segment-sum subtraction
> cannot be mistaken for growth.
>
> Conditions to recreate the bug:
>   # Attach a held tun fd with TUNSETIFF(IFF_TUN | IFF_NO_PI |
>   # IFF_BACKPRESSURE) and never read it, so the tx queue stays stopped and
>   # the packets park in the root qdisc, then:
>   ip link set tun0 txqueuelen 32 up
>   ip addr add 10.99.0.1/24 dev tun0
>   # a stab overhead of 1048468 accounts each 92-byte packet at 1048560
>   # bytes.  4095 queued packets are already above QDISC_MAX_BACKLOG, so the
>   # enqueue guard drops the GSO skb before the split is tried; 4094
>   # packets leave 2162655 bytes below U32_MAX, and the split reserves
>   # 2 * max(segment sum, original length), so only a segment sum above
>   # 1081327 reaches the check and cake drops the whole list.  A 65000-byte
>   # UDP_SEGMENT payload with a 1400-byte segment size sums to 66316 bytes
>   # and passes.  Setup needs CAP_NET_ADMIN in a user namespace of its own
>   # (unshare -Urn); the payload itself does not.
>   tc qdisc add dev tun0 root handle 1: stab overhead 1048468 \
>       cake split-gso memlimit 512Mb
>   # Fill the queue to the window with 4094 92-byte frames (1048560
>   # accounted bytes each) and then send the split:
>   python3 -c 'import socket
> s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
> s.setsockopt(socket.SOL_SOCKET, socket.SO_SNDBUF, 33554432)
> for _ in range(4094):
>     s.sendto(b"A" * 64, ("10.99.0.2", 9))'
>   # The stab clamps qdisc_pkt_len() for the original to 1 MiB, so the
>   # split reserves 2 * max(segment sum, original length) = 2 * 1048576 =
>   # 2097152 bytes, leaving 65503 of the 2162655 below U32_MAX.  The
>   # example above (65000-byte payload, 66316 accounted bytes) is admitted
>   # by that slack.  A refusal needs a segment sum above 1081327 bytes.
>   # The clause is a defensive bound, not a proven one: the shape that can
>   # reach it is an encapsulated trusted TSO with a small inner MSS, where
>   # the initializer replicates outer and inner headers on every
> segment.

I tried parsing this multiple times, and failed. So:

> +		reserve = 2 * max_t(u64, slen, len);

Why the 2* ?

-Toke
