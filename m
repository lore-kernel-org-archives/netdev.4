Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310655;
	b=iim5/YFw8zW8VhzSUmPLYZJdIZZk7Quj1T6STg78lvlqEt61eFEp3jbw48L/ZC+4FGR0
	 XNxAwzFYlRi5x4kqppEvwFHmDw4ofbxuhJGfhq2iAtaCaGOBV24dyBtnMWegLYSFwoj7Y
	 latAY1Z+N1/pXpCu6rqBbw0R7LBiIPsoLpEVTHYa1nk0MbmCSbIgIMPIYVwr1Bjim8bzd
	 1g1qpjq8QJI3b51ybtj8CnwHABzwKOxcTNpmRVFx39YbOLC+mLEq9Nl9ezgyCpUjBd5MR
	 I1SEY85/saGz5gMbs1gmHwBgWnT0cpGeLaDGJi+lnvcMiBWJcINoZ82Bvt5zpY3w9gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310655;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=aBrgnzb2IroDkhen0jhn9hNLfHQT6R964cynSrt5WCc=;
	b=SO6sOAAIu5Xy0vFjLCEocx8SxbYcjMkC+/IeLi58yNsrCwY31YRFDZbVrq2sApgRT/kx
	 NvVhcthQtLwapVGujohMWpBw9uagWijIs9Gw9ODwamr2YCfuO8QDKnHQP3fQps93gC/RL
	 uTDBk0NGGTOg102JQjlVpjwnad3L3YlnCDsQyhnFsON7MGT/Svz+WdC1jDmpQKc1zs/IY
	 2EAhMS59F1OXK199RGSye5phjEuHu68Mnb4uPGDrPUzjlI7AL2JCIOnx7D5iS1d3FIzlW
	 B7MD/uiNPOJ2DHU+8522RPsqNyqXqVvYLboQRnL0HjeauAc4LbvhCBTsWfkHDIoljog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=Uv5XMxt7;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Pete5n7O;
	arc=none smtp.remote-ip=103.168.172.136
