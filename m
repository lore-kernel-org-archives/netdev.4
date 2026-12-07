Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609148;
	b=vVsxDjo8ez07QJgT0OQAucZbra2GlzfvAjMz6wIrr/XAi267VLu31ff3M5K6qlG4QSZI
	 XxjxkeBkS/LW68h3KvGyNwjGfgUMKEL1g/GpS4SgqQJAKSFvNJmcM2IHJ3W8kSxcYWIB3
	 EJBM9kdeoNpTSxehjCzkI0xQowJbweCxv3GLGhPakEsHvFQ6BLijuRhEHnfQoWri8sH8w
	 TNqBI1DWB9BgagMFGaHGCLKjuFLWTd8lcYaM9n8snUyB6CqzC56MM0zlHR43xDylKTrX4
	 oxLS9IP8XAMx1rZQ61WWj6jxzUQG5V9D8LC2DSIlA03Fu9MJ9Ezr5B2IVEqcwTMSRGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609148;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tPdzQue/sTnxlHBAU61pbQEegJ9P/z3eJsjYvDADumA=;
	b=Jo4+JNx+1rLV+g8L5G/a0tMv7aXTaNRM9sgdk08olLOVB9ZCQCc6wX1jCpZQrKhhQgMr
	 T/nAq78VxAO5H4RGut36rUezhOzAG9J60T1VrZEig7TlemYwihVY4qj1y3ioaGzei3DCq
	 59mu4+LCNQVyrHoHzf6faScvSOQpcS7qZ+K5pkrs9eW1IxpLi6KG9LCw8Oi2e+cBYdxi0
	 6pIxY9AoScc37dvjtVd/2O0w9CZHU+DjRaGx2AdlBfbsZh6qTIu/VeGu5zBE0Hff1A7Gg
	 Hm2Dmdye2LvLDhACTvz9YFb32ew2nUEodof1naYvYyhiumT4BocCSvH4jqbSO/OG57w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="eadZ6dN/";
	arc=none smtp.remote-ip=95.215.58.235
Received: from mta1.migadu.com (out-235.mta1.migadu.com [95.215.58.235])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A6E606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 02:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A6E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eadZ6dN/
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=UCcKobCqZnk1y/TUjrE31MdxBBvc2rHPM4MAOW3MsRg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796609145; v=1; x=1797213945;
 b=eadZ6dN/qtEyIwt9HklulG5Jp9qMj1S2NQOltaKexeQN9k5NF+40D/mVe2RZ9rHYJijuXdFF
 L5P0nMH9IyVf2e78ZAuwzf65uFFeLEzel6u/zOQ+IQGv5sn93DuO5iINOtBHvro9NkrweZ+U4rC
 DakfN3DdYd5WY0f1RJd261Kg=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 3176793f7e6fa17e;
	Mon, 07 Dec 2026 02:05:30 +0000
X-Mizu-Trace-ID: 3176793f7e6fa17e
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 10:05:23 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: willemb@google.com
Cc: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] bonding: roll back fail_over_mac if enslave
 fails
Message-ID: <axYUY945vHPLgELv@fedora>
References: <20261124-bond_fail_over_mac-v1-1-9caee319331f@kylinos.cn>
 <willemb.21a10875e7797@google.com>
 <axDjUdZzsi5OisBe@fedora>
 <willemb.320cec3759115@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <willemb.320cec3759115@google.com>

On Fri, Dec 04, 2026 at 12:03:00AM -0500, willemb@google.com wrote:
> > >     When respinning, please fold the discovery context and the
> > WireGuard +
> > > XDP
> > >     reproducer from your reply to Paolo into the commit message (per
> > sinfo),
> > >     and consider adding:
> > >
> > >       Fixes: 3915c1e8634a ("bonding: Add "follow" option to
> > fail_over_mac")
> > >
> > >     Also if targeting net-next.
> 
> > Sometimes I'm a little confused whether the small/corner fix should be
> > target
> > to net or next. Usually we post all fix to net. But last time I was told
> > to post none critical, small fix to net-next.
> 
> Understood. It's a bit of a gray area. That is the guidance. So the
> current target is good.
> 
> I only meant to add that even when redirecting a less critical fix to
> net-next, it's still fine to document the Fixes.

Thanks, it's clear to me now.

Regards
Hangbin
