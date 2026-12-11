Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955658;
	b=Q3BnYBvWkWu1qajJfWcE/w317s60phbMAiW/1MLWN52dssPGTn0zDRKKynvaP6r5KJc0
	 bfHFhlyXkU6PFs4oFWf3zn56E+kFSF3DQ+NePhPhZxk864XnreoPhVVz/HaHe2/9/pUpC
	 4OxVwd2iqFedFF/V/XHwC4ckxRty6rbA2xi1kMrsOJLs+pwaRUdtPjiS67Qx7EWWzRHOH
	 yXnNjQuPzSKvLb4tWtmB+8jD7UflA7byaiDgn0s70cAl8fvGhqSZWd7o/mcWwGgVx5hYT
	 pNrcZZW9FHKnsrpQgotJXrolJUnW9P6cPcI2OjkfB5Z8pJNi7QJha0/lu/w+f1vLpYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=fVksKjeNEpGDaLquzsu2wsQKqQ6H83VzPuojtUw51xw=;
	b=pyruMBJsviTHLAbqrAL1oRfuni+xXJFD6/usVD7HNjTIz0er8fbaaDBq9iinCJVpkqvv
	 zHTN53h353XmUW9eAYr8HnEOge6s13c4bJeGEto2H2fE6pUm1zohRoi9/a4IF48ntLU58
	 pBg4PbljDbKrHmTIeQeV9cVFzz00b4vb5Pk8OxAUGCzafnsqcoFEF33zGq2/TTHuK2NQB
	 wn5ImzuIIeWogZ8XRUc49h1QdyWBkncNL2lyO/Rgqeh5pbj9JEc5fX93mcyXxCrD19ADh
	 H6Un4611eBDYx3/k59ik1gl8HxZql+gscRw8t346ytLSuRpllXuvYOAn/rMtKInqZ8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cFfomOXx;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78DC1606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78DC1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cFfomOXx
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92179251e32so2847566d6.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:20:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796955657; x=1797560457; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fVksKjeNEpGDaLquzsu2wsQKqQ6H83VzPuojtUw51xw=;
        b=cFfomOXxOP3/IDzDcuLp0eNn4mBD0Awas/GGMGp/7olOwd3BGCl1qBJTIcpacYgeWZ
         1EMdO03fKu9bL7meta4NiTSNLmmpqw2ijPHYaEAYLe2+gyCg3VmFo5p5vIWRqpqUmudv
         rcqB/krE/T2AwTlBowCnKW+of+KDH4/VttiIZxXmE+SzeJ8VEuUoWiC2EzebWKA+1Opg
         v9KFXF68rdgo7HrfEJXgCLUedEX+t19maVQlFIr0CxdMX/Zf+zi77JiCaj+FahDwOZUj
         FzRGs5TrUHMSxitQEzs9Y1bbYCOWCD0+y+G/1bvRaCqcLvZJ5vi02d4sJSj3JwQeN6px
         NStw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955657; x=1797560457;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fVksKjeNEpGDaLquzsu2wsQKqQ6H83VzPuojtUw51xw=;
        b=1yNWn59Lsl8qLA6cYoFNKOBW38Tk4gd5oO74UpYipCqDIQCzislVREO++pQB87AM8r
         vQEW8e2E0OGNg8sw0QkIiyKaUYNKRoUzZgDTBDvoHW+w3guVwzvb7Qa2zN61I4E8SQ0w
         2ti4isR8T7J6dTjBHEksLLXYi3OtAb8uALegbrBTvjvDcv6fkiI0fuCoI2sGAKhrCBTw
         1Ali+rmFKf6YLtgI2qPIPa8n/F5Vyc22N77ByH0TteesBtzlDqhOVCP4EvczzKiFfCCi
         Ggg7h/7kG5YYjLtuWLXE5TJpawZb/uLEd/SZrULrF7AL9UKx2Qd66qMrPCUAzJ4YCAaQ
         z5GA==
X-Forwarded-Encrypted: i=1; AL+hErHsugy3uubmnYX2bYuhoCfbyADr4B4e0Ai71wwR2xwoUgHe1SswEl5JDrCi7eUoLxYx7m6QdaA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0Hymtcn2/vOi+pi3t/9jxnQ1DWFMLpuHlF/r6TyMJnXtidVjw
	juCo4OtzCWmMc96Et9IK/WDu4ziEyg4eNEA0VzZg/EaulRpOl4rJ/788pB60FuZ2UXGd0es3Yyi
	JAsNfcCyi4w==
X-Received: from qvbow10.prod.google.com ([2002:a05:6214:3f8a:b0:921:f066:62e1])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:f02:b0:923:e239:911f
 with SMTP id 6a1803df08f44-923e5703b9amr17563296d6.35.1796955652192; Thu, 10
 Dec 2026 18:20:52 -0800 (PST)
Date: Thu, 10 Dec 2026 21:20:51 -0500
In-Reply-To: <CH0PR02MB7867190646137BC9441D9B40834B2@CH0PR02MB7867.namprd02.prod.outlook.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202-s2500-mac-phy-support-v13-7-a2908fad2693@onsemi.com>
 <179631999173.3146.3476539071105534145@kernel.org> <CH0PR02MB7867190646137BC9441D9B40834B2@CH0PR02MB7867.namprd02.prod.outlook.com>
