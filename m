Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890103;
	b=zsN5WWUnYFRfWeojAbGAarOaRUixKgInCF2WtvCzQWX8I6rpXxf7MasO0DbZaUPZ/aSy
	 OqeKtm76z1a5hVEK379OBlR3Q6SIgX7h1ZjT7wkNPiNGagOvoaR4U5gJpTb9WcsGfRQBU
	 H5eI1uGyLhAetRICFVOpHg45iOScrvzCgV4srGgMpEV7HFLhmqtj1kgukyC03zkFPqQme
	 aFcbJpJLfibUtrO+SbCRmPduxVQ9KK+oKdaCvOntp5UIBH9/Oh2pRjiH8rheBPJjAhky7
	 Sz58NtqBRuhwDNMt45QThh8gfn/kpUZQ7JeIkIAj+sWe6fRx/WBsIknYRY1GgEil2AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890103;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=aQleoJSn2+IiSjDBFDvEjzghmoMntqM4wXPXEXs8xgw=;
	b=qQWgj8pQTgo+w8y6oRa0P8SjY5s7MbEGpkaQQXOhPmiIEqD+G0zXe4xV/E/i2Lk9Pajl
	 +wUTWSRJYdvsOY/kxqjgP8v/qZ7fkvHEscgaBxcKGuQUkiVj4Z/s9GEgCv+mUQkERBU40
	 kuJjQ99xcQ5khndG+9vCnoVOa0F2Qs/vhR19TB7z51EGrOkIIJlxuV9bFxiR/3h1mW1h7
	 rCSpE5gY/5zfRom5yFMYujOXE8zQW3p52Eu1Q2l9XIfKCsB95BmL3MAZ3Btjeo7ezDiYz
	 DuuD7ruKJOFk0OkIn74UHTE8w/JI2X/tiq9LdlP9Vz5QFnb0niUyva2A8jp2xvW5xaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=W6EpYJkM;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=V9K2+x5B;
	arc=none smtp.remote-ip=125.209.209.22
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65419606A327
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65419606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=W6EpYJkM;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=V9K2+x5B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796890095;
	bh=aQleoJSn2+IiSjDBFDvEjzghmoMntqM4wXPXEXs8xgw=;
	h=From:Date:Subject:Message-ID:To:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=W6EpYJkMmtlTIvnQPF7EfI2gXem2g1hiwKq7KBrXc1KRdTXVVqxExUQphSVr51KEl
	 RgbGii7qX8g57uAKunusfAoH53krmc5fMROEhpo/KJfd4i9u8mawuWYkgTmqEWxP7G
	 o6iR7TrHWpcsd/5tavN3XjvNS611PErN2ryj6RhiAnNmk2V2y+pgfw8L9BjeWIb444
	 OFUx5hF4ZhMIkRzVCREnLuTjUqyh1Atwpzns6Yku1xTDtNLdYhl5/iU/o72LfBYx1F
	 xrTIEPgAM1NMcT96d3Y4guYjjMR4x+LnHNZP8iU5WXQ8RYkve8AUWorGvj6ffjTloz
	 2efRaF4k+gATA==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id umuWhPQbQn2E3AcuScLrSg
  for <netdev@vger.kernel.org>;
  Thu, 10 Dec 2026 08:08:15 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796890095; bh=aQleoJSn2+IiSjDBFDvEjzghmoMntqM4wXPXEXs8xgw=;
	h=From:Date:Subject:Message-ID:To:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=V9K2+x5BmrnYoYovKmpQV1RJ0zfq0C0PdhLQr/ZEY5gDrUZ4tc63qS/FSKeTlWx1q
	 yQzOTRMTg3Mr+XsaOLuG8NMAme1vnQii+pkhLPnpsZFIbntvzTYHV7W4ITxxF95UjR
	 SxHhcTM8WhhzTY0pOamV7DyypMO9xMwVW5IEXfa9v43TDNfT9UDT55Yf8FBnXbHNUB
	 wzi3pOEuARGxQTIdol3glrc/Yk5ujTcBtpEcBYGLleC9GPf69jHZrA3TcCTnYAJx/W
	 4ZnAmiNMQQNxPDE+FGNPnc/1JfNIpSNvW92e42DTehU2SdYp8T6jRATiGEz936NYPP
	 D5cEZechWpLqg==
X-Session-ID: wESJGjtgQpqsBa+c5pdiGw
X-Works-Send-Opt: wdnXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAudjAuraAvqKAU/FokYjHmm
X-Works-Smtp-Source: u9n9aAMlFqJZ+HmdaxMX+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id wESJGjtgQpqsBa+c5pdiGw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 10 Dec 2026 08:08:14 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
Date: Wed, 09 Dec 2026 22:20:22 +0900
Subject: Re: [PATCH net v2] macvlan: reset conntrack on broadcast delivery
Message-ID: <179682242271.2020535.10812212042060932013@skku.edu>
In-Reply-To: <179677744165.3148.3575948125870750007@kernel.org>
References: <179650126445.3819839.1650251654907234826@skku.edu>
 <179677744165.3148.3575948125870750007@kernel.org>
Content-Type: text/plain; charset="utf-8"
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
To: netdev-bot+sashiko@kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Eric Dumazet <edumazet@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Pablo Neira Ayuso <pablo@netfilter.org>,
 Florian Westphal <fw@strlen.de>, Jiri Pirko <jiri@resnulli.us>,
 Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
 Yossi Kuperman <yossiku@mellanox.com>, Paul Blakey <paulb@mellanox.com>,
 Juan Agustin Niccolini <juanagusnicco@gmail.com>, netdev@vger.kernel.org

On Wed, 09 Dec 2026 00:50:41 +0000, netdev-bot+sashiko@kernel.org wrote:

tl;dr - I believe the patch is fine as-is.

> [Severity: High]
> Does the source-mode delivery path still share the conntrack entry?

Yes, and that path is fixed separately by Juan Agustin Niccolini's
patch, which resets conntrack on the source-mode clones:
https://lore.kernel.org/all/20261204152345.9806-2-juanagusnicco@gmail.com/
This patch covers the broadcast deliveries.

> [Severity: Medium]
> Does this break conntrack for macvlan devices stacked on a bridge with
> br_netfilter enabled?

Only when br0 is not promiscuous. A macvlan on br0 normally makes it
promiscuous, since a bridge has no unicast filter, and then
br_nf_local_in() already resets the ct of these packets
(751de2012eaf "netfilter: br_netfilter: skip conntrack input hook for
promisc packets"), so the macvlan sees no ct with or without this patch.
What remains is a non-promiscuous bridge under a macvlan, e.g. passthru
mode with nopromisc, together with stateful rules on the macvlan.

The unconditional reset also matches what the local path does through
__dev_forward_skb() and what Juan's source-mode and macsec patches do.
