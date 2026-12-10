Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888365;
	b=NTohlZ5s7fvTSFNn5paKomgxbMTTn+ZiWxDzMg4/XqvfCKa+epHL5LZpCeRTLI3L8iMY
	 xHhvzIq0qoCKKr3Na8nHnqBmd62oBaJ2an0cQvsagPX6brw0x6WsazVRNBvVoMC8kwilh
	 EDHbpvg+X0+JObVjuf38NxQFI0d0M3b3qD4Ii7ja74upxRpq0cRGBcGNw0TRMQAqZWZfu
	 /lza+m2qWXP1tDA86dJf76g2JEAQOdMY4zoK6n8PSEeKE+MggqSXW9xPCRAlODcGHC66m
	 458FDANmHxqb2l44eYxB0v+sdUV0oiRvGDqOKUzRLkwSfHP9zFJJ3c5BLycA/hcWreQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:MIME-Version:X-Received:
	 Message-ID:Date:Subject:From:To:Cc:Content-Type;
	bh=yQB09YYhLcd8gvbzCEvAoe13unH0fOYr1e6gLNsGYMg=;
	b=pukUv0ZpOzEKZw/4r7BpC15RTOqzbKqwhb/3MJ9yc1usaiVT8I1uItudjKPEb8Xg7LdV
	 O5HR+RuHSCKZaRbsPJKZT/2ZM4ZbTtvEtdO4fjGUKRX7SQZEceQMjig7AJfGJnaijHP8w
	 Nx+gZLBkPAmeS03e7YzeZf2rRJy3ay66LKusl5QRXabyNMmic07RYpu/359hiNEKJioZ2
	 MWb2lBLYD3QdXdLptRlyrQfiFhWORTaBKvH281quIoFNfgCq8+d6MuvcMqw9cptIIZIxI
	 gKDPiYZ4cUQPDSkdahikL/OpJE2iUTmALfc7KXyms7oeGd+rC6oTuhsv8Gww/Y8CYLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGtd9gp9;
	arc=none smtp.remote-ip=74.125.224.71
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE6C606A685
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 07:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BE6C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGtd9gp9
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67dabc6d5dfso3047914d50.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 23:39:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796888364; x=1797493164; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:date:message-id:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yQB09YYhLcd8gvbzCEvAoe13unH0fOYr1e6gLNsGYMg=;
        b=CGtd9gp9ljF7ZdRz8SL/taAra4oCFApkJMsjY3WXvf0uXUuuKrpCDcVEckl5+mk7Jd
         /V6nljyGXyMawlWp41NRZrVLL8SzZdnrjbiDxmWofjfG5yYwlotsk9OHc7Pqk+Yt7Yyy
         eft0Wd+n0daol87D5X8d8rPWWOrPKMTXSFz+ZtgGbO58ogpYFob9mqZC6eS5Of1ZQm0a
         xrsBJxP0tTnxk+MDajZylBxHxUgK0turlxTrULcdLdY6SmTg0CiYorNFbUHs1jAHSUs1
         Rhr71Bo8Toy1rr3q87Gtm6y/DjMRcq3U4h/cztBocti9D8QRpM9l+QT9WpU6WLB5UsHN
         C1GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796888364; x=1797493164;
        h=content-type:cc:to:from:subject:date:message-id:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yQB09YYhLcd8gvbzCEvAoe13unH0fOYr1e6gLNsGYMg=;
        b=gf6IxxCqt+TfkEInxqcOHc5oq4/Px6KdEovsOQ2FRlB4YizNXM9oSLbwqaNVH5FB1U
         KbAh26uQT3vebqPjxljkAkx8my9ab2+u4ND+QGh8pdFqFr7wLlZC307XEIxHdB08tIJ8
         IgcU1o27V760nLnzNQDkr6vh0C7oJ02sJ6aTBsu1PGGqTBWeMZz/rIPnahPYZ7iJg5o8
         d+JXszGgHUpzb4AWWmZxmJIEYzOg3e8YNThYtJFny2SFNXFFt2bZoEpnS0WU2IW23/UI
         x2StT9LM1/ydM1u8Pti1gJPIGYxKHTfN6QZe4S9jzQLpUj66Q1IO9bnwJhnAqVHCeaoU
         P6Jw==
X-Forwarded-Encrypted: i=1; AL+hErHul0VKDb4SBdgIY+gRnU7wpas/LvP1b0G7n/3vjbCqhbbQXWKceZu14j/LmS+JrRiZ9tQfEnk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XMUA20yJxFEQ4viUFoNt4MwAeB1dRxsNw0mHf+BRe7JTuxxoQ
	7GkWYJ+AuV++yAa/p5JMJVlxqc3B8idEYM1ZGGsUeefC3kx3jxd1xQERdITPc1DzP+CuEbpyiCB
	zAng=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:690e:4386:b0:67f:f79a:18ea with SMTP id
 956f58d0204a3-6802dafa1fbmr1548597d50.23.1796888363596; Wed, 09 Dec 2026
 23:39:23 -0800 (PST)
Message-ID: <autogen-java-a0178cb8-759b-430e-98bd-40ed633132a2@google.com>
Date: Thu, 10 Dec 2026 07:39:23 +0000
Subject: Re: [PATCH net v5] net/smc: serialize clcsock release against CDC
 receive path
From: Qican Ma <goonsomeway@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com, 
	sidraya@linux.ibm.com, mjambigi@linux.ibm.com, tonylu@linux.alibaba.com, 
	guwen@linux.alibaba.com, willemb@google.com, linux-rdma@vger.kernel.org, 
	linux-s390@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Hi,

Both High findings are overtaken by events in v6, which is already on
the list:

1. cancel_work_sync() on a never-initialized abort_work: fixed in v6
    exactly along the lines suggested here. INIT_WORK() of abort_work
    moved from smc_conn_create() to smc_sk_init(), next to the other
    conn work items, so it is initialized for every socket regardless
    of whether a connection is ever created. This covers plain close(),
    listen sockets and the smc_close_non_accepted() path.

2. Re-queue of abort_work after the lock-dropped cancel: this is the
    same pre-existing deadlock pattern analyzed in detail in my reply
    on the v6 thread. In unpatched mainline every smc_conn_free() caller
    runs cancel_work_sync() under lock_sock() while the connection is
    still registered, so the re-queue window exists identically with or
    without this patch; the commit message explicitly scopes it out as
    deserving its own fix. The lock-dropped cancel here only restores
    the pre-v4 timing for work already queued before release.

    The disable_work_sync() idea is interesting and would indeed close
    the re-queue window for the __smc_release() path specifically, but
    it does nothing for the remaining smc_conn_free() callers, so it
    belongs with the structural follow-up (unregister ordering and
    lookup lifetime) rather than this minimal stable-targeted fix.
    That structural direction overlaps with Mahanta Jambigi's net-next
    series, and I would rather build on it once it lands.

The v6 thread has the full analysis; happy to continue there.

Thanks,
Qican Ma
