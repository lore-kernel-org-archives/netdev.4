Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798148047;
	b=5F1cPdo8+DxpDOvk7Xm77yEQ7f6T1cO91oLwr4WahHa7YUjVudLsunMLT35ht1RYPW2P
	 61gpjHfRIEqc3eJj+zJ5hWDy8QSpR2pEGyhOCeiDTptf2wE2V83r/21OU/yJBrZh1YZY3
	 FPPw3mvOQ/FPsqXqPwK/Wu91+VlgI9obRTUi++UCw6iGNo9nRMgjfHsSNpChjsGl0DzRd
	 KE7BUchbdpOPguvh631xd77gXjweoGl06JdpQ5uU/69BIXm0sOMeH5cI2m8joksYIkw2A
	 syaqDixUUEwIea5nHD0UF3sIVeQyny4EFansv3jq+MUXEUeS5Kmn0hzhQBMNwvFhoGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=oJXCLkHAFpnZCkyAFxQpR2U2/rpVHrmc107HuQnmC8E=;
	b=dbWAJLCuaerY/b/Jbg3ZdaOZS/j5DJro8mwxqL97fOScigsoEuND+OoBRa95nAUgAWwt
	 dP00D5etFY2Uq6tcQgkd4GjsjPYgyUMYgB2aCeK0qleDAdDoT2PNBnqHz8neCnEpMIr4l
	 eIPTlPro1RYoQ1OhC0rkHhbc57Zq6HBWyXk9Ra3zIQGFk0XExyuh9sg2np+DesAJPEJsV
	 CFkAL5sxXpczegBVjllrMCS0zBgzhgJywFiflXwSw4tM+Cqvx2sNOL80qS8tret5tSp1g
	 heUR/5ul4pnmdqQO1UxRACOYMXh2GgUef2RMugDmLBjTB72k6Sq+wARRf62cOXuerow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=fo9NMn8B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D2F7606A320
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 21:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D2F7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=fo9NMn8B
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-680ce67bfaaso2336483d50.3
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 13:34:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798148045; cv=none;
        d=google.com; s=arc-20260327;
        b=hqNaEfFUQZOoHQE0GSDdLG2JaXjDApe1g0mPBkKZJ7Plat3yqGFWSQ4+9x9tohsuBZ
         euaCEOErkxu3n7NtslQiLxGXUIgYFgMyTt8N2oVRKFfKzt0J+lv0uIEDDwJwQ3bm9d+E
         vkLFq5/4/03OtQkb48pa9boN8X8AOGSlb6wovdZrjD7z/4sDZKWmPsZxtV59HMLnwoTu
         9mAaKeVIdzv+nwRKbV6jEPahtP3VKAHwyMTxJLp1oQucs+5rz4O9kkI6WXYvlSoej9ZH
         zXTCqQ9MZeQ9/gfTuiCn9h4g4igXoc2ali9xQb0tab1C463aki7mXX+sZTs2+kJ8Ldbv
         OBeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=oJXCLkHAFpnZCkyAFxQpR2U2/rpVHrmc107HuQnmC8E=;
        fh=pY6Xfw8gwehkxxYthzw06+jJ+hdVIgSZWsAXJ17HJBA=;
        b=V50eguUAGxLXdbVB4RL49R1Gmtk3NscSWlDZQPYou4/BfOuOgs/KmmcQ/5HtWllggQ
         S/ifdFVPSm6lUdZQ07Sg/0k1TZZkkw9lv/LwMN6lw6KLm4Dj3B5exXbr3kYg1tcx0q9Y
         FgyT6tifuNcFs2DWqA7HDq6SNTxKf0cfULvxWgwMgS5xzqEA0QH+x+05P3QetdAn3uPq
         5+BX9WBs73GSd233les3SW5iA5NaMNKUQbkXiviz4rvNxai90qGIgq0oM5//dYMDjhMS
         VM+huR4eP56vmDZMuEwJaO6O9XvI2NrbJKhtFKGuIegTV5kE09gvjLRHLQY3g2+mkeSu
         r1gw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1798148045; x=1798752845; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oJXCLkHAFpnZCkyAFxQpR2U2/rpVHrmc107HuQnmC8E=;
        b=fo9NMn8BxANJ8JxyFEN+HTg+b9ube/iZt2KskKYImJ2KwmbVqkXDUMipvhv2PTPXEY
         rK5zOWaQrht+rseKVqff/jZEKlhEvGZI0orLv3X0HOafxset6RoCMiKuh9pDGlKD8bk2
         QAwfvoYjP7IsRpohVVrecr5n1G49sp0cSAJ2k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148045; x=1798752845;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oJXCLkHAFpnZCkyAFxQpR2U2/rpVHrmc107HuQnmC8E=;
        b=uenKk6E091e/2QJIusZpVaVur42OMLQlgxtX+QtFNsWryQVK2u962rxnbF1blKHNmz
         n92/vsAyC3K1CltUw0nNQjrHL284dLmlsJi3iFw2a8JYwNkZuhTkic17rFc9iyQDfkp8
         j48DYHgaAN07W53WyvsQRuEhPagEGYf/pKdC5LEW2OJ/6qo5W9MRWFdI6mcmObuvNpm/
         jNZclJ8N8ReBKprSy7RYvxsODso2SIPOHV1ow4OK2vfK2Ytjp6fb/kIcIZPgaCWCjrjg
         JjlkEitXpOY+wBecgIEU8p2Stu7ICW/0+FWTaJ55MLI7TT7G6E2uc9ULlLoF4QQ1ASeE
         DH3w==
