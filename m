Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300285;
	b=3bkB948BYKW9WifFJmamDHjj6HzaXN/VethoGUGSnq/Hwimi1co/EajXZlaK103oIHsD
	 5g0azldbf2bIYohDrHAPB34CC6w5twFRRN1hD8yEVshI/TW6yNqyAyvVgOtYRhhEOngw7
	 gEq2ZSSLW8bJR5T7UzKiZQ7+/+ZX1qnamtMi09CUhTyuIOm1yPps1IVdRCQwkQM+Lc8Ic
	 7qsCYPuFAu0kMPkPwD0MC8dQAK/swhIHi1cyIQnOCnmx03Uyi0+jZo9YzsZ8qD40Qfph8
	 JGfKTCUQbbWeV6saNyr9AOW8tmmPdiMY1uypYWF5n7cF6fiaLrX/HPj7fOn3U2QIJhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300285;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Organization:From:In-Reply-To:
	 References:To:Cc:Subject:MIME-Version:Content-Type:Content-ID:
	 Content-Transfer-Encoding:Date:Message-ID:X-Scanned-By;
	bh=/BGfqMBa4oYIfp06BWjUhcMWz+PC+Z8+c79VsrBtWjE=;
	b=dfqXuxV9RcWRp/I4Mlm77u5aI/l2OvarQD4smE4cNgFFDfNZsEyh5NlV98JjYTJrX+E2
	 0pU0KzgMkKWmHY1xVpBvU5YYhqTeokXt3TbceFBTADY1KgXBsYbzGfaxREpc8NEdrAogi
	 2UAildxKrniQqoX1pblSJZ5uH0zWziYX6jgUWJnEkZ7reKKxq5AetQCF6FXiD997ZBcdC
	 Jnb3zloi5DI0pr7weMEZlTao+ix+Y4/pXekNoIRI6zCb/fmdcZhB6UtPQ7sIJFC8tf8RC
	 rJrYVR+gTr1N0VhdrQllf4VJnotyjy7ErBjLHlurCKPX4teqXf84jgM0E5Cdkc7u9KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bdZX9Yhl;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D10606A32C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 12:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56D10606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bdZX9Yhl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796300283;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/BGfqMBa4oYIfp06BWjUhcMWz+PC+Z8+c79VsrBtWjE=;
	b=bdZX9YhlNe12rS686CM7umwMmeOF6jIj/tG4yV5wYsVWRTIha5n0KxmJqLAdyJATsRSXGO
	xk/r2H2Rb6RWUiQaFv533WcM7Jra/GiDrXEU+b+PYXw5QIM/Gkg1gj9b+KmDfUCdlou6Vo
	h+mgH8a0nSWD7wk5Qer8iyq6q21iaOU=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-593-kmMQRVMXMRWSkNPtQjlFgQ-1; Thu,
 3 Dec 2026 12:17:58 +0000
X-MC-Unique: kmMQRVMXMRWSkNPtQjlFgQ-1
X-Mimecast-MFC-AGG-ID: kmMQRVMXMRWSkNPtQjlFgQ_1796300276
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B41A0187A3C8;
	Thu,  3 Dec 2026 12:17:55 +0000 (UTC)
Received: from dhowells-thinkpadp1gen8.rmtgb.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 55EDF3001D3D;
	Thu,  3 Dec 2026 12:17:52 +0000 (UTC)
Organization: Red Hat UK Ltd. Registered Address: Red Hat UK Ltd, Amberley
	Place, 107-111 Peascod Street, Windsor, Berkshire, SI4 1TE, United
	Kingdom.
	Registered in England and Wales under Company Registration No. 3798903
From: David Howells <dhowells@redhat.com>
In-Reply-To: <20261125071652.56790-1-juny24602@gmail.com>
References: <20261125071652.56790-1-juny24602@gmail.com>
To: Jun Yang <juny24602@gmail.com>
Cc: dhowells@redhat.com, marc.dionne@auristor.com, davem@davemloft.net,
    edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
    horms@kernel.org, linux-afs@lists.infradead.org,
    netdev@vger.kernel.org, junvyyang@tencent.com, corvus@tencent.com,
    stable@kernel.org
Subject: Re: [PATCH net] rxrpc: Fix kvec overflow when padding a path-MTU probe ACK
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-ID: <1157001.1796300271.1@dhowells-thinkpadp1gen8.rmtgb.csb>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 12:17:51 +0000
Message-ID: <1157002.1796300271@dhowells-thinkpadp1gen8.rmtgb.csb>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

Jun Yang <juny24602@gmail.com> wrote:

> From: Jun Yang <junvyyang@tencent.com>
> =

> rxrpc_send_ACK() pads a PMTUD PING ACK out to call->peer->pmtud_trial +
> sizeof(struct rxrpc_wire_header) by appending one PAGE_SIZE zeropage kve=
c
> per page.  The table it fills is call->local->kvec[], sized
> 1 + RXRPC_MAX_NR_JUMBO =3D=3D 47 entries so that it can also hold a
> maximum-size jumbo DATA packet.  rxrpc_alloc_ack() has already used thre=
e
> entries, so only 44 zeropage entries fit, and the loop has no upper
> bound: a probe larger than 44 * PAGE_SIZE writes past the end of the
> rxrpc_local allocation.
> =

> pmtud_trial can be driven that large because rxrpc_assess_MTU_size()
> takes the peer MTU straight from dst_mtu().  An IPv4 output XFRM policy
> with an unresolvable ESP template makes xfrm_lookup_route() return a
> blackhole dst; ipv4_blackhole_route() points it at the loopback device
> and dst_blackhole_mtu() returns dst_dev(dst)->mtu without the
> IP_MAX_MTU clamp that ip_dst_mtu_maybe_forward() applies to ordinary
> IPv4 dsts.  With loopback's MTU raised inside a netns,
> peer->pmtud_bad =3D if_mtu - hdrsize + 1 becomes huge and the probe sear=
ch
> in rxrpc_input_probe_for_pmtud() moves pmtud_trial far beyond 64K.
> =

> The XFRM policy only has to match the sport 7001 / dport 7000 that
> rxrpc_assess_MTU_size() hardcodes, so it blackholes the route assessment
> without affecting the call's own packets.  CAP_NET_ADMIN in a new netns
> is enough, which an unprivileged user obtains with
> unshare(CLONE_NEWUSER|CLONE_NEWNET).
> =

> Clamp the route MTU to the maximum size of an IP datagram in
> rxrpc_assess_MTU_size(), which keeps pmtud_bad bounded, and skip the
> probe altogether in rxrpc_send_ACK() if its padding would not fit the
> kvec table.
> =

> BUG: KASAN: slab-out-of-bounds in rxrpc_send_ACK (net/rxrpc/output.c:333=
)
> Write of size 8 at addr ffff8880312f3630 by task krxrpcio/0/10441
> =

> Call Trace:
>  rxrpc_send_ACK (net/rxrpc/output.c:333)
>  rxrpc_input_call_event (net/rxrpc/call_event.c:484)
> =

> Fixes: eeaedc5449d9 ("rxrpc: Implement path-MTU probing using padded PIN=
G ACKs (RFC8899)")
> Cc: stable@kernel.org
> Reported-by: TencentOS Corvus AI <corvus@tencent.com>
> Signed-off-by: Jun Yang <junvyyang@tencent.com>

Acked-by: David Howells <dhowells@redhat.com>

