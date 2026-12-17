Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490063;
	b=AstgikCM+8B07QqTg2adES4YNihReY64UVT12AKd0ErTYvsGw8ssXLAlYex0MWUxtmQT
	 ni3oEIfT6OHYQgv4pGkd9kGdbBIEJZtpGHsfTdGTJf8DWMfaszXKMhHB/LVtgaZ8RxDTV
	 CRp7PLl1BkqL/xIJErzuzg2UrLQwyJC8oT/wtdOiz+gOyx8Egc6Eq3luqydkBOVt20YOq
	 mrxRtEUxIbkHIoW21pR3Sz5aJrDbc2uP8sHF0kuNsnQrVFsk3BIM6oOm0UcQrKpB8gcdO
	 MnZrhRYniWlzIAOrDTbKzuCzy52sPdUg+4Gor4Y5JNOOkpfhCOUeoDeVE7BwtLQkTlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:MIME-Version:X-Received:
	 Message-ID:Date:Subject:From:To:Cc:Content-Type;
	bh=tbnrB2MqaDq0caJtpmyiv6b+RWcfTblpDKd80AByCdg=;
	b=uIq5alzjcGdAzHx/PDvLNmKAi9V3LOc5YAo2FkM5NK3CS615qsPhEDW34Nprh5ityub0
	 yfPq7qyJazVl311seuZCLFKx188ZNte8GpBpQmzxWygkx77NJBNGMdpRuR4U3seWKyPCq
	 Qg0iHq1TQ2w2oJdoKUpOevBhQiVmiVAQVAK6+8b1iYwqPu4sJnlwt4+1/R9u5P+11NuXf
	 s6f+GI8EfZBg5hskmNdep0vsbGDOnpl1HV35CbN6Lmtbeugr82ifKjhSwOsnED3ZAaycF
	 shxsZqBQBbdHc86ZeLCptTmab0cno99IBfMZH0ctRiEm4wFnXVvea8qKciLIFmqO6nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8zkorvh;
	arc=none smtp.remote-ip=74.125.224.71
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F798606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 06:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F798606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8zkorvh
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-680b486ebc5so503480d50.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 22:47:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797490062; x=1798094862; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:date:message-id:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tbnrB2MqaDq0caJtpmyiv6b+RWcfTblpDKd80AByCdg=;
        b=E8zkorvh5jYMUK2rmqHYKcCYX8sMe5rsf2WMALxLmTy0+2c2u6SmkNpbI+gmeE5x5P
         ewvl4b1UxuA0N+8BhrqDUrxvLWNvRmKnlTUrGP8zrJPqPNQASxYrAFOVsHsovfUVwnMl
         Fvx5isKujaWkqX5m7MNi2HvUgERIXYtNY+JSPAL2pp+FRRX2gLGU6mfJ860BR52lMGsR
         4dsa6RNtjy7sSu4YIOwoWpxRULBskwf14hLXDCtMVwpeAQsqeK8R5OK3llTaJjZxvXqz
         oXbA3AILMQlflAg5fySEB+oh7i0tLRSd7AXl49UPWKdCVOEBPtFip0Mu1cnczbYqsQ86
         e3Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490062; x=1798094862;
        h=content-type:cc:to:from:subject:date:message-id:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tbnrB2MqaDq0caJtpmyiv6b+RWcfTblpDKd80AByCdg=;
        b=gELMLND+Kg2pvjEqdWoQI+znEACka3FKO5kQDqVSWlBv1Wf3mTsKW8AV/TncqPP5Yb
         OoO//y0twW9XBRw3DgfCmaArtEMkqg3xVGH0CxBLZ4gNaJtrRJPfnNEsVPPPkfXFcUfv
         F/IsohWnvyeEZGOghlj4D9GxaM9czpenCoUrM8RmnjE0k4o9GP1ePV6HUQ0ZINp8rNBs
         esDf1PkoM5gHoqEtKIMnQRB+eux+rFk1d9I0344A7GdxKa4DuqxeMyx0bkgWtsVARkP8
         yx5vWoEN2tFiq/jqYWjB12yRgCCAI8Zr+rpogBiwdCYgBBxbHlZKStlilLOULyFsSY9G
         M2+w==
X-Forwarded-Encrypted: i=1; AL+hErGF1XeNr7a9G6MPEibGuSNDU+70l4OphhlZ1E+UTzvwRo+Mb/Od+zbfUUf63EZIvqlEFIXAXzA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDv9iyqOAcJoSJG8rnHE4/jj6h7GbeACx+ZoRc0CLuPKp731S7
	GBZjB1eu9kCo+aDACqud+WohfToCWtZtHVjHa76fWD5GJRm5EBSaNz9kSi4MdF3BZ34wmE87DrD
	HiOE=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:690e:480a:b0:67d:ebad:8ca2 with SMTP id
 956f58d0204a3-680bd5ab182mr187047d50.53.1797490062390; Wed, 16 Dec 2026
 22:47:42 -0800 (PST)
Message-ID: <autogen-java-4086db6b-d8fa-459a-b0e6-e4964ca52407@google.com>
Date: Thu, 17 Dec 2026 06:47:42 +0000
Subject: Re: [PATCH net v6] net/smc: serialize clcsock release against CDC
 receive path
From: Qican Ma <goonsomeway@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: sashiko-bot@kernel.org, alibuda@linux.alibaba.com, 
	dust.li@linux.alibaba.com, sidraya@linux.ibm.com, mjambigi@linux.ibm.com, 
	tonylu@linux.alibaba.com, guwen@linux.alibaba.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	willemb@google.com, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Hi,

Following up on the three findings, also in response to Willem's note
that these were still unanswered here.

[High 1] re-queue of abort_work after the lock-dropped cancel:

The window is real but pre-existing, as analyzed in detail earlier on
this thread: in unpatched mainline every smc_conn_free() caller runs
cancel_work_sync() under lock_sock() while the connection is still
registered in the link group, so a peer can re-queue abort_work through
the failover validation path with or without this patch. The
lock-dropped cancel in __smc_release() only restores the pre-v4 timing
for work already queued before release; it does not claim to close the
re-queue race.

That said, the comment wording "cannot deadlock against it" is stronger
than what the cancel actually guarantees - re-queued work can still
deadlock the cancel inside smc_conn_free(). If the patch is respun for
any other reason I will soften it to "cannot deadlock against work
queued before this cancel". Closing the re-queue race proper needs the
structural fix (unregister ordering plus lookup lifetime, possibly
disable_work_sync() for the release path) that belongs with the
net-next lifetime rework, as discussed before.

[High 2] smc_accept_dequeue() releasing clcsock without conn_free():

Acknowledged - this was already identified in the v4 review round and
explicitly deferred: accept_q children that never went through
smc_conn_free() can have conn->freed still clear while their clcsock
is released, so the new guard does not cover them. This is a distinct
pre-existing path and I will follow up with a separate patch for it
once this one lands, rather than growing this stable-targeted fix.

[Low] smc_tx_is_corked() guard is defensive:

Agreed, as already discussed with Mahanta in the v4 round: the guard
protects a theoretical dereference that close ordering appears to
prevent in practice. It is kept as cheap defense-in-depth, and the
commit message no longer claims it prevents transmit activity.

Thanks,
Qican Ma
