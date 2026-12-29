Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798554123;
	b=bfnC2r81CC/Dp3mZJYpJXjDRfPJUDIoMc7Bpdz+ri8Jl1r9KgfSi2FAJylZhGL4WAm3P
	 c1DjUbnrEgZpquou7/SiozWhnV2Azskz5E5Kbdk8L4HPsf3QsY0nPCbE2bFR1ehbfXe/O
	 3FIJhuhT7JLiUTPoURCx+/AqEn4fFahxHhK0eiNqaIKx0+Nvjf+j/mQHuYzvW5HDsCnJW
	 UQRbknM56E0d7ovpqVEoD1K5p8lcEPkXCvc3XwSmt6krw/bZyZtMssNl9UtavxLrvJU/V
	 2V27CwUN99xohka8OHI6POlAP8UUMg0qLNuTbdcI8mTs0wqfPxXFPEdHwSGWRpPHUew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=2nDNMpesCKf/VKzjA+KSCa7uyQcwyv9kSXX0O5e3F1o=;
	b=V/NV1z2rFXM9o3T8SbFR/mWSvTwXNMzUSMvxh+WWrH6+bV77Bfr0+PY6JaS+2aVqAmeo
	 3XE3DvqTjboOyPF287k4LmC1Yhxa3ZCXm4YLQRRszD54a2e1X104Bgkxwc8ErEo36atfC
	 WoIHuQ36ISw4TOBD1yHgueIcMe0qUFnGBtWqpD7YzXNKojoQ8ChnikJ7kwvW/Ts+FBF8E
	 7ka6qBimFBVLP65tpbhEgl/iASGqCOTcOPmUcq458frRIDLj4ArdHIXvIMbsTmuK+So3i
	 LYq6Qcld5Ok33YjZk1g8uMp0KrdPT9cdVvWA9aFRFvWlqcAZb+huaQynRDEUzPGYVNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uPqeo6X3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23CC8606A686
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 14:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23CC8606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uPqeo6X3
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-7324cbf4783so3762823eaf.2
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 06:22:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798554122; cv=none;
        d=google.com; s=arc-20260327;
        b=O8w7X2/nYMwzQqgYa4+vuUaNuTCV3J9tuNB6A6rK2AXWfWJH+oIaUCeVBmc8Ik180/
         2oA9gEp4KHI5aRHWpkGO47g60mBP9fAx8zjSyEjBQIeaamw72kyB8ZFFugWLGw8VDK5j
         0+wMa+UfOlw4pq5U6bcUGRcKWRetO1fmXKuSVEM9IqRbsKdiMi4NthuZIuixS8Fkjf9W
         Xp0Wu7Q2w8TPaaSBo08kPRRVZ+sjzaVZGuRSoLzZsHWqGfJKY683omz3eHiXBMGbn7YM
         5FxQK+afQakptD5S85lib8nJRIpYTGjvcMOP8DiywlnaZIPaDnOred4J/zRgMdIfc9t7
         xtWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=2nDNMpesCKf/VKzjA+KSCa7uyQcwyv9kSXX0O5e3F1o=;
        fh=FzbyDSzzdLbpbGIJpL2Bzd/p30YIggZJmpz/MR4LRiY=;
        b=K707N9lp+bJEMTqef1ROQl30LaGZ7iP2yn367VQ7KDBWrdKKAi/oqIyQKZPHPXU8i5
         NcQsYNyHdKxl+rJTh7UTLvaTMzmbDKTXCU6I+QSfm4BhUmOolhbyeyYWSvwLrauUc7Kj
         IQURIdotRZtHWgiW2b5OrV6uRl8cbNNPBzXytxv3LvRsqhy+1W6+uim38+0nl/BLBXIe
         2r25CMxXRNz4RSLXcAIACy0m97S6NbUq99gAZnS01hECgZU6peEN4S2YgQ0xSz4YCMlw
         btGqjd24hHGnhGvDX9g9ns6vtftxXIkg2prXvpEN2aGiqc+Rt8mQFYZSkEUTeHufuI52
         Gv/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798554122; x=1799158922; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2nDNMpesCKf/VKzjA+KSCa7uyQcwyv9kSXX0O5e3F1o=;
        b=uPqeo6X3bgVFqgvl73BbCa5eCNtMcAgRtaId2X467wsSek3xmBni9H2noj1GhnnANS
         XLLYwJ4lfRYwYw16ySO+Ubrzioh6kOAJLNcPLx4rpCeZHCiRMhkYdCx+fi6ed8HgXHOm
         dLjv0mBP0HdLxZM4AyqdH9FlPy3heWmVSaXlKT7LUdp20o4uDY/3ttf3iNRqdq+RdsQe
         liSnB8bvgGndViQGCa+b88z59nhBaOuFhRgSyIeb6GgQaosVdwW5h0mxShHhpMkcgWsy
         kfMR8pD7kWWuSWMMD+KxQOZgScKq5zVBu21EeoJz6IDLfNNRKWE8WJ4tC+iIO9+wkVpe
         4cRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554122; x=1799158922;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2nDNMpesCKf/VKzjA+KSCa7uyQcwyv9kSXX0O5e3F1o=;
        b=xVE7WoduTQsHEuhC5s9Bq856JcjXrvQ6dFN0PT3EEyUeppOIxxEtrK2vFpDzLwQUJh
         K7hEPTYxvsPPYwUpFfu0Lzrej+Z4OTsP8oGwGR8CaoTPnT8AoN7aBgvXonxfiVpBUnBs
         dWNZIKqbgjj5lXiR+1WIEEsl48wwteQQ96ybvsbBjCAnoXQ2YJwS985IZnPG2WWc+8LD
         NZKqysTSxcVRdS8SNgiGYUXMibVrJxHbIrqhM3ULVO/O/RU+73Oh0r/UFXSsu9M+tAe9
         G0dNnPRLct7DYE5Kq/IC2HSMSI9aAhSxG/7/WCZVaCcJLeDPvRJ3OIrpcon5wWRnn7Sd
         nJXA==