Received: from flow-a1-smtp.messagingengine.com (flow-a1-smtp.messagingengine.com [103.168.172.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7740A606A32C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 15:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7740A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=Uv5XMxt7;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Pete5n7O
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 5DC021380365
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 10:10:53 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 03 Dec 2026 10:10:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796310653;
	 x=1796314253; bh=aBrgnzb2IroDkhen0jhn9hNLfHQT6R964cynSrt5WCc=; b=
	Uv5XMxt7UrWYpV4IgVfmEoqBxraVG/Rrv2u3Lj+m92hgXp6mKkBwW6hU6D9jnkbv
	UxeMM12iI89H2xjyjfkr9VCTPZOenfCj1rHUB4UYqk8qvlYZ4ohDcZbsw5xKN1Qd
	d4FI4f5jvCtx1TG8UzWygW+VLLoxP+OWNGBUMWriaRYXBv5YhfS+/W6FdD3RBn98
	mOn+FaKowmFbODKSAD5vYhS4QEUVhkKTE51me94gmRWijobDq0YAQLQ9ZT/4waBf
	OJ6fzXvCXlyiOA6JY+fP34uuIJJuyi9GCnt8ttH4QRCa5si2jgfNmiqHA6obyEYZ
	l7AWrIjc1joaRNn1jFv5tw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796310653; x=
	1796314253; bh=aBrgnzb2IroDkhen0jhn9hNLfHQT6R964cynSrt5WCc=; b=P
	ete5n7OoC3zGG9BHdVgwGmiinjScMNCtw20s7ntYMd5y7kHHp8UbKQXR1BHgXKpC
	U6nlhY+esSZs/yaQ/bv8Q78dPY00GMBh30QHh3RsZMjpiTPxH9lHekzdwubQdfnU
	3xBr+yAHND3j9scmnqDEYqnMv1blLFEW0Xx7neBBopa0F88HsJHuZ6UENugyQ/6d
	z7yqbwVYjJl1++lR5tNbNVKqwJsrjQerwQIw7ZzMhQeQwgojXdXAjv/XeyDQbI6O
	qjYi9lbX32i/GMNcFD7Aj0eiBPpi+/4RxNxkB1bu8xbudlCoqQLyO48gDG+3KrWP
	5pL/GMTOmD6aDjOCnmTzQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796310653; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:N0PjLa8XJLEuqEuaYHJ1aZJAuqWaBr3KuF7mHBMyFFFXTGN
	QLXVBhQB1X8u4K7E49Po0R7fK1b551FQhH17xCD2NfAPRO57LeuhIYT4tvawb7jn
	LYVxP5l30DNI74AYKX8X13QISWSTt+edTsfZ8zG5uChTWOZMX079lo2g+SG+ItQQ
	u8FL4y2P9dbnbl9KU0+bftamFWFUThhQCz8zJqS3axiBvjXu7pzR8C4NYr+pqGia
	t9XpVzApZV+JVQhqocux7Ter453qxk88UmLIlh6VRQI0vkV9mf40UIIZghP5DEGN
	Z+zWNUtKmgiEgQpe54AawXq7sXoN9WTGI3CaPAQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:WCJVTqWwMuVk+AtBKUxnBbHpOD00NvQaeiAOCm1ZrXI=:TrjqiXzTlsAbn1hpDmYBSH1T03pgRjC1xX9DXbkm4Sw=;
X-ME-Sender: <xms:fIYRa-9TKlR0xoY3mfCNVKyKsZgU5sH4n5yWC0nEYnhb9x6HqVtKlA>
    <xme:fIYRa5hKUVtflwjSoe-_tl-cJ-oEeJ7P9trLOt90w7BKf_VW3XE5fKvEgWXhXIqX8
    i1tbJUKGftMfVB-J6RxqK7Uc5KM09_YyTwgu9P3H7gjTP8Qubx9qkjS>
X-ME-Proxy-Cause: dmFkZTGhSraDOWLGRY7XQZV310Arj3LKVWZqudiCn388WgHiTnjSvXcOVYrmIZDNRV8TXO
    lkZAAxYfcLUL91P1SOSculnx8+IxzuMxUuefzU9/HpwEssF1UdD+HzhVA4y2GWwao6GE9B
    5reiwb1IRkuzLmpWtp6dJuDbtUG/oG2/WWnXldpMLFS/e+JXwY6/Dyr5YJBb/g5ixM3YlV
    ixHtEouJfJrElcWV4NsDmO5n9EbwV9o6S0VRvWD5qtUtsd2fuAiNQyk7srsGA/r+TMljyX
    wHZj1EhLcZjSNt6aqHx/biqaCYQRA6xqANe+NRzfLKOQeLDlvGWSXAh8nqFpDs4nPRfEj+
    tayOmmcc/PFtPpTSpstCr96ZbvyR5LS4yzrzr6TiMJfDE3gWw2116NK1s6+wm6xHj/hfAB
    KEtwwfv5nD1mLbmkFM+jrz/op+Z65qu6LICbzhRhKGP9LCxJtqoJNuRAkFNIUeI3LRKYpR
    8KrJ3cjqSoGm4ZcNvIE26hxCifqOZELji6KQUkdfS2b1PHjgWrx5d4cxEUhvatUwaCQ7y6
    d3RdFblrxi4v4GcZBECvjKkgx+9+SIsWAP5jW0R5eul/sAVCssrODPnJTG0iKdxe7wmZWo
    iRWw1IglaUV3+x5OJlpQFwO6rJUJp7zA+MJhzWSMOcMGYRAfQ6nAXx9c7HGQ
X-ME-Proxy: <xmx:fIYRa8rpIENVNjtZ-rrs3HTldl2Ur_E24sgE97-ecaMvNFDuWwYkBQ>
    <xmx:fIYRaw6Nvzvk7OPino03-OAwCaKHk-vyGVr6H9NNGv7u2bjU-MS5Lg>
    <xmx:fIYRa6jmf62Cct141Gc6dlG7q4SySLZEE-txfaHToRFF6ajGA8PdPg>
    <xmx:fIYRa274dBKGgh6vFQDgANfG58GG9l7d1w4hcztycbgioBlR6FmobA>
    <xmx:fYYRa5o66xr7nISjwUhAK7YfDHQpKZOZPPQ0Ldj4GugFAH1QXt4ci6bJ>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id BCEDCB6006E; Thu,  3 Dec 2026 10:10:52 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
From: Josef Bacik <josef@bacik.io>
To: Paolo Abeni <pabeni@redhat.com>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Simon Horman <horms@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
 Fernando Fernandez Mancera <fmancera@suse.de>,
 Mina Almasry <almasrymina@google.com>,
 David Laight <david.laight.linux@gmail.com>, netdev@vger.kernel.org
Subject:
 Re: [PATCH net-next 2/4] net: skbuff: don't clone a stale frag_list member
Date: Thu, 03 Dec 2026 15:07:40 +0000
Message-ID: <179631046074.2.7607064146671420646@bacik.io>
In-Reply-To: <179615213775.2.1422504045964811119@bacik.io>
References:
 <20261113-b4-skb-segment-clone-fixes-v1-0-f777fb06f3e7@toxicpanda.com>
 <20261113-b4-skb-segment-clone-fixes-v1-2-f777fb06f3e7@toxicpanda.com>
 <e57353ef-9994-4ec4-b831-05a4fa41537c@redhat.com>
 <179615213775.2.1422504045964811119@bacik.io>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

I was wrong about this one, sorry.  GRO's members do start out on
segment boundaries, but a later pull into the head, or a decap that
grows gso_size, takes them off those boundaries.  Without SG the clone
then starts in the wrong place, and the segment goes out with the wrong
bytes under a good checksum.  So I'd like to keep this one, I'll put it
back in v2 with its cases in patch 4.

Thanks,
Josef
