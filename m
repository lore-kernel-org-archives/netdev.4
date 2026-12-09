Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849657;
	b=NAQivFistLHpIwLH9Jad4svwm1d7QTpAD1KEGgRUztJEIhraRRJ1WIPfGzi4e1QAAQYo
	 0ZGXbVvvLD4phrRPIg5grSEyIdIP7m3UCzVzrrJrKP8NojXAHKg5F58pPPI+nbtt5BIGF
	 xunKYWZYJ0BRW2aS3PneACaZ2IGob6LjPiRwHMDlkQq7pLPfmbATdWN/SfgokEUFQDtyD
	 NzAbxGGAiIijAic+PKHoZyD5EFAdyqeQ/8Aw7/LQn3UnH9vDjHnAbEs9KCwNkBdErqoxr
	 P6pZrfRbY8kprl/ak7/+kbwsJ2DUfg/nXNfohQ0KVbJsj/lm3NJUh4Sf1b147zVQBgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=gzGb7VA0VGzpnR/WFJehngtTGSH4HFhv4bKpcd00EV0=;
	b=2J9OEwS2Q6a1T08Em/WY7TtNwUu7zCkvoc/UIhiN7n7dMsAfZ6FhIT8OAKsWtfFmlGTq
	 chlHN6PdG5HP04O5sVeZT4v4qO5zD1PiSVreYfTgxE7ILzVK62rF0hez6GR7rp8Kp5J9o
	 eWdWg4/jebHIFSTwDsOxMIaMm2tPftZ6J1WuTQ/g/TB2xDHKkmZ0RH8WuV2fEBblvyT6t
	 mM0GwtspNEEs6Rh/MUhGbs3ykHAQcpESlibJxXWtRCo/BTXN9U2Fv5UchQO+llQYT8yPe
	 izFflDdQsojWXscCjY1DjIBQt438pP5MSU+U2k3QrTltt8ZGTMFOF0auxeHBKDPQJlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="eXbA/WlL";
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF735606A31A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 20:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF735606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eXbA/WlL
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so794351b3a.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 12:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796849656; x=1797454456; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gzGb7VA0VGzpnR/WFJehngtTGSH4HFhv4bKpcd00EV0=;
        b=eXbA/WlLV9fi52+ejTi9evPRgWeay+l3KH26NDf5VBZ8utaDP7fLCTh2wa3rgBdKso
         u4vgaWFTN+sEjuaPvn3+yGMcSDLli/OFZSxvdq2y783dw93tn47tAjLussIQJev7+C5d
         ZDVvmVJ3rc/zU6jQolOCn/lbx0btz+FaeJCKtoUtwFmRvMeG3tDcnZ9RQPddnPXZD4sK
         0apY3JdVvMq5EQZH5qo5pVD99yZfw3NVtS8OnQeH+6/auVFfNIRSuYDfQ03boHEAAgN9
         ZCDsF1RB6HAWrC4z2QUAWjEvvtOmstg0UdWKplM6nJYZ4rPbhbSVngV7V9gU6jNPiyLO
         LqNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849656; x=1797454456;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gzGb7VA0VGzpnR/WFJehngtTGSH4HFhv4bKpcd00EV0=;
        b=W8B5Ogcd97r40xrBos7GuBtctRIbBUn9rhtG4xf5rZbRxI1bDBNxvxW8rUXUtDXBFh
         HpRiQpF5PA5XLfH8iYqD8dFhOm8N7LooOnTBIsLOnnxxw9im/IT952AcGU5POvw5fgx+
         m87Ra8fSaAs1mBVS3a74MeB4esVc5RQGVP24JMtmd/cPrtPxrlY6UKlf7jnFmjbv7ok+
         YdyCoRbY/UWvUdc26uBh20nl/ze6CziW6YmVC8AvZEAfXfBXlFlsjv5sDVDes0H6x888
         rpmBnEOV7EZUhr47dnriXM1j43I6a7MJ7o5Thz8iEFsSYT7kCc46O/5z8ZkgL2Eaq8wj
         n3vQ==
X-Forwarded-Encrypted: i=1; AL+hErFoya+qioTYbm+/6cEzy3cksTrl3dOl6tKIT+YDHcCZyjHywOicH/nHyysDdowugcM9dNIextc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKXMM+DWqGeAkIvmhZfDbLjhjhjS2EKewyPk/R6/zkG5pzGNq1
	Gu3Q0ugnhTpRrKnUDJfhBxtjFc3mr7cmuOyF1YLKKkMWZiR+LE+hdpRjbq1xxaeH6a0=
X-Gm-Gg: AZFdTZcB017lTbGJIEPQaCI8V/rz3IsG9kgoSwdyqhu3bZ0wn5yGybMQCkFf7FedXro
	f0CvGhz/3gs800kPv+SS1fgiTRnKoNri68Doz8xJ/pfJnUdgWztw0sw3E0yz44NhaqELNy4lQw3
	N2ylsUHTCNkPhqwVQDbZp9j9wY4Xg68u4pT5SdEjl563zt5z+fz/Pt/W9mt4YiJ2yioqXDB1WX4
	D+CPdVLUEkSdJUyRKuRiTVIT5ZUgqFBGbIUUAfknTiH+Fa7xaU91IFi5gUndsauuyX2UMmMIPBh
	Nqr6zOsK3PpAK6Oy3TquwuuQjrXrWjnbtm2crx021L09RK5WtJ5MruQDsvVes0rnJhVOzDEQ/Dg
	MN9Z3KuZcW+rHSmX4BpPv6aiwXZGLvvd9x2jVNLjaAKMK4D9ChNKctpI8seInRD755ouYTEZWiO
	zhq1o5+c0dCqyr1AzW+nudDJrgmvDCHttp4TmqAX0wS/J8ms8SwhYRN/QteBC7tUX3wj7q9K4v9
	jqtmvFh0MTxxLOgGO9Ly/Ob/AKxSQQQ8m8FYIvmCfrXGpq5CDSxnno3bVuhFQB2qIKDVlEoPQKL
	iMS5loVhdF8z8XDypXmbfUhElb6w1gUW69XM2PsvBA==
