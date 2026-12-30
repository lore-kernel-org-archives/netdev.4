Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.249.96.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798600722;
	b=Z5kg6FFmsHjnQePf95verijWO+SjGm3ra1hyGadHe2Hj8gEfxhX+8agrEwuyex1xbp9s
	 NfEc2e6ysLqhUx3wNayyos/2aC7PkKz6mPNkMdkI59415xZZr9/sFuFl6FbH3jaOATjAP
	 r8jUHAKH9ySpxxOXlqEsllFVCS1k9Prv0Lo+sRdEfZXE3kwI1uHkvYjnoTnVvmC50+Zm4
	 nPych8TET4tZ3YQUR1EqvtxmudT89Vdo027YZe01aeWryzbjg1H0etq/WYMRiclWaxmeK
	 Bi4kSbp7ZvBRBIe2ps+BQHANmKuohPl5V8m9X1rdBiTIf5pRUIIvs+45zi7Qiy/nWTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798600722;
	h=DMARC-Filter:DKIM-Signature:Received:X-Original-SENDERIP:
	 X-Original-SENDERCOUNTRY:X-Original-MAILFROM:X-Original-RCPTTO:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ufHfCGrUizXU7Ws1+i/lwJ0xwSvERUOmkghzmssIHIA=;
	b=p2h7gB5iqpfENw31cHoYQpxnkjxvL4OML1gSOjfTr1pynPpkrQRRz0cHfJuLihtxXrvR
	 si5y8Dog1dlPYmHv94f/M1+QowGq4fUOJrGGOG7khLA/ff8C+aVBTbHjtukW7HSGNoDfb
	 PtbdyCcboqv7i1AUT15o0dw6g8IzTu5bXuGRu8yizpJbKm5PizdUjRb5uHoYEjPONC/7K
	 n3YBVOR1Oy0R8BLuaRGvMZj2fMK6jyk2kTWaAR1mpxta0vMzjDi/o7IvQJrNK8jGJyKg6
	 JYBfeypIKOmWeP5DjbDV3RPI9wliw/id5m92lYaPv0TPtCHyvdGkm/knwbT+BH2Mh6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uos.ac.kr;
	spf=pass smtp.mailfrom=uos.ac.kr;
	dkim=pass header.d=uos.ac.kr header.i=@uos.ac.kr header.a=rsa-sha256 header.s=spamsniper-2026 header.b=Rrq1IHkN;
	arc=none smtp.remote-ip=203.249.96.39
Received: from sniper.uos.ac.kr (sniper2.uos.ac.kr [203.249.96.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE22606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 03:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CE22606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uos.ac.kr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uos.ac.kr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uos.ac.kr header.i=@uos.ac.kr header.a=rsa-sha256 header.s=spamsniper-2026 header.b=Rrq1IHkN
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=uos.ac.kr;
	s=spamsniper-2026; t=1798600712;
	bh=ufHfCGrUizXU7Ws1+i/lwJ0xwSvERUOmkghzmssIHIA=; l=1960;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=Rrq1IHkNoiWyOfI1XpjsusxOrnMleCNihmi7Rf5FSS84Z10lqMTsrsqqc7EcsbNte
	 Ov7+zAHxu9wynWJIgYPscVoMJ0ZwGxdZ855BccovyXwosyxeN75VmKdMorWC7tIXQM
	 qxXrCkppnKs7Jkow8F8fo56BBz04oU3X+C/QNTAI=
Received: from unknown (HELO localhost.taild276f1.ts.net) (love09010224@uos.ac.kr@1.242.174.244)
	by 203.249.96.39 with ESMTP; 30 Dec 2026 12:18:32 +0900
X-Original-SENDERIP: 1.242.174.244
X-Original-SENDERCOUNTRY: KR, South Korea 
X-Original-MAILFROM: love09010224@uos.ac.kr
X-Original-RCPTTO: netdev-bot+sashiko@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org
From: Seojin An <love09010224@uos.ac.kr>
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: 802: fix out-of-bounds write in GARP/MRP PDUs with a tiny MTU
Date: Wed, 30 Dec 2026 12:18:25 +0900
Message-ID: <20261230031825.1395242-1-love09010224@uos.ac.kr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179857182278.2435140.9055446637017083270@kernel.org>
References: <179857182278.2435140.9055446637017083270@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, 29 Dec 2026 19:17:02 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
> Can the size passed to alloc_skb() still wrap here, and in the same
> expression in mrp_pdu_init() in net/802/mrp.c, when dev->mtu is just below
> 2^32?

Yes. I reproduced this with the patch applied. With a macsec MTU of 2, the
VLAN on top of it gets an MTU of 4294967294, and an ordinary user can still
panic the kernel in skb_release_data() with both GVRP and MVRP.

v2 will clamp the MTU to ETH_ZLEN..ETH_MAX_MTU before adding the headroom.
With that change, neither this case nor the original one panics or triggers
a KASAN report.

Linkui Xiao's pending series fixes the underflow in vlan_newlink():
https://lore.kernel.org/netdev/20261225095644.186852-2-xiaolinkui@126.com/
I will keep the clamp anyway, so that this fix does not depend on it.

> [Severity: Medium]
> This is a pre-existing issue, not introduced by this patch, but is the Leave
> message lost for good when garp_pdu_init() returns -ENOMEM here?

Yes, from reading the code. I did not test it.

> [Severity: Medium]
> This isn't a bug introduced by this patch, but can GARP and MRP queue PDUs
> larger than the device MTU?

Yes. On an unpatched kernel, 420 VLAN IDs on a device with an MTU of 1500
give a GVRP frame with a payload of 1688 bytes. This was already reported
in 2014, but only on linux-kernel:
https://lore.kernel.org/all/52D3D3E5.8080602@telenet.dn.ua/

> [Severity: Medium]
> This is a pre-existing issue, not introduced by this patch, but what happens
> when a PDU built in this buffer has exactly enough room left for a
> VectorAttribute header and none for its event byte?

The PDU is malformed, as described. An unpatched kernel does this with 360
non-consecutive VLAN IDs at an MTU of 1500.

These three are separate from the out-of-bounds write, so I will leave them
out of v2 and look at them in separate patches.

pw-bot: cr