X-Gm-Message-State: AB4q+uEpAurzj7nsOs1GsM3b2xRBfldoxkj3erw3XkFEw8PERTXUWnds
	HeBslaFq6oD2dthuZjf2ptRs8cOqMFqlFEdTbBhe0l37OFnoru2yhSXzz65lr7nbmdF9ixOfkz+
	Y1tydXjIt2pIr8nEW4V3AfE1eJE4/PJI=
X-Gm-Gg: AZFdTZecxHOdiRuSBot39Dg9E9LY+dzvDQ7AnK9M7aXJD4Bv8hLX2ZX1FMbK3yGKXcd
	GXwgizvLJ6CltO6iItcsFRcrOioMWU+tvp5ksVHaauekvR2zcUlI7/rMTSW3+6RypzNJsg392oT
	Ticy+fL7CVgN+rbz7z8UhmShzQ+5AClyM6Et7NzAsHoFDG4aoaMWLH58AYZBWU885CMar27g1ps
	FEAfBaHbbnhFz592B5gouPdFdeddv47Bg4E9DozKJ9PUmLW6boq+ZIvDLpoTVF40mw9lhSREm6b
	HMEK1SPRbbhKHLkRpTBJYAx4qUMHjk6YQ8glT9rfX28cRcQZ8uHvLWYgkS6xqxNC8PHIcSuuyIG
	C3mOBvJKnDzKSsiCFfAUXGgoWluz/CRtMVGzykf9+FkDItZdgBsKaUg==
X-Received: by 2002:a05:6820:c2ce:10b0:71c:56b4:c0a2 with SMTP id
 006d021491bc7-73ac8a1658emr12446949eaf.82.1798554121777; Tue, 29 Dec 2026
 06:22:01 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223065811.94575-1-michele.dionisio@gmail.com>
 <20261223065811.94575-2-michele.dionisio@gmail.com> <20261226123109.GA3435677@shredder>
 <CAFwEtmqWtShTzyC+e5qg8gNv9+3zXTrvwS+06iP0uynRvV-ZuQ@mail.gmail.com>
 <CAFwEtmq4_MMmn43nAbrcS2WL58GCeXyd6=XxwfNivuM=5ONf+Q@mail.gmail.com> <20261229132721.GA849684@shredder>
In-Reply-To: <20261229132721.GA849684@shredder>
From: Michele Dionisio <michele.dionisio@gmail.com>
Date: Tue, 29 Dec 2026 15:21:51 +0100
X-Gm-Features: Aa3M54pt_sZJ9ZUQqwVbLApLWxI0eI11NsaWt2btDbt98wkP59S05xkJEGsRPrc
Message-ID: <CAFwEtmop_8Yb1K=KzOsnLxLQzvU+-Kd6GAc1gdwsTiqeuhDvWw@mail.gmail.com>
Subject: Re: [PATCH net 1/2] net: arp: let broadcast replies to our requests
 confirm reachability
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Content-Type: text/plain; charset="UTF-8"

OK, v2 will check the prefix only. I will post it when net-next opens.

Thanks,
Michele

Il giorno mar 29 dic 2026 alle ore 14:27 Ido Schimmel
<idosch@nvidia.com> ha scritto:
>
> On Mon, Dec 28, 2026 at 12:42:31PM +0100, Michele Dionisio wrote:
> > > Let's limit to link-local IPs which is consistent with RFC 3927 and
> > > limits the damage an attacker can cause given that the gateway address
> > > is usually not a link-local one.
> >
> > I answered too quickly in my previous mail, sorry. I agree with the limit,
> > but I would like to check with you how to tell that an address is
> > link-local.
> >
> > I have a v2 ready that adds ipv4_is_linklocal_169() to the check:
> >
> > return skb->pkt_type == PACKET_BROADCAST &&
> >       ipv4_is_linklocal_169(sip) && tha &&
> >       !memcmp(tha, dev->dev_addr, dev->addr_len);
> >
> > It works, but I don't like having the address range hardcoded here. I
> > would prefer a slightly more complex check, based on how the receiving
> > device is configured: the sender IP address must be in the subnet of an
> > address with scope link on that device. Instead of
> > ipv4_is_linklocal_169(sip), it would be:
> >
> > in_dev_for_each_ifa_rcu(ifa, in_dev)
> > if (ifa->ifa_scope == RT_SCOPE_LINK &&
> >    inet_ifa_match(sip, ifa))
> > return true;
> >
> > A gateway outside that subnet stays protected, as with the prefix, even if
> > the device has both a routable and a link-local address. The check also
> > covers subnets that the administrator configured as link-local in another
> > range, and it is consistent with the sysctl of my RFC series [1], which
> > uses the scope to decide when to broadcast a reply.
> >
> > The drawback is that it does not cover a host whose 169.254 address was
> > added without scope link, or that has only a routable address. Accepting
> > either the prefix or the scope would cover these too.
> >
> > Which one do you prefer: the scope, the prefix, or both? If it is the
> > prefix only, v2 is ready as it is.
>
> Prefix only. It's consistent with the RFC which only mentions link-local
> addresses:
>
> "All ARP packets (*replies* as well as requests) that contain a Link-
> Local 'sender IP address' MUST be sent using link-layer broadcast
> instead of link-layer unicast".
