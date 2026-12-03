Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311059;
	b=LyKssUGsgZLrAGXYYn7AhTP0+CgTDNXrAaRNrNQFIiRQDoTPj6VZLx1gdi5gQSzH/q6x
	 nid1kECMieen2xydbv7JNgcyFLtqzOsOYxdsKGl6H6sxWket+xRX4kHiwabg9H3uUTbNE
	 jxcz5Gy/OV5/rSI5H7y7eTR+gJk4rHqtWBTGEnzKWWVDg9V4u/F2iM1kv8pK+g16n5Qh9
	 5Gu8pP3OJCYws+BH2cK9IwtSoS8wHTRoHjFjhSNkCNGo4I/kj5WOR7vbpv0ttv/z8uhWZ
	 XDkc5qjdkoPw8/fDDICPMnuI56fL4k19MGK5Sh+5sw65/SiNXtn9jA3wSfqG3U88yig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ci738M7j0pDDsM1TNcsJFQZqi8aMWZdlzyKSUuRE8a4=;
	b=Bw6zk/FqrHj1r3jXpJu05A9CooO660lQ0V7yKTDIGLXH8GcZIFlNyqlt4edHMdawTanh
	 N68bg5wWeII9zIp0SLxjvxtjYESOhvUmAohsN1oPhx+GXnoB89mVR7whdeFUd91x3QYsl
	 6ozDp9mQpz728rxgjFILXJTWo1sY0wM3KCBuUsWG21sDROAaTAobGplOzemCqxoTRu2Da
	 pw/rmkw8CT5lfDqcBmrkaVHUhAr2Bl/1CjVoKGZQjUUm75xpyfKnFrIKa/+7No5N4m2mV
	 WcoOdodXAZpdKq5ETOGQFT5IZC05z4j0jGVSQmlPgT5oHs8U2uS2m9sVIVV4FmOhu1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=4te5wHgg;
	arc=none smtp.remote-ip=209.85.128.100