Message-ID: <willemb.175d27d088f61@google.com>
Subject: RE: [PATCH net-next v13 07/15] net: ethernet: oa_tc6: Support for
 hardware timestamp
From: Willem de Bruijn <willemb@google.com>
To: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>, 
	"netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
Cc: "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net" <davem@davemloft.net>, 
	"kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>, "robh@kernel.org" <robh@kernel.org>, 
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org" <conor+dt@kernel.org>, 
	"parthiban.veerasooran@microchip.com" <parthiban.veerasooran@microchip.com>, "horms@kernel.org" <horms@kernel.org>, 
	"corbet@lwn.net" <corbet@lwn.net>, "skhan@linuxfoundation.org" <skhan@linuxfoundation.org>, 
	"rdunlap@infradead.org" <rdunlap@infradead.org>, 
	"richardcochran@gmail.com" <richardcochran@gmail.com>, "andrew@lunn.ch" <andrew@lunn.ch>, 
	"hkallweit1@gmail.com" <hkallweit1@gmail.com>, "linux@armlinux.org.uk" <linux@armlinux.org.uk>, 
	"edumazet@kernel.org" <edumazet@kernel.org>, 
	"piergiorgio.beruto@gmail.com" <piergiorgio.beruto@gmail.com>, "willemb@google.com" <willemb@google.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>, 
	"jerry.ray@microchip.com" <jerry.ray@microchip.com>, 
	"ciprian.regus@analog.com" <ciprian.regus@analog.com>
Content-Type: text/plain; charset="utf-8"

Selvamani Rajagopal wrote:
> 
> > -----Original Message-----
> > From: netdev-bot+sashiko@kernel.org <netdev-bot+sashiko@kernel.org>
> > Sent: Thursday, December 3, 2026 9:47 AM
> > To: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
> > Subject: Re: [PATCH net-next v13 07/15] net: ethernet: oa_tc6: Support for hardware
> > timestamp
> > 
> > 
> > 
> > > + tsc = tc6->ttsc_current_id;
> > > + if ((tc6->ttsc_pending | tc6->ttsc_held) &
> > > + BIT(tsc - OA_TC6_TTSCA_REG_ID)) {
> > > + tc6->tx_hwtstamp_err++;
> > > + return;
> > > + }
> > 
> > [Severity: Medium]
> > What frees a capture register if the MAC-PHY never reports the TTSCAx
> > event for it?
> > 
> > Only oa_tc6_events_handle() clears ttsc_held, and only when a PTP clock
> > is registered and STATUS0 has the matching bit set. On ifdown,
> > oa_tc6_netdev_event()->oa_tc6_cleanup_tx_tstamp_skbs(tc6, true) does:
> > 
> 
> 
> Held bits prevent a late capture event from being attributed to the wrong skb.
> We confirmed that this happened. That's why held bit mechanism was introduced.
> 
> Apart from SPI failures, which would have broader consequences, we have not seen 
> any driver issue that would cause a missing event. Technically hardware issue could 
> cause this, but we have no evidence of one. We would prefer to proceed with the current
> implementation.

Is that complete?

Missing TTSCAx events do not require an SPI failure or hardware
defect. This series targets a half-duplex 10BASE-T1S MAC-PHY (S2500
explicitly tracks FramesAbortedDueToXSColls and
FramesLostDueToIntMACXmitError): any TSC-tagged frame aborted by the MAC
after excessive collisions, TX underflow, or carrier/link loss never
departs onto the wire and never produces a TTSCAx capture. Likewise, in
netif_close_many(), ndo_stop runs before NETDEV_DOWN: s2500_stop() calls
phy_stop() and clears S2500_MAC_CTRL_TXEN while a TSC-tagged frame may
still sit in the MAC-PHY TX FIFO (the author's own observation of late
captures across close confirms frames remain buffered at stop time). If
clearing TXEN or stopping the PHY aborts that frame, no event ever arrives.

Second, a single missed capture causes three compounding failures with no
recovery short of unbinding the device:
1) While the interface stays up, the skb sits on tc6->ttsc_skb_list
   indefinitely with no timeout, pinning its socket's sk_wmem_alloc.
2) oa_tc6_req_tx_hwtstamp() returns without advancing tc6->ttsc_current_id
   when the current slot is busy, so one stuck register permanently blocks
   all subsequent TX timestamp requests even while the other two registers
   are free.
3) On ifdown, oa_tc6_cleanup_tx_tstamp_skbs(tc6, true) promotes
   ttsc_pending into ttsc_held, and only oa_tc6_events_handle() receiving
   the missing STATUS0 bit ever clears ttsc_held. Thus down/up cannot
   recover a stuck slot, and oa_tc6_hwtstamp_req_process() blocks
   HWTSTAMP_TX_OFF forever (-ETIMEDOUT from oa_tc6_hwtstamp_post()).

Consider a TX tstamp expiry timeout (tracking submission/hold jiffies
and reclaiming expired ttsc_skb_list entries as tx_hwtstamp_lost and
expired ttsc_held bits after a bounded window, as standard across netdev
PTP drivers), and let oa_tc6_req_tx_hwtstamp() search across all three
capture slots instead of head-of-line blocking on ttsc_current_id.

Optionally in a separate follow-up patch. This series is rather
complete otherwise. But this is important enough to at least review.
