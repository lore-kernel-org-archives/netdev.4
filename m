Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762436;
	b=C9xbIfJeQsTNLXFCcF8sBjywhRIPLhDZnn4sTmna24u1FSn0hQYByEQL/kN1V9TTSd3T
	 +Tu+I1hCvi8ftcK4KCui+boXDC7ejE4KTV1s0WSj2oP9XytTkiVrM2xFEYiQ/aFeJ9DtO
	 wcDBVtJ5b6ayUxYC3VChMxBOdum089aVrrC8uKUJMCssXX3gsg7aPE5OvpEpqXPbgaTFm
	 0u86PuQEu9IagQapRtCNqlX7Ce7ObUr1R7lPXO0JdKyDcNpt1Cbdh+ZmZKDepVcrJ+xua
	 EGzsQnCng9cIJVcKz2orFZyJ9YM1PgjktTX0hnxOVo7aLRBvTinnOOKwNZAXt5MejSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762436;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:Date:
	 From:To:Cc:Subject:Message-Id:In-Reply-To:References:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:
	 X-Virus-Status;
	bh=rRCIGAGZfZDlMVn7LNgjrvBuwWFUbs0rCI72Gi7IWVI=;
	b=s1T7Mya4kGoYtdyW93R+zPiJe3HkogJ/GA/CneSnhtDVC6fiZCPmGB4LG1dtZEdgPM3N
	 u/xm/wMBKYi+7cCkZyxxOuAr2FaC/Ny8KBKGTgBFDOam/kIwvLMZXvkbhy6j0gjpumlZF
	 25SOBzbaovdp7AYfTIhn83ymFnXZM5nJF7tZn2rvRNDBrVzxxaPN1Dw8fP3pITsIdeUKS
	 LVHxEAAaC7WaXE2BT1MmWgcmgpgtJDkRmz5SZuyz5dVeB2EYFsA07teInYSERRyJLFcaY
	 T4p7Ull9W+eRIqYhb/iY9cLm8DFhhPSuNAl+ZqgldZ/0cUpCOHiLgR8WWYzJWoDBMeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=iCaTFtsd;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=Jyyro40V;
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp-2015.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E72F2606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 20:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E72F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=iCaTFtsd;
	dkim=pass (2048-bit key, unprotected) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=Jyyro40V
Received: from smtpauth-2019-1.uniroma2.it (smtpauth.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 6B8Ke1aC030295;
	Tue, 8 Dec 2026 21:40:06 +0100
Received: from lubuntu-18.04 (unknown [160.80.103.126])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id 2CE731202CA;
	Tue,  8 Dec 2026 21:39:56 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1796762397; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rRCIGAGZfZDlMVn7LNgjrvBuwWFUbs0rCI72Gi7IWVI=;
	b=iCaTFtsdJoO3Uu2WH2bjvvHqf0GrTGtlefmX0HWNtagwOcPVPiSpSOxf11YmClOBkrOt8w
	rRkF/8SMEkO/x+Cw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1796762397; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rRCIGAGZfZDlMVn7LNgjrvBuwWFUbs0rCI72Gi7IWVI=;
	b=Jyyro40VpduXPjF0kFzQehX9soMihTT10sdNPZa4GgWdq9JhrvZeMlzOZHI484T7wHRe3+
	cEAiiRAykNN/66gUVPflhtSPw7a7HtOR2Z22s7XQAm+mMmtTyUsoscu7ne7yB433YHASLo
	eRUZWd8LvbmfvuAY2Yx/G3XplWG+TG5R8aez1f5MSC6kj4MfdoLxPqcLLK7pwPU+22YZdM
	VUkimqbDyuepPqMlsI+Dk5aOV0FXczKAmz4a/6/IhdBPHWkgAloTlet6aeGEe0rTK6EScg
	HVBPS2wKvlwbOwSyypND+59a+o5/ok8zJ9UHtDpWCWmRZAorOEEJ604D4g/3FA==
Date: Tue, 8 Dec 2026 21:39:55 +0100
From: Andrea Mayer <andrea.mayer@uniroma2.it>
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni
 <pabeni@redhat.com>,
        Willem de Bruijn <willemb@google.com>,
        David Ahern
 <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
        Simon Horman
 <horms@kernel.org>, netdev@vger.kernel.org,
        Kuniyuki Iwashima
 <kuniyu@google.com>,
        Alexander Aring <alex.aring@gmail.com>, Hui Peng
 <benquike@gmail.com>,
        Dickson Wu <dickson.wu@certik.com>, Sashiko
 <sashiko-bot@kernel.org>,
        Stefano Salsano <stefano.salsano@uniroma2.it>,
        Andrea Mayer <andrea@common-net.org>,
        Andrea Mayer
 <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net v2 2/2] ipv6: rpl: unclone the skb before modifying
 the packet
Message-Id: <20261208213955.ad269a6a6ef67597b6a3f2cb@uniroma2.it>
In-Reply-To: <axebsGU__VpjpxLY@fedora>
References: <20261206184514.38-1-andrea.mayer@uniroma2.it>
 <20261206184514.38-3-andrea.mayer@uniroma2.it>
 <axebsGU__VpjpxLY@fedora>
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

On Tue, 8 Dec 2026 13:54:56 +0800
Hangbin Liu <hangbin.liu@linux.dev> wrote:

> [snip]
>
> > Fix this by replacing the existing pskb_expand_head() with skb_cow(),
> > which also unclones a cloned skb, and still makes room for the new
> > header. After patch "ipv6: rpl: fix skb->csum updates in
> > ipv6_rpl_srh_rcv()", Segments Left and the destination address are
> > written into the packet after this call. On failure, the packet is
> > dropped with SKB_DROP_REASON_NOMEM.
>
> Would you please help explain why the "Segments Left and the destination
> address are written into the packet after this call"? Cause the code
> is upper the skb_cow(). Do you mean the change is after looped_back?
>
> [snip]

Hi Hangbin,
thanks for looking at the series.

The lines above skb_cow() that update Segments Left and the destination
address do not write into the packet. They write into the copies of the
SRH in buf (ohdr and chdr) and into addr (local variable):

ipv6_rpl_srh_rcv
  [...]
  +-> looped_back:
  |     [...]
  |     buf = kcalloc(...)           allocates buf, outside the packet
  |     [...]
  |     ohdr = (...)buf              points into buf
  |     ipv6_rpl_srh_decompress      writes ohdr
  |     ohdr->segments_left--        writes ohdr
  |     [...]
  |     chdr = (...)(buf + ...)      points into buf
  |     [...]
  |     addr = ohdr->rpl_segaddr[i]  writes addr
  |     ohdr->rpl_segaddr[i] = ...   writes ohdr
  |     ipv6_rpl_srh_compress        writes chdr, from ohdr
  |     [...]
  |     skb_cow                      unclones a cloned skb
  |     --------------------------------------------------------------
  |     [...]
  |     memcpy(..., chdr, ...)       writes the packet
  |     ipv6_hdr(skb)->daddr = addr  writes the packet
  |     [...]
  |     if (... IFF_LOOPBACK) {
  |             [...]
  +------------ goto looped_back

This does not depend on looped_back. On every pass, Segments Left and
the destination address are not written into the packet before
skb_cow().

Ciao,
Andrea
