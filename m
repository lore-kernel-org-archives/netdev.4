Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719067;
	b=ABg92UReufMXy7CM3okOETSCQvofhdAigUp5YKcTGX0xTlhrr3UP2x1VvxAprua4R50C
	 Raw8JMySb7c63431T3p2lSYc6sPvqPRbiLjSR6o7JVoa0ppTBq6m0zMsEb+exU7CbNYMW
	 8kWAcvhNR7n3Dca5kA0TKz3ilbKVyNODqvczUFVF8Ow/FnizsqUCfPFDXeV0qlmVDxh8J
	 oyKvNjTYPxlasNDPXU9+Sp04nHu5WfvuQNVzm7i2XI6ZYYg4hEiHl6ue35zPMsXL58nnd
	 x/6ZXZaZ/pHgBtjwSYDCE8O8KS8ITMKZNGnLhndagLugs4a6yqbrwvI2sUArM8ljz+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719067;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uQtMKiLF1bn9jnXrVvFHmN1cpCgirZA8Wet9bo4yeBI=;
	b=FO/vyOcgnUIB7+5R1oYm9F8mqe7enK6Lf2I8Km0XMHc06s5ojNAP/QFdJuwsgzALz+eO
	 5ZSjK9mk5mNT9O07LuWPBb15b1uwq693BBXivv8PEgnVCuVItH7jbDHmgn45MkNqy5elX
	 3kF8RdkGm1VtQj/xq3eEx3XB+F9yTLjeSyPh46Bu5CEF8jlZJJPuIQQazauCFfs/R/krj
	 q0rdj1I6uyR6qm1X5d3P2/2zjht2APMAGWCMCPWhJmYGNu74/L1YhrBl9z+5TZ5R+Msj3
	 P6MfU3x32GdYFXp5vvzTV/Z/tOt30kjRz2Q3pebfmJSuYnZXLPQqz9Ut3zAfk/UGCeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="B/bsmwGY";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="SW/Pa7Ey";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D5F606A68B
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 08:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55D5F606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=B/bsmwGY;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SW/Pa7Ey
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796719066;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uQtMKiLF1bn9jnXrVvFHmN1cpCgirZA8Wet9bo4yeBI=;
	b=B/bsmwGYoQxaGI2UaKkS4nasd8DZa602gUJQx+Wdl6/3XGWLC/sxhhVLfcdTHkpZlppuWI
	n7W0kw7Ivi2t6STvflu+3/9mTZZEAZrMS/9xvoxKQS28dbG0nB1vnIk+JRB0m99n4ScGiR
	MZjTCOtLc09/I0qCWkDZNnYeSAQfZ0o=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-189-2HKysojmN1qrvVKFi65kLw-1; Tue, 8 Dec 2026 08:37:44 +0000
X-MC-Unique: 2HKysojmN1qrvVKFi65kLw-1
X-Mimecast-MFC-AGG-ID: 2HKysojmN1qrvVKFi65kLw_1796719063
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4d9d71cae48so1509850f8f.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 00:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796719063; x=1797323863; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uQtMKiLF1bn9jnXrVvFHmN1cpCgirZA8Wet9bo4yeBI=;
        b=SW/Pa7Ey+4pJWVRUfvyTvWheQbTajsn+SjLy8jILe4DF9/JwbhRiGvq3kEQU08EZXL
         /Upj8uhpWvSL8uBwq4bX3WhY5H1pIH2A3FCZNWtD/t4BZOga397bWKNnR7zr7Cw4V36+
         clbnuK8j0HF+hFOlF57mET7IeJJ+27Q3/v3+3yJlbg2AOtupeKyog2+oZwWqgFVN9IdN
         GYiapz4P9Y7gTHP01Tdr63przLwB37wEapbBbeDOgeRHrXwemqW9rMgCdcx/VejOlZP+
         7HqTtx99OHyG4HoDygXyE6vY9npudcfrv8qvIqIFVvLsj78yL03dzanp0k2hplK12yH0
         LVJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796719063; x=1797323863;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uQtMKiLF1bn9jnXrVvFHmN1cpCgirZA8Wet9bo4yeBI=;
        b=ljD+3Q8h5qCi9CeM0D1PeIpsfhNn9LdhToP5aLo3xWeOciRof0cEHED0iYkDHyoL1H
         Mp++MBkJrxd4yehodUrCRYgRrLBJludVqsjAoSS09b43K/c99Qito8B2hXVSlw8+VCG1
         Yp59OopuDCNMss4Kx78k2D2pQ39xzX74Vbuglt2Z+cAz9op2ce3Gid2iOU0NwaVQ578e
         mg5+dua9Zd+c8FIRrnl5+YjvCuTM24FYS5korVsWDBDdEQogLgFTgD5uWsvGm++KEG/B
         k3yq+xJnCpVJXE6DiQvENM22yREqrAKGW/Ufmb2zSpkYg58l9+iuJwDtoFjZrStiOpAi
         Na6w==
