Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016546;
	b=1gVcTafB2rF3oW1tH9PTNn7eM/feDokMQg0BKJ0RY8Dq5nq4eCjtOg0RmlNhWqtDtxwh
	 0qxoY8UFTfBdH3ptVBipQWsr2+p3BEXXlzJwyyPTTVe6R6/1LAHQZ0Xgece2sn16QmTxi
	 zkBhBimkxB5Nr3xHI8z+O+W5JI/Il62Iw9Bgzd5Sv2tpge9BcMxjhZOrE5VUVnFiVReAZ
	 3UWUM2/40sFWlvlbASH1FtfYLsrb0A+eAnmiLNsacQFJ+AV9agyWQgE6jd5O57zIXoi2Q
	 iWp2Ih4niWL6Qnx2VpRw/o10B1Fm4JQ7nKPHOLF4fmyyY3BVVp6s3bSA0KxgQ9uXk1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=BEqocj3MI+Ie8puGZxrfrUTYnCmXwNp64MhRoscw2i0=;
	b=0n49+jtPEq71ksr7lHQGPWm012ULyL23T7Z3FJf+rMZ57ZZb3mPyr0eXWnD7ZxgO4CVz
	 dTIgnqe9U+ptwtvUfEG+5EsNSFd8r2X9+1jrERoSwoEQv7QEPf/lfRScLOxMYcDq/m9FC
	 sIE1FhAeIHGhRvtK3ff5OFaYvp1WYYGBwFXiPKfVL8Xs/7rmD6PwuJyY3JhZitZMXZTjE
	 mZwqIkGVjVIOnqfwZdQLXVVknPjbqcmKv3IpOK+kOrdrcJaV3wfYxQS14NDfslU1JlwU9
	 b3+9aF9GFu6NbuG2J8j+/bwDDCWcnlDRcLEY7sVLU8aSuB+0YLHSM6CwP/PN+9Yovng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ma9qNcQq;
	arc=none smtp.remote-ip=209.85.160.197
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A1C606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 19:15:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03A1C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ma9qNcQq
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d62b80650so35931821cf.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016545; x=1797621345; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEqocj3MI+Ie8puGZxrfrUTYnCmXwNp64MhRoscw2i0=;
        b=Ma9qNcQqEoUU0nRktjqYttx+cwzSVjqNSvLKAttcPeDHyGm4F3tox+F0j3I2XBPTtk
         RKpS341yzCapZ5GHRhB8GR6RpPn3aEli7gyRGzljQDWVsSplwmsBJ4Yv+O4ORwYOSkJ4
         /LWikn7GiZ8up8IfD7yRDoWyu64ZUIv4NIE3EWWeJsKdrDOzf/cnkmIarc5Bxvp88oWc
         kupjHxOq1p0Zc53t71fr+tuFeX1xWMBlxGdMTlI1hacgzgSst5H3DTk0dumjGMj9xDMb
         IpMZrE/RmISbliMVqVI6Sq9ZwvGXYVJzkh7gkGwdIyZS1uX5jvlrk7epV19o/iWyTrHf
         +epw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016545; x=1797621345;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BEqocj3MI+Ie8puGZxrfrUTYnCmXwNp64MhRoscw2i0=;
        b=YepLYkVJC9f8gnjdQgiuXPpEK6dLiRKutWF+uR2SDfxms8O8Z3ozeH/WPxKErqRVDZ
         ToDVVH4+uTbqSdOSRm2LyhYESOpCObClNESJDEDAOzfsOdA23g+BhVqVCbyuVVFOFY8v
         9/QkqQRAJs/0fdGFBvVoFt2DO7BvkVB1CJvk11ixcVK75WY4/TbS97XXYqqhlKR7R8xo
         hUlg6lACgnXK7Dem1g0T5xZiPx69wrYUrhoMP3nENIyCA+/ouGKZGVLhAfZ0UhiHA1Rk
         win86IijdQI5aCXFBSQcsnh7dlaERKm8UeqbzgZNW7s6BirMOugpvQRu/SQ85eGRVteJ
         YoHA==
