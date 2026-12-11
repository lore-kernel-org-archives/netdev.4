Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993913;
	b=T2dm411C3xgQYdWOBDsp8I0eK4nUBC6+NQ1oAkX+yo41+T0ynmDhDNJSxhLCKTWiWQRO
	 FliHQAlv7t0fJMqLNletCKEPzH2DMwpzGZbchelttFkh9VqusBjH0BEjfzpayrf/pigcW
	 mH6H91TIf7k8aroD04ZNM96BQMgG67rZ9X5bVgGwZfE30rIg/BFRVGYKhJkGvy3DanMuU
	 SNoy5CzolLwp7EXM7IgRxJ3l0K9QtFoGRx8yiAeFC/YfoBWs5MxHcWh49HWmz23YuAsyO
	 4SHU9Ome3QyyFH8eItZxuhcdK1u31OOkHF3Rc+OlbFVASzSMZN+9vlueQqOk0q83Q6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993913;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=84RQzpJm8ul47YwofD1bMSzhiCAmmwqBT8MD9aTVhQ0=;
	b=wxEFLnzd2BDmWJ0M6GSMuNaZRiFSf5SUYZAX9SODRUKXgEaCprK3B8b5KEiI6Bwf7dfe
	 9I2RG52P2l69Cp6vmzfBO1Ef/aNnIpXGS++T2k6EsavIh+jPc6hhfCjhO0o2p6wEGggCA
	 EXXnGaNRmmB5GY/utWmcJfAtIB3xrYXP2/TzeF0cOxic3yIFOTefRWtTsIsBDMYBUh1Fs
	 9D4+tlx7p0qlwPGfI7h7P05pxgqVJ1Fb4F8JmUtLx8AUBHPCI1E9KOLh+nXVGh62pm7MJ
	 83mFu0BaFY6B9ilvYsGQlzqaHG1IhGQ8yqjIXeK4Q/oSWkpjFVkCsvzNp1fjMLlnGWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hmEX4QeW;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94223606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94223606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hmEX4QeW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796993911;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=84RQzpJm8ul47YwofD1bMSzhiCAmmwqBT8MD9aTVhQ0=;
	b=hmEX4QeWOiLaVg4F9zi43PsHkfYRyUQ1ckYL+AKzGZB6Se5oknlmFkOarQAeMAG1GHR8KQ
	plop900TIGiuj+Ep8xQ5STAEiZ4EGxGeaoj4UMeQmq5Kk6FZRrrYXvlhHj/sUCs4pPhBPY
	fQX8jTvd4Nybl8/1By097AmzsaFoDvU=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-66-f9fZpB9oN2y06FEDpyqb2w-1; Fri,
 11 Dec 2026 12:58:26 +0000
X-MC-Unique: f9fZpB9oN2y06FEDpyqb2w-1
X-Mimecast-MFC-AGG-ID: f9fZpB9oN2y06FEDpyqb2w_1796993904
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C7F6819560BC;
	Fri, 11 Dec 2026 12:58:23 +0000 (UTC)
Received: from jbenc-thinkpadp1gen4i.rmtcz.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 92348180047A;
	Fri, 11 Dec 2026 12:58:19 +0000 (UTC)
Date: Fri, 11 Dec 2026 13:58:17 +0100
From: Jiri Benc <jbenc@redhat.com>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: netdev-bot+sashiko@kernel.org, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel
 <idosch@nvidia.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
 <horms@kernel.org>, Ilya Maximets <i.maximets@ovn.org>, Edward Cree
 <ecree@solarflare.com>, Edward Cree <ecree.xilinx@gmail.com>, Julius
 Bairaktaris <julius@bairaktaris.de>, netdev@vger.kernel.org
Subject: Re: [PATCH net] ip_tunnel: clear inner_protocol on decapsulation
Message-ID: <20261211135817.78425c74@jbenc-thinkpadp1gen4i.rmtcz.csb>
In-Reply-To: <179691125356.2317279.2129787103248758828@gmail.com>
References: <179643988093.2222342.18243841781566981638@gmail.com>
	<179680550482.3148.3977482052125443948@kernel.org>
	<179691125356.2317279.2129787103248758828@gmail.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

On Thu, 10 Dec 2026 23:00:53 +0900, Kyuwon Cho wrote:
> Right. ipv6_srh_rcv(), ipv6_rpl_srh_rcv(), the BPF End.DT6 action and
> the bpf_skb_adjust_room() decap all leave inner_protocol behind, and so
> does xfrm. Clearing it at every decap site does not scale; the next
> decap path would bring the bug back.

Why it wouldn't scale? If the contract is keep inner_protocol
reflecting the current skb state, it obviously means that on decap, you
have to adjust it.

That said, I can't really say what the contract is. The problem is lack
of clear documentation about what the inner fields mean and how and
when they're supposed to be updated. From what I see, the problem looks
deeper; such rules are not only undocumented, they don't exist. We need
to design the rules and adjust the code; until we do that, we're just
piling band-aids.

> Given the above, I'd drop this patch and fix it where the MPLS inner
> record is written instead:
> 
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -6800,7 +6800,7 @@ int skb_mpls_push(struct sk_buff *skb, __be32 mpls_lse, __be16 mpls_proto,
> -	if (!skb->inner_protocol) {
> +	if (!skb->inner_protocol || !eth_p_mpls(skb->protocol)) {
>  		skb_set_inner_network_header(skb, skb_network_offset(skb));
>  		skb_set_inner_protocol(skb, skb->protocol);
>  	}
> 
> Since cbe7e76d94f5 ("openvswitch: Fix GSO with multiple MPLS label."),
> inner_protocol != 0 has served as a proxy for "a label is already
> pushed", so that a second push keeps the first push's record. Every
> stale source so far (mpls_forward(), nested IPIP, and the SRv6, RPL,
> BPF and xfrm decap paths above) reaches skb_mpls_push() with a non-MPLS
> skb->protocol and a leftover inner_protocol, and each one breaks that
> proxy. skb_mpls_push() already refuses encapsulated skbs, so with a
> non-MPLS protocol there is no label stack whose record could be worth
> keeping. A received MPLS packet with inner_protocol == 0 behaves as
> today, and the excess POP_MPLS case, where skb->protocol stays MPLS, is
> what Lin's v2 handles. With only this line on net, the nested IPIP
> reproducer no longer triggers.
> 
> Ilya, Jiri: you both preferred fixing the code that leaves the bad
> offset behind over guarding where it is used. Is this acceptable to
> you? I see it as the producer of the MPLS inner record deciding whether
> a record already exists, rather than a check at a point of use: it
> writes the right offset regardless of what an earlier layer left, and
> outside skb->encapsulation only MPLS reads these fields. If you would
> rather keep the fixes at each decap site, I'll do that instead.

Your proposal looks reasonable to me. I'm afraid we'll still get more of
these nevertheless; without clear rules, we don't really have the full
picture of how the different tunnels interact with each other.

Thanks,

 Jiri

