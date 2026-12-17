Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508512;
	b=XD57BKQTP4f0heQkUo/BxxGr9PcUZJp1Bg686ZVk4d0100IP2KMsIEx4T9yMFd+X8NwI
	 yjwlKy/in3a3lmYpQFpHDOtxYQshpnBE0VyJf0INSTDkK3CoRrgwzGF0VTlGKQIy+69a5
	 1TAdnqqmpMBdQZk6aS+ve+MLPwEl4fkglET5u9qg8rytQNmZf40eVbK1VXkSPAtigxtP1
	 6YwYkaFKq+0rzFtknrGRgCS5SU2IJK0fURkQgTb5XoxvFEm8GFzDj4r1oSVdev+7upMBm
	 D2rFFUNJ2wlA8YSgwUlJPZ+Qsp4JIOuyemHslY3whEEn8vtuvWOET8NjNjqcdseAYtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508512;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tZ8AoxSGhpchYWz/2PYYrJ6NyWQh9W4+dBSqa/fnTDs=;
	b=h2ciFlNTcc3nYlCRSp31buubBgUXXZotO8ng5OMmuPTHSzjfr+Ayc7rknMuRmFA4RQIr
	 cH6Q8wntLX4nZIlrFW1I/gMDGhpggcvYCtjkXC6+7W3HYO661Tl276ifuumszBMzHS4fZ
	 i6PvgOG1gX36EBS0/+z8TJAxUo0FMtgp5gtm948u62t7MhDKOqwttP7GqfD2vIsfXlolv
	 FWfItfTMdQTWNlBjtwI+95uORT2HeMxS/M2PA5G3pIrR6Kv8RLz56SX64o4w40CnYJ4yo
	 o7p6l+h63xUseNHJJZsGPfB7c9tkYLbYvyFawXElT+kOhoXqbon6YAbbpPDjyMpzWpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WwkwNSLA;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=isX31dQR;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202CE606A32E
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 202CE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WwkwNSLA;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=isX31dQR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797508511;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tZ8AoxSGhpchYWz/2PYYrJ6NyWQh9W4+dBSqa/fnTDs=;
	b=WwkwNSLAvAzX1OOH2bsy9WSCj2pGJw3rqUOGMccP88xTwVlD+/JscXqVZFakMIUTRogEdH
	jbbcbO5adfuJcTwSEhZY9pRiVHATSSLkD2N5+8fDAArBsHCdCWjP+RzZimlFqw3ra+sEik
	D8UvEilfY92H4UZGE2JcS4QvPLJOuQA=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-494-kgvx9rfyPFuNbP70rQG7_g-1; Thu, 17 Dec 2026 11:55:07 +0000
X-MC-Unique: kgvx9rfyPFuNbP70rQG7_g-1
X-Mimecast-MFC-AGG-ID: kgvx9rfyPFuNbP70rQG7_g_1797508506
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4ec819f6442so215084f8f.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797508506; x=1798113306; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tZ8AoxSGhpchYWz/2PYYrJ6NyWQh9W4+dBSqa/fnTDs=;
        b=isX31dQRTq4myuzSYMiMaXwCGANWa9fuF10QaiHNiYtLmyl9XlD8Tw8kb/T36HQgUC
         PZV8JqgbdmibkXcWrk/TYZnWarTEfI9IkSF4DMjO80OppSTJBCXaQfA7tsaD6zoWnb2d
         VIQ69SKWYt0MxoJ6wz4dChbAfHXoFjclKU+FLN0dvinTt4ivgdwD3krwzzBb05hOlcCW
         Pod/NYImhVKc+op35w2QWUAU0HRH278nnFWZAZ1bkXPnxdMA5aNd0CfYaMIs1SR39OQ0
         vePJ+7IXqRO9ZeMOR6Tv5vD0rSox1qWN7bw8upX+0yAe6DmpQTlGsK++H1+mD1hnxtJx
         A2BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508506; x=1798113306;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZ8AoxSGhpchYWz/2PYYrJ6NyWQh9W4+dBSqa/fnTDs=;
        b=Rd6ywdngPVbdtgaFdTwHw5xXhh2duk2gzjvRtClorpkoOQx1NSmhcuhdWGQd3dRy+/
         L9xuWfGNJjyMG7yL5wrAt77FdnuGsuGhvgAzGtfVySm8OiLZd24oscxroyNykHBQ1lUb
         c2xbrMxhvpZB2jOJB8PVEpf5sl/kAThOgFYX4xH05mm6jisJC2Yzp0LTjqrOt+3IWVSx
         urVBwUWqqUoZpKJQgCDXXDxWHbbpJb53eZNxYUsi5/MWbYdpZmLCV/QSwV3uF1Ta3TEq
         D4khb4HRqWeZlTofIVeutaOBE/JGlJZIsSNCfyKouvipuaOGIsZ2ZfD0eecmNt58V0nz
         yQ1A==