X-Forwarded-Encrypted: i=1; AL+hErFBTNqPDHBtQrONaDM6DaC9UrETfqMA7w1wtrHZ11x2yt7D08eYHLKLV6PLk3Tou4/621AzyPk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VpLa5BDEi15yeFjM/x8efinSC7u8PmEW+U5MhGCKDlo2NS8tX
	wqEQDOrYg+AJSmoTG0ykCUqLMaXv4dsOAY2I2NyHHKBnfTk1/o99rT7F1RXCG5XOk1cfUfBHLaf
	kJjdPwl+18z1d8PzEyqGuQnHhVE3ozSDAZDBH4lLzeqKV7ekH5yEWN3meIg==
X-Gm-Gg: AZFdTZfd491TAu4dm457PHXFcsfKPaEKvx6d6SrMyidYJ6X6f/jlzv5Gs05mo0xo+++
	655vTX5wZxAEMCU2Ek78VtMdQXXlhEhU3cTmhs4RaT6DacCB2FO1AGA+j/9ijXjs7djwJAppGlU
	hEyzYSGORy86tRrBLirN4OfqdbADzwJhvIZ3HiybD0wK6L3KGlo8CCak8/68SGCCbPo6cnaJwiP
	E0W5m4JLMku1qxaL0b2xjFmlMPORQzbfKLrRXEiE9Nbl99HZF/AI1kQ9Nr5i+6sJGuwR4czocSD
	byXAkAic+8j+kazw5dKVGtk55jLnQ3fPmF3nETniy2Q2X59tYwgwlV+oAhHZE/I5R2uF0QlfLZ5
	Ipa7P8EJTNLH5S6nnmBLwSueuVNS0F018lII5TviU
X-Received: by 2002:a05:600c:3b04:b0:4bb:db77:2a5f with SMTP id 5b1f17b1804b1-4bbeb8bcf84mr248607765e9.28.1796719062910;
        Tue, 08 Dec 2026 00:37:42 -0800 (PST)
X-Received: by 2002:a05:600c:3b04:b0:4bb:db77:2a5f with SMTP id 5b1f17b1804b1-4bbeb8bcf84mr248607385e9.28.1796719062489;
        Tue, 08 Dec 2026 00:37:42 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dbf82ff3adsm9147676f8f.19.2026.12.08.00.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:37:41 -0800 (PST)
Date: Tue, 8 Dec 2026 03:37:38 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: Jiaming Fan <fan.jiaming@hotmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Yunjian Wang <wangyunjian@huawei.com>,
	Zhao Gongyi <zhaogongyi@bytedance.com>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/2] vhost_net: do not spin on TX errors that a retry
 cannot fix
Message-ID: <20261208033649-mutt-send-email-mst@kernel.org>
References: <20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com>
 <20261207085801-mutt-send-email-mst@kernel.org>
 <20261208024322.10786-1-yanhaishuang@cmss.chinamobile.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208024322.10786-1-yanhaishuang@cmss.chinamobile.com>

On Mon, Dec 07, 2026 at 06:43:20PM -0800, Haishuang Yan wrote:
> [Resending with the lists on Cc, the first copy reached Michael only.]
> 
> On Mon, Dec 07, 2026 at 08:58:01AM -0500, Michael S. Tsirkin wrote:
> > So we are trading a ton of performance for ... what exactly?
> >
> > You send a ton of bad packets, break your networking. Why is this an issue?
> 
> Fair point for patch 1. It costs throughput in exactly the case the
> retry was added for, and the case it fixes only hurts the guest that
> sends the oversized frame. As Jiaming pointed out, Zhao Gongyi's tun
> patch [1] makes tun reject such a frame with -EMSGSIZE, which both
> handle_tx_copy() and handle_tx_zerocopy() already drop. So I will drop
> patch 1.
> 
> Patch 2 has no such cost: -ENOMEM still falls back to the single packet
> path, and only -EINVAL/-EFAULT from vhost_net_build_xdp() are dropped.
> The reason I still think it is worth having is that the same malformed
> header is handled differently depending on sndbuf. With a limited
> sndbuf, tun returns -EINVAL and vhost drops the packet. With the
> default unlimited sndbuf (XDP batching), the descriptor is put back and
> retried forever, so a single bad packet, e.g. from a guest driver bug,
> stops that TX queue until the device is reset, and the worker spins
> meanwhile. The guest only hurts itself, agreed, but the batching mode
> should not turn a dropped packet into a dead queue.

Why not? It might make debugging easier.

> If that is acceptable, I will send v2 with patch 2 alone (also fixing
> the missing \n Jiaming noticed and the now unneeded vhost_tx_batch()
> call before the drop).
> 
> [1] https://lore.kernel.org/netdev/20261129020508.70428-1-zhaogongyi@bytedance.com/
> 
> --
> Haishuang
> 