Received: from mail-wm1-f100.google.com (mail-wm1-f100.google.com [209.85.128.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AC1606A32C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 15:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16AC1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=4te5wHgg
Received: by mail-wm1-f100.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so133437175e9.2
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 07:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796311056; x=1796915856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ci738M7j0pDDsM1TNcsJFQZqi8aMWZdlzyKSUuRE8a4=;
        b=4te5wHgg40WB+L2z39/Lak7HJaKnk9qY9owdli4uM+RUPlQDKSqRiLTvZJqfNxT5zy
         SsnSHABCFsm41axnvygtYmddmkNgE045Pc79YeIbt+9gj08V8kT7I0VN1MxRxoyfhJOR
         7i0cD7iklQXUyDHpRJt5telC1GAPwjCPFmPH6A3XXAs41ub4JE1RvgZkL6Z9H0VC67JE
         Kmx6iax4jZYXW1U1ZkuiH6JtscUrZ4RltCFxxYG/roiQgM5F5jFLVjQUqLgmMPMyZHtH
         tw85EbRgu5xeUniURbgmuwAcXa/Mr3ehTlk0vU8bIU3clRnbY897o3ilylXpd59xTPql
         wnfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311056; x=1796915856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ci738M7j0pDDsM1TNcsJFQZqi8aMWZdlzyKSUuRE8a4=;
        b=SaiQx6Y7qtURMraNW3G0feqZn1W7oJizgOTDwtnXnJepu+l7JHbY7p6n2/lef341Aj
         r14nxwbV/wuwdJdwaHrTseSaltMCyiKBlv7nsSZI+8/Lf+L1pbMOOjHhcHk0gq91Umwi
         N4OWE+LbW+A2+OGoikyAX7OXDWO2MhicdnMx6CgWfBVejOEiYw/x3YDb8S3087xivGbf
         EqgCe4o8jEJVLzBGkGL4b4OcjwO+RE2K3TeO9D5RetbDT0CNwo4TkmweSvsh630d43M9
         RyhOlCNmAxIKray1zG2UFLKvrgqzYNP47O2atzbzpH5LTxcprmCJWR49x+97OEIq1G2m
         VyzA==
X-Forwarded-Encrypted: i=1; AL+hErE2DTkMkm7Wnnn8DpSWfI6Pu8YiLA+ZhbPUor6gABcowJQgbncUZ4ieNOk9NWAAPeF78DIq1K8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2qmNnB8mH9mfDincZLJwP2dKethQkb8YxrcNB8krGdnEftKdw
	vGEddm4OdiAesWZ1Vg56/sc+ffS3kphzpam/fzA7oygVoEwoHhNsP1dpNfKgZeHKIqDSfK4LaGQ
	l6/qtg1rSZ7yZZQGpLjy3ePndkUPk+8VNsxxS
X-Gm-Gg: AZFdTZcg1T/qB1dijMRALdyxe6qSA+hfqQYm9FctGY4eZzJH7cU+XDp7JU0vXgKJZoI
	lLKWiJLincNUACzve1SMv2lz9ljDF9Fcs7RyxZ+9goaHSqyLZ1DUrwMoQnQDszknsNP0is5jH/Z
	GQW2f7Rrx+ZxsFi1Dcr6F6uw5XndCffLzusaFs2fOaiVo+vuML/zpSNOv7SczHs4nlcCZ7nOia5
	ONWaZcOwh7OBsFMX8qPXzMJcTgP7h8ZaJ3kYVPrA27u1Mf6a8+rSx/fWEUmWro0NcKBbvNzWBY2
	cEfHFwzZwrqWls33Nvzdsp2zy7NV4zt84oemibcLd1G5mtLhrARZv3FoQgCfDFJmtUom2GJl9sp
	5gbjkEWn4uLrvkort3pBCxtueCMRx0sNpvPnlBpg=
X-Received: by 2002:a05:600c:4fd6:b0:4bb:aa4f:c027 with SMTP id 5b1f17b1804b1-4bbca9a47f9mr225627645e9.0.1796311056384;
        Thu, 03 Dec 2026 07:17:36 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 5b1f17b1804b1-4bbe005b643sm9893615e9.2.2026.12.03.07.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:17:36 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id DED7134088F;
	Thu,  3 Dec 2026 07:17:04 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: bharat@chelsio.com,
	jgg@ziepe.ca,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com
Subject: Re: [PATCH] RDMA/core: Use the CM source port in IP route lookups
Date: Thu,  3 Dec 2026 15:17:04 +0000
Message-ID: <20261203151704.2171727-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203121952.GR31440@unreal>
References: <20261203121952.GR31440@unreal>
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

Hi Leon,

> I don't have either.
> ---- from AI :
> Chelsio IPv6 iWARP has a separate connect-time failure path. With two separate adapters,
> CM can select one adapter using the source port. cxgb_find_route6() repeats the lookup
> with port zero and rejects an egress belonging to the other adapter. c4iw_connect()
> then returns -EHOSTUNREACH. I reproduced the routing mismatch in a network namespace
> and verified the error path in source. A hardware connect test remains outstanding
> -----------

I looked into the Chelsio mismatch further, and it is a pre-existing
issue rather than something specific to the source-port change.
Replaying both lookups with "ip route get" over two-way ECMP, treating
each port as a separate adapter, the IPv4 lookups disagreed for 93 of
200 connections before the change and 97 of 200 after. The IPv6 lookups
were all or nothing per destination before, with some destinations
disagreeing for every connection, and the source port makes it per
connection. So I understand the regression concern for IPv6.

I have a candidate fix that retries the lookup restricted to the
adapter's own ports, but it raises questions around policy routing, VLAN
interfaces and the iSCSI target, which shares the libcxgb helpers. I
also don't have Chelsio hardware to test it.

Would you be open to handling the Chelsio lookup separately? If so, I'll
send v2 with the IPv6 source address fix, a selftest for it and the
source port change.

Adding Bharat for the Chelsio side.

Thanks,
Tim