X-Forwarded-Encrypted: i=1; AL+hErH0huJQSTtfF1iHn7cYy2w1fTybvPw0H/ygLZZgHL8k2DNiSWH1XSyWf+CdgO/tbk9uV+DVBQg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcV2tkqWXNXHM50tXjlP9u2PV/TTW+rRTzF8Gpus5THZh8Rk00
	Xcg0JsBz2G0S9+GU7hHEPxBDOF/w28FxNr1TtkyBjLzYpgWKdsFMhkHNiEPOVjG3zmzEPcFdJ9d
	VS9ZeZ9fMxhSNzM7Hj03OXz1DMATIT35YXq32qRCdgGMTu1OQVKYW59UKEA==
X-Gm-Gg: AZFdTZc2ELJ9taPQgFk6HD3C0AhG9/shjywGV5joYw9bAdHau2Oads3zlG97TI/9HUP
	syzhCBSwe3Um+LAbGQNzDIQXn/Ok/oYYeWsaqXA/BrsCuHmZe5Mjn2Lgu209SM+RGpPaG+3F7Cm
	iDMA1465DGlBFMIECxckHb8ievAZ5g5lejOlmhFlEsRBQJTUgemI0RiNMXqEWFqoTgv+2NbClDq
	hhRSbYSDp0hHkc6Q5Z+CY9bH+Eb6twfrB60XB1YkNPB06CvarWDX4UFLUqYFcFJqTRXVWC/MbSK
	m+JxyWbzrxX0hThDfiifEu+IEtQ3sfDgbgdjoPY49rVA4xnk51yqXgmuM331fzL3jWIxH8sKMb+
	DcG0ktrkZUpRjdNMguGQGpFdt+N9tahjCrGea1Xk9pXgOdLDQxk++pa5gZ4dsMZEpNkIQskjB4O
	IRlmKTZSeMfjR/72Wyx4saP8dS7kskVnPLqIN1i4NMj6AuX6q6LWHeoD8=
X-Received: by 2002:a5d:5c89:0:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4ec1f2a116cmr2744018f8f.37.1797508505901;
        Thu, 17 Dec 2026 03:55:05 -0800 (PST)
X-Received: by 2002:a5d:5c89:0:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4ec1f2a116cmr2743963f8f.37.1797508505322;
        Thu, 17 Dec 2026 03:55:05 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm11578021f8f.43.2026.12.17.03.55.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:55:04 -0800 (PST)
Message-ID: <a306cde5-ef77-45ae-90d2-cfbf9deb9365@redhat.com>
Date: Thu, 17 Dec 2026 12:55:03 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: dsa: netc: Hide multicast entries from FDB dump
To: Alex Guo <alexguo1023@gmail.com>, Wei Fang <wei.fang@nxp.com>,
 Clark Wang <xiaoning.wang@nxp.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>
Cc: imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <179707892888.2591688.1855358136182186576@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179707892888.2591688.1855358136182186576@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 13:35, Alex Guo wrote:
> The NETC switch keeps FDB and MDB entries in the same hardware FDB
> table: netc_port_mdb_add() simply calls netc_port_fdb_add().
> netc_port_fdb_dump() walks the table for the port and reports every
> entry it finds to the DSA dump callback, so groups added with "bridge
> mdb add" (or by snooping) show up in "bridge fdb show" as static FDB
> entries of the port.
> 
> Skip multicast addresses in the dump, as done for sja1105 and in commit
> d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()").
> The skipped entries still count against the loop limit.
> 
> Fixes: 46d6407692c8 ("net: dsa: netc: add FDB, STP, MTU, port setup and host flooding support")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>
@nxp: could you please TAL here?

In any case this looks like net-next material as this point of the cycle.

/P
