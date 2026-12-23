Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038662;
	b=UwFWfolxzFUMNhDZ4dVTRpJkvX2z2gUlB7Faoc3GY3hQv1NUg1pSbbJIw+D9SkanqU/i
	 3MeVUyrow1damBWA6W79dOMWH8TAl++FOO8qGLQ5a+e1tBuaSQh6uP/eahPpz7OstX8DN
	 PQ+Ongv8w4jDygBqfYer0lS5pC8Lw3JBqvY4IOQwGMNfh0Io9FEAp8msarW1C/4bpKXJ6
	 uAR1a42OXSlSxgPW6b1K7GmmJUbFjVoZm191xW9PQVQY6UKUi8gWwPx2xFngaCdt6IP3m
	 ONraYdzpsuzN/rAjDztoafGGDMS60x0KDhCOopC+GT9aUz57cMnxDEfliWmImO8NhJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038662;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:Date:
	 From:To:Cc:Subject:Message-Id:In-Reply-To:References:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:
	 X-Virus-Status;
	bh=+3W8vn37g5AUg4EPMk3q7YSUCInE8Yqr/Mp9DukXWAk=;
	b=VIbq4a+vAjitpw4ay7r1aWUt19uE0wquOI+94A6fQ/YcxyROFE6CVeBzfwEzXSs4XaFu
	 36DXM4eANSauAb3jfMgfE1yjsyWJHc5xlen714JHxrQQz4ah2kz/ukLfUVpp3lBPnC3D3
	 KlhwSQ/2VHK8h7dABN7FkfTWO9il8p3hMD4JBgW4J582+jCogeMhp3NETkMoZL/T1QVg9
	 wPNLxwdQpKK+/ITiOfpU+R/JVSvLV8A7DyOCh2EwukKg36h0YQVX6489CKm/8V6nfHeWV
	 XYBvTBffOJ80kpeCJv40C0TSE8Z9BDV1kzzui/02BjMchwCqKzUuN0T4GE77NY9HcIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=ELP3fsdp;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=Vi29S8q4;
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 576EE606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 15:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 576EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=ELP3fsdp;
	dkim=pass (2048-bit key, unprotected) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=Vi29S8q4
Received: from smtpauth-2019-1.uniroma2.it (smtpauth.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 6BNFAMKL031314;
	Wed, 23 Dec 2026 16:10:27 +0100
Received: from lubuntu-18.04 (unknown [160.80.103.126])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id 7B4FE12296B;
	Wed, 23 Dec 2026 16:10:15 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1798038615; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+3W8vn37g5AUg4EPMk3q7YSUCInE8Yqr/Mp9DukXWAk=;
	b=ELP3fsdpspv8gAhyAN8DYnsujAcy2ak9Acodw/AUoeA4x9H/fh+ElQ4h/Z94HOtY4PuyB2
	dETxF61/P9i1RvCA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1798038615; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+3W8vn37g5AUg4EPMk3q7YSUCInE8Yqr/Mp9DukXWAk=;
	b=Vi29S8q4MA19/JPP+KgRDR4hVwOAXRUfwUsKoAV83EpGmboM0LI21ma3FPNOsdrCKrpqk+
	ufp9Fu1LTPJAYaKeUxZo/tMD8hIZ+PoS/xUP6K+07UkjZOA5T8z29JsNcvMVMtL6UeRCrB
	Hqh5rwZrm3CAWqoLPu+GQnRQkogtjRvgbWmIBvsVLmRzK9gRId2bLMj3YJJKKEmZijryKp
	laDWv3Kmx/63p6GQVgghi9Jsg/Yj3FydZZesrk4Wjm6jyPrDL7Ea3v7lTNQhJI47mRCpY4
	c0uiM9kDxr10WZeG2CRvqsUUxtcPS6NUYfbR3/R4RTezxWPjMMniz78qCkrnNA==
Date: Wed, 23 Dec 2026 16:10:15 +0100
From: Andrea Mayer <andrea.mayer@uniroma2.it>
To: Hangbin Liu <hangbin.liu@linux.dev>,
        Justin Iurman
 <justin.iurman@gmail.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
        horms@kernel.org, liuhangbin@kylinos.cn, stefano.salsano@uniroma2.it,
        Andrea Mayer
 <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net v3 2/2] seg6: drop the packet if no outer source
 address is available
Message-Id: <20261223161015.36e75421f3bcecbcfc6f4874@uniroma2.it>
In-Reply-To: <aysjHkHR42bmDnR1@fedora>
References: <20261218160850.12793-1-justin.iurman@gmail.com>
 <20261218160850.12793-3-justin.iurman@gmail.com>
 <aysjHkHR42bmDnR1@fedora>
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

On Wed, Dec 23, 2026 at 09:25:50AM +0800, Hangbin Liu wrote:
> Hi Justin,
> On Fri, Dec 18, 2026 at 05:08:50PM +0100, Justin Iurman wrote:
>
> [snip]
>
> > @@ -251,12 +260,18 @@ static int seg6_do_srh_encap_red(struct sk_buff *skb,
> >  	int hdrlen = ipv6_optlen(osrh);
> >  	int red_tlv_offset, tlv_offset;
> >  	struct ipv6_sr_hdr *isrh;
> > +	struct in6_addr saddr;
> >  	bool skip_srh = false;
> >  	__be32 flowlabel;
> >  	int tot_len, err;
> >  	int red_hdrlen;
> >  	int tlvs_len;
> >  
> > +	err = set_tun_src(net, dev, &osrh->segments[first_seg], &saddr,
> > +			  route_tunsrc);
> > +	if (unlikely(err))
> > +		return err;
> > +
> >  	if (first_seg > 0) {
> >  		red_hdrlen = hdrlen - sizeof(struct in6_addr);
> >  	} else {
>
> [snip]
>
> > @@ -340,7 +354,6 @@ static int seg6_do_srh_encap_red(struct sk_buff *skb,
> >  
> >  srcaddr:
> >  	isrh->nexthdr = proto;
> > -	set_tun_src(net, dev, &hdr->daddr, &hdr->saddr, route_tunsrc);
>
> Nit: The label could be renamed since we have set src addr.
>
> [snip]

Hi Hangbin,

fair point, thanks. The label used to have the set_tun_src() call
under it, and this patch moves that call to the top. A better name
can be picked now.

Justin, if you agree, it would be nice to have the rename in this
patch. You can keep my Reviewed-by.

Many thanks,
Andrea
