Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025786;
	b=q8csF6bEzwMDB/+78z5iUcwRqTEvel5MJjdo/o3ZV1VnHe8Attoxgk8ToBGo9nsD+w62
	 V2TuEsF6eLvZSf+l3Jx+GlaH/gHNO9A0XHpsqOQIILgzuYvvoPUenW4IFcTrGW6OImjLS
	 VILDPiG7cLwonSd+qZvFlwdXG/+OC9UVKjQrPOXMA9OMpfN8X/zJCf4akRQ02sreI2+Yx
	 202OwyRKBBIgmKt/e01yQld+p16er3BtOGM5wEWq+02r7xa4thDm1zth0uBmW5+dKjMHV
	 B1NbA/t+lCSD7mNsNEzkq+BdLwFQwc2S4WBeBbrnMmlAP+Q9JpvxHq868mojYAjJvag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=dbEj607RMIQmbyViqzdHTzcAm2ITenfYO8bUBkledxg=;
	b=ZBmNN/HYRMC6tIbaGVNs/DWCnkQfcvr5ICiVC7qxbQIwGHWM0wjV5yo3yxhFvng7gKHT
	 +l5++7kSo6L3ggFcenQsmEo6mX7r4PqOFeSX+pSeowWaA0k2slDvKsZk4hJZIn9QUKgHM
	 hO+NcQvZwBv4wjBKWx1lNx9UYVybE+8JU2zGu5ooDz4/P6/X5o9mzxpBJz4Mf3ofOM0+3
	 DZnyhdBu8e/gE8LXtMjuCfHTgbQp7Odz04xDRKAjFsB1lscjGc8PHNb82wiMWvuV9ohb/
	 A4vxZHjiwbqKCxcS/VlxweMfp2HCQ2PHji5aDJHlVokNeHw6EvA/AafmitamYrY6vmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZEEI91Jc;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFBC606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEFBC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZEEI91Jc
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f33438950so297989985a.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797025785; x=1797630585; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dbEj607RMIQmbyViqzdHTzcAm2ITenfYO8bUBkledxg=;
        b=ZEEI91Jcfu1rtyCdv4P5p5VJpVqmj9yBsE2DSDTw8olC7CIM/CBfad8UwPWv66Aqp5
         7iPHPaGAMznSmKTBJkd2IHmF46rL6BfACtO/cp4vMXrb0AJ9quddtq8dX24l2BPzMF6q
         pOTQwiz+ClOsnf+rdoYuWlEz3N5l0vUsIF1JYN2xXICJkqPbyjTpXkqPE6nJiKWGJ7RU
         BRFC6rsfD+s7ROsl4b4HMxaboOa5rDr6R8DHNcfbKovhsxzZrrRrwJyCKDFSIBW/LOL5
         hPlTW9D5ysbKU5N2/pOaVWnqN34aI+hMPB8cF73Uad8Xf1THlNtQCvEPfqC1dHRKyB3q
         Pnug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025785; x=1797630585;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dbEj607RMIQmbyViqzdHTzcAm2ITenfYO8bUBkledxg=;
        b=0NAWlyS/A/1BBnvEgfPjvpEgTYiyLpQKJ759x4QTezLkQIP6nGisHeosQk6sCvXjBP
         KBuD/rKb/LqUY3BmZkx9P1V65r+9ZntL9d1LudILUuG5UXAftdI2xMhQ5YI4BdBkoJ6a
         A8E9Fta+O4O+/nioOYJB8jdVQHe2UdPy9NYnkkjhPdAlCpfMkyhL60kJsiCSjwMbVnie
         0ICpUvpOx9tBtK5Pom/EhWdv0QmyvRglMxhmGAGo4mpnGLiq8f3bqrqBWZFU3gHmMCnk
         gTvvQsrNyxslsXow0mIBDEuKHGK8tmNUgL/gJ3iSu1Yq9XclOsZFHzSL86u4Ejm6j3jf
         RO0Q==
X-Gm-Message-State: APuU4Z89zVM9yMyk8gNkvZ2hkCBcPdrQfKtoXge42XEhZ58NStmEQod/
	6cJRYF4bAILc8r0NaOku5r/eIpmzez5Z/gPT5FvA/vMfXau3CA0aOLy+aUO8XcLXjcY/Fo1hScw
	gnJzKhMLOsQ==
X-Received: from qkbe23-n1.prod.google.com ([2002:a05:620a:a417:10b0:94a:d31f:b75c])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:1a18:b0:949:6530:8170
 with SMTP id af79cd13be357-94ae6d823a7mr686365685a.16.1797025784572; Fri, 11
 Dec 2026 13:49:44 -0800 (PST)
Date: Fri, 11 Dec 2026 16:49:43 -0500
In-Reply-To: <CAD++jLnEAs4e4k-wExtDjEkZLvB7ARS2UmSObWe6K_m_A9iwBA@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261205-gemini-ethernet-fixes-3-v10-0-9edd2057429c@kernel.org> <CAD++jLnEAs4e4k-wExtDjEkZLvB7ARS2UmSObWe6K_m_A9iwBA@mail.gmail.com>
Message-ID: <willemb.3778a78534494@google.com>
Subject: Re: [PATCH net-next v10 00/14] net: ethernet: cortina: Fix Gemini RX
 buffer management
From: Willem de Bruijn <willemb@google.com>
To: Linus Walleij <linusw@kernel.org>, Hans Ulli Kroll <ulli.kroll@googlemail.com>, 
	Willem de Bruijn <willemb@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"=?UTF-8?B?TWljaGHFgiBNaXJvc8WCYXc=?=" <mirq-linux@rere.qmqm.pl>, Myeonghun Pak <mhun512@gmail.com>, 
	Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Linus Walleij wrote:
> On Sat, Dec 5, 2026 at 10:46=E2=80=AFPM Linus Walleij <linusw@kernel.org>=
 wrote:
>=20
> > The Gemini ethernet uses a custom software free queue shared by both
> > ports. Its page metadata, DMA mappings and fragment references are not
> > managed consistently as pages move through the free queue and RX queues=
.
>=20
> I have replied to Sashikos comments on the patches and I think these are
> good to go.
>=20
> If the problem is that the long patch series stress out the network maint=
ainers,
> I can resort to simply sending one patch at a time and then send the next
> once the previous is merged. Does this help?

In general smaller series can help expedite. Not needed to do this
here now. It's already at v10 and most remaining comments are small
and target a few patches.

Six Sashiko Medium findings remain unaddressed at Patch
14/14: in Patch 2/14 Gemini uses external mdio-gpio (not built-in MDIO),
so please bound -EPROBE_DEFER to reach irq_only and defer
register_netdevice() until both ports publish; in Patch 7/14 are the
four issues (slot exhaustion logging/handling, GFP_KERNEL fill on open,
kvzalloc_objs for freeq_pages, and skipping full SWFQ teardown on
unchanged open) resolved by Patches 8-14?

pw-bot: cr