X-Received: by 2002:a05:6a00:10d0:b0:8e0:d02a:bba6 with SMTP id d2e1a72fcca58-8e4ff9d0166mr4083032b3a.41.1796849656165;
        Wed, 09 Dec 2026 12:54:16 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:72::])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcb5d2a7sm2445262b3a.55.2026.12.09.12.54.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:54:15 -0800 (PST)
Date: Wed, 9 Dec 2026 12:54:14 -0800
From: Joe Damato <joe@dama.to>
To: Michael Chan <michael.chan@broadcom.com>
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org,
	pavan.chebbi@broadcom.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, bjorn@kernel.org
Subject: Re: [PATCH net] bnxt_en: Re-arm the NQ after a netpoll poll
Message-ID: <axm/9uFJUb7Iwjta@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>,
	Michael Chan <michael.chan@broadcom.com>,
	netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org,
	pavan.chebbi@broadcom.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, bjorn@kernel.org
References: <20261207223627.1713589-1-joe@dama.to>
 <179677014147.3148.6877685575941883901@kernel.org>
 <axmY34PbZOk3zLq2@devvm20253.cco0.facebook.com>
 <CACKFLimRaUpfmEzbLNSBPV+mwXs9Kxrvj5A893R4qc40mwWxig@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CACKFLimRaUpfmEzbLNSBPV+mwXs9Kxrvj5A893R4qc40mwWxig@mail.gmail.com>

On Wed, Dec 09, 2026 at 12:17:10PM -0800, Michael Chan wrote:
> On Wed, Dec 9, 2026 at 10:07 AM Joe Damato <joe@dama.to> wrote:
> >
> > On Tue, Dec 08, 2026 at 10:49:01PM +0000, netdev-bot+sashiko@kernel.org wrote:
> > > [Severity: Medium]
> > > Does this arm the NQ on every netpoll poll, including idle polls where
> > > raw_cons == cpr->cp_raw_cons? Before this patch, an idle budget 0 poll
> > > wrote no NQ doorbell at all.
> > >
> > > This could matter in the driver-internal close path. __bnxt_close_nic()
> > > stops TX first, then tears down the rings, and only disables NAPI after
> > > that:
> > >
> > > __bnxt_close_nic()
> > >     bnxt_tx_disable(bp);
> > >     ...
> > >     bnxt_shutdown_nic(bp, irq_re_init);
> > >         bnxt_hwrm_ring_free()
> > >             bnxt_disable_int_sync(bp);
> > >             /* NQs are then freed in firmware */
> > >     ...
> > >     bnxt_disable_napi(bp);
> > >
> > > This close path runs from the reset task, from ethtool ring and channel
> > > changes, and from the FW reset close. None of these take
> > > npinfo->dev_lock, and netif_running() stays true throughout.
> > >
> > > With a netconsole bound to a P5+ device, the TX queues are stopped at
> > > this point. __netpoll_send_skb() then calls netpoll_poll_dev() over and
> > > over, which reaches bnxt_poll_p5(napi, 0) while NAPI is still enabled.
> > >
> > > Could a netpoll poll in that window re-arm an NQ that
> > > bnxt_disable_int_sync() has just disarmed?
> 
> I think this is actually not an issue for TX/RX rings.  When we call
> bnxt_disable_int_sync() in bnxt_hwrm_ring_free(), the TX/RX/RX AGG
> rings have been freed already.  That means we have seen the last entry
> (HWRM_DONE) in the corresponding completion rings.  These completion
> rings will not generate any more NQEs, so netpoll should not see any
> more NQEs at this point.
> 
> The one remaining source of NQEs is the async events from the FW.  I
> need to check if async events are still possible at this point.  Async
> events only go to the first NQ.
> 
> >
> > I think this is real. I dunno. Maybe a v2 would look like:
> >
> >   if (raw_cons != cpr->cp_raw_cons) {
> >           cpr->cp_raw_cons = raw_cons;
> > -         BNXT_DB_NQ_P5(&cpr->cp_db, raw_cons);
> > +         if (budget)
> > +                 BNXT_DB_NQ_P5(&cpr->cp_db, raw_cons);
> > +         else
> > +                 BNXT_DB_NQ_ARM_P5(&cpr->cp_db, raw_cons);
> 
> I think this looks right mainly to fix Sashiko's first issue.  We
> don't want to arm the NQ if IRQs aren't supposed to be enabled (e.g.
> in busy polling mode).  I think this is the right fix, regardless of
> whether we still get async events on NQ 0 during close.

OK, thank you very much for your time and energy and for taking a look.

I'll submit a v2 shortly.