X-Forwarded-Encrypted: i=1; AL+hErEZ3vc8JamdhaNUhzmH6c+8szsO+SBj+fd1UHSLxtw13bPiiYIIDOxDgIAL7y/2c6/cWHJd7cI=@vger.kernel.org
X-Gm-Message-State: APuU4Z88tmJ9wpCarOVU6g44uMKgHOTEWjWqjNodQUDOFEHGkuaj6KVU
	QjeB4YTU8NGxryKnswpEV3YGKUlCQHrtKDM1c9h31Bb1NNfDtKc3Wp8HbLA1eD7ofcbdmw4LThK
	U8ENyfVcQkA==
X-Received: from qtxj8.prod.google.com ([2002:a05:622a:388:b0:556:82e7:da5b])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:4d1:b0:55b:afbf:aebb
 with SMTP id d75a77b69052e-55e990e13f9mr68019601cf.24.1797016544531; Fri, 11
 Dec 2026 11:15:44 -0800 (PST)
Date: Fri, 11 Dec 2026 14:15:43 -0500
In-Reply-To: <20261210210610.c7NCcmIn@linutronix.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203-hsr_ptp-v14-2-1511ffd4c362@linutronix.de>
 <179640694996.3146.70057174470778615@kernel.org> <20261207111744.6dw8MZfO@linutronix.de>
 <willemb.34904d089207c@google.com> <20261210093209.jxCw-8NH@linutronix.de>
 <willemb.1346d36c8ced@google.com> <20261210210610.c7NCcmIn@linutronix.de>
Message-ID: <willemb.370c8a4554b54@google.com>
Subject: Re: [PATCH net-next v14 2/8] hsr: Use skb_clone() while adding the
 HSR header
From: Willem de Bruijn <willemb@google.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org, j-rameshbabu@ti.com, 
	andrew+netdev@lunn.ch, danishanwar@ti.com, d-qiu@ti.com, davem@davemloft.net, 
	fmaurer@redhat.com, kuba@kernel.org, neelima@ti.com, pabeni@redhat.com, 
	praneeth@ti.com, pratheesh@ti.com, richardcochran@gmail.com, horms@kernel.org, 
	vigneshr@ti.com, willemdebruijn.kernel@gmail.com, daniel.machon@microchip.com, 
	edumazet@kernel.org
Content-Type: text/plain; charset="utf-8"

Sebastian Andrzej Siewior wrote:
> On 2026-12-10 13:46:50 [-0500], Willem de Bruijn wrote:
> > Sebastian Andrzej Siewior wrote:
> > > On 2026-12-09 19:30:34 [-0500], Willem de Bruijn wrote:
> > > > Any ordinary, unprivileged UDP/TCP/raw socket sending
> > > > non-PTP traffic over hsr0 can enable SO_TIMESTAMPING with
> > > > SOF_TIMESTAMPING_TX_HARDWARE
> > > > 
> > > > Since this path already owns a private skb_shared_info after
> > > > skb_cow_head(), clear the timestamp bits whenever the clone has no owner:
> > > > 
> > > >         if (!skb->sk)
> > > >                 skb_shinfo(skb)->tx_flags &= ~SKBTX_ANY_TSTAMP;
> > > 
> > > I see. I kept this as-is. Later in the series the cloned skb gets a
> > > socket assigned. At that point I added a removal of the timestamp bits
> > > if the socket is missing.
> > 
> > If this is only an issue in the middle of this series, not at the end,
> > then it is a less serious concern.
> > 
> > Still, when respinning, preferable to not have this broken at any
> > bisection point.
> 
> I don't understand why this is an issue rather than lost optimisation. I
> may miss something. The packet is time-stamped as requested and the
> time stamp is later dropped because the socket is missing.
> 
> Then I didn't include it here right away because I would have to fold
> and resolve the conflicts in the middle of the series. To avoid this, I
> decided to address this while the socket is added.
> If you consider this needs-to-be done here (because it is broken and not
> lost optimisation) then I can of course do so.

Ok, fine to keep as is.
