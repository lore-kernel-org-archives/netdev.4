Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204725;
	b=mrLS77SCHCzYGat0SD7xYG3y0l4MUNQkbjzobbJ9VctgjgwaMBjlHEgVCN9syomk5/u4
	 eIQxZeyVZlzYfObIv25azIAdNHYb1H9nqVHYFu6Cbjwd1aKVBMjOGVLd2vvqz1Cy+8XfU
	 hhCVT1wp7ldOSsbxFshgYevd2vVEvDZdCV8pXfML2ur9i23TxLccgOnNIMK5EtILgUUCQ
	 ENzwox4U6YhZ3g/uM+lVyhOXbrG9p/RxirXNGx+sKcMS2PenKgPBzeqtN7MRmXSbekXkm
	 ibDsdrOzro6MHQVyP7iYCKWJOmv/O+Kna3lpXDIiDWsqmf0zAima8KZYV1Ov6NB+4Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204725;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=A0lwXnCUpjyushTswcioi0v9rP3ksZt+IvSfhXJ7JeQ=;
	b=D/z3sUMXqYTAdDEPnOilwMIRPUFcbl6qTYfWIivdL5XohHwjgh37zvnW57eKt3w/Mtc6
	 SaPTwDapdlnPEy/sajE7gNvK4ws2Rix/ra/42usjvhvtvAmak0hJddSpbXetaVM0fFRpv
	 +ldSVF1Ki/VU7rOWtgKrTTjztrB2cx1YSROxTC8gmiQtTi1VK9LzD51p+ppWay+fPkFg/
	 /zFhRHZ1egHU1yvXPBtEpSsQ54Ai4jZSZITDiWBQ7+2+Wcfe0LOhL9wlqgL00fnE3HcGs
	 qaG9s7W0vZ6TVE/QTaGSq0ilnUTNtYiGCRE2bRW7a+K66LDJpHTY0MFgH6OIQgzbTAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=SdvouH44;
	arc=none smtp.remote-ip=195.10.208.50
Received: from mout-b-105.mailbox.org (mout-b-105.mailbox.org [195.10.208.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818EF606A327
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 09:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 818EF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=SdvouH44
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-105.mailbox.org (Postfix) with ESMTPS id 4jfXtS71pcz9tSJ;
	Wed, 02 Dec 2026 10:45:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796204721;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=A0lwXnCUpjyushTswcioi0v9rP3ksZt+IvSfhXJ7JeQ=;
	b=SdvouH44TRuDWebDcfAVsI00IU8qrpmtsX58MZ7b4tS5DdEzymNspaoa0Lp5kKodjDZTHS
	1WzG2N+/N/F03ArB1MzUFUiC+R/JBO7H2aVpeVm4tbeajXgQZwjwhlSajzWiBlg5G4sXhV
	lxrSkynreKW8TMTSxBkD7ZYxEvOnfhwI1qCFlHzjgCkmX7xY8I/YljpEdabG+NRQpL9zLI
	F150rfxBbDiwwovALYUzI54tl4RhwGn8jQYm3wAkvVkU6jDVDG+sYZkEG1diw8WhMgqC7M
	Op6zIMgPFEDmPbUvcZWv7q6Z/8umHnd6KsH7hk/7dpi+6YkPYoVABx/1mUXo7g==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: David Ahern <dsahern@kernel.org>
Cc: netdev@vger.kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	ja@ssi.bg
Subject: Re: [PATCH net-next v3 00/13] ipv6: validate cached dsts against the netns route generation
Date: Wed,  2 Dec 2026 10:45:10 +0100
Message-ID: <20261202094510.188955-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201174021.7211-1-dsahern@kernel.org>
References: <20261201174021.7211-1-dsahern@kernel.org>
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
X-Rspamd-Queue-Id: 4jfXtS71pcz9tSJ

Retested v3 with the same reproducers, including the deferred release in
6/13. All of them passs, as do fib_tests ipv6_nh_pcpu_stale and
pmtu_ipv6_cached_del, with no warnings in dmesg.

Tested-by: Ralf Lici <ralf@mandelbit.com>

-- 
Ralf Lici
Mandelbit Srl