X-Gm-Message-State: AB4q+uGm+Ik+fotBDemAwsyRtbKAhDwPTHFo0o07ZHaPh/Qttt9GjpGV
	4t0Ado2KkpYZJ/p/5Z1KCOXHhkuj7qHRg8D1eImrTU6/b+RsLjYJt+WXcxOK4MHGl+uyEOOuQ9O
	8KRH2ft4Ds1n7MGDoK8oJkPfaeVgYX0NxzRFAFxEtQg==
X-Gm-Gg: AZFdTZdrNeOyppF52RMm55XI7AqpX8Bgl+SYdpaswxuXe5x8UomveHbick78jJhg8r7
	lo5+poYYQ/8eecJ55wV5OBzSoCIB1cEfaxZ1ncADuk+RxU1QyADtKTcmx1I9RZH0zIVBALJoUzY
	WvxqZq7nVPHMN4G1Xygp9JuJOXbc+cZe+tBxAwUI4kzpXcAdU46DtyauPEb3qpzFS+UI46d12/z
	iEwLUQeypFxllSOv+ONDWRigMu7Z/xjvgy0DalRCsjG9uQbTohMQ5F7WQ+2dg8z/dsvXL1CbP98
	AFXfz2z9/h19Vit8w51tE88d7ifFnswLviyF2EeS7P2JKbKQVWy80EkpaR2GxJNcIoUS2z0HIvc
	iBwxHfzXJ4AX3BUtZO44QqDHOW1oWLEKPq4nE6F0G6itmgxfOTEmWeBTBwhl2ysfjVrUHpmswE0
	HF02/gc1//O8ZHNSChcgaZZff6i2SCos/S1CnWb1knguqDJMFMNtufqAx8vuYfOnJz8MATt1Vzm
	5OO1HsQQNNG05PIKCO9cKOcVjA9NgEcK0Dk/d2j2846WkiLRS1Ol/Xlvg==
X-Received: by 2002:a05:690e:13c7:b0:682:2274:f749 with SMTP id
 956f58d0204a3-6822274f913mr2126268d50.46.1798148045631; Thu, 24 Dec 2026
 13:34:05 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 24 Dec 2026 16:34:05 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 24 Dec 2026 21:33:52 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Thu, 24 Dec 2026 16:33:27 -0500
In-Reply-To: <20261224155911.GA2637966@shredder>
References: <20261217-ipv6-rthdr-bound-v6-1-e5e891496975@certik.com> <20261224155911.GA2637966@shredder>
From: Dickson Wu <dickson.wu@certik.com>
Date: Thu, 24 Dec 2026 16:34:04 -0500
X-Gm-Features: Aa3M54qSCdIy4of9EpspJ12oim66rC0ZbFJ4fDJfPcybtrzM-OXNVnkthYY2W1Y
Message-ID: <CAFaZ9erGbjk+ixbF+NJZV=S++UsfRSo4JePhy96aHokxhwmLQQ@mail.gmail.com>
Subject: Re: [PATCH net v6] ipv6: bound routing header recursion
To: idosch@nvidia.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, andrew+netdev@lunn.ch, david.lebrun@uclouvain.be, 
	alex.aring@gmail.com, andrea.mayer@uniroma2.it, rostedt@goodmis.org, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, linux-rt-devel@lists.linux.dev, 
	sdf.kernel@gmail.com, kuniyu@google.com, wang.zhan@smartx.com, 
	mkarsten@uwaterloo.ca
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 24, 2026 at 03:59:11PM +0000, Ido Schimmel wrote:
> Please resend v4 as v7, with a shorter commit message: describe the
> problem, then the solution, and keep the testing details below the
> "---".

Sent as v7:
https://lore.kernel.org/r/20261224-ipv6-rthdr-bound-v7-v7-1-c79b075e5a85@certik.com

One number on the shared budget, since the tunnel limit reads the same
depth. In my guests (no KASAN), an SRH with local segments forwarded
into an ip6tnl device still gets there with 3, 4 and 5 segments, and is
dropped at the tunnel with 6 and 7. Just so you have it

Thanks,
Dickson
