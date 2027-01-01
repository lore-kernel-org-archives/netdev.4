Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798842695;
	b=CiiZEEvKKhYykvEcVAwVU9lDEcphWX4XeFIC4LcEEy01uB1Tuw02wVSyrOcEB+yXryox
	 fo3mx7d9R4LHicdwMFxfLu9l3TVO/3jFnvem2sGyMstrQSC9Y5xIWyz3RqGvnxXhCuU4y
	 kuq3pRTiI3aK+KadiesVc7Yr0tPrZ0e34WeBJWXCZmiUdummBqDZ9Pq3xcMAV0ddujL/p
	 537ZlWjukQAbuujzOBaNMeO9+g6po3Fl3iCIpwcw68ZGPymBbTEJhndZxw/iqJpt63+IZ
	 EuG9wiPnto7g509rYbMPzAvs5rrJn65DgI/R0mvFa0gKeESxXy4BxNu6y62MpRS101Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798842695;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Organization:From:In-Reply-To:
	 References:To:Cc:Subject:MIME-Version:Content-Type:Content-ID:Date:
	 Message-ID:X-Scanned-By;
	bh=3q5QRn3dxUOdbEtekr+Sm5sxGe5WF8M6Ju2mR9RAc/k=;
	b=zTk9mPIglk7Pd5FKnxhaQP1wG8FNMfb1ZqGTMbNzrqLbpxAW+e1a2Hvh2A1ntXkpRt36
	 JqJVXS8M6EV4idA0BDgig/pCzUju9FXocFOUCYMIn09siTfKwvacMMZzC2pjtwC00hiNG
	 w0kw3VxXb8qUb1rjuzXrPG4lmn3XtW9vBKxyi8lsgNDNx2eZgNMDQePrjzA1cBu33y3G4
	 cz1PHMjrgSGT52L9k4Nxmc57SOMYXl0E2k00fFLCer95TsqhfvTPrCyxNQSmVV7f0ZtU3
	 8A3Iyv7KBFEOl6lZNjR8pMS1nSGzd5gGvCKwrlUas5rgzESCUfrKfpNTVtlDI/iP2Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CDa90hzO;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 450CB606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 22:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 450CB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CDa90hzO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798842694;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3q5QRn3dxUOdbEtekr+Sm5sxGe5WF8M6Ju2mR9RAc/k=;
	b=CDa90hzOrctxAc3OfukYl0GtrQrIKHqgi0QDU1V7jMRksQlmc+x7Abk04LBuJrkhgAM665
	hPSOnTRdnf25Wa0Fa6pmAh096LB2aDyKvvKdU+yrZ5oOSFCuWg9N0AtMn7zFmjXCz1qMOf
	OXLrf65niJzaSn0VhV4kEXhTbFgCOFM=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-53-6InlcFZtOcCtUDfjAEBRGA-1; Fri,
 1 Jan 2027 22:31:30 +0000
X-MC-Unique: 6InlcFZtOcCtUDfjAEBRGA-1
X-Mimecast-MFC-AGG-ID: 6InlcFZtOcCtUDfjAEBRGA_1798842688
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A7E55195608B;
	Fri,  1 Jan 2027 22:31:27 +0000 (UTC)
Received: from dhowells-thinkpadp1gen8.rmtgb.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 936E71800642;
	Fri,  1 Jan 2027 22:31:24 +0000 (UTC)
Organization: Red Hat UK Ltd. Registered Address: Red Hat UK Ltd, Amberley
	Place, 107-111 Peascod Street, Windsor, Berkshire, SI4 1TE, United
	Kingdom.
	Registered in England and Wales under Company Registration No. 3798903
From: David Howells <dhowells@redhat.com>
In-Reply-To: <179876467197.3287.5342374923304244066@kernel.org>
References: <179876467197.3287.5342374923304244066@kernel.org> <20270101004623.2197878-1-dhowells@redhat.com>
To: netdev-bot+sinfo@kernel.org
Cc: dhowells@redhat.com, netdev@vger.kernel.org,
    Marc Dionne <marc.dionne@auristor.com>,
    Jeffrey Altman <jaltman@auristor.com>,
    Jakub Kicinski <kuba@kernel.org>,
    "David S.
 Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@google.com>, Paolo Abeni <pabeni@redhat.com>,
    Simon Horman <horms@kernel.org>, linux-afs@lists.infradead.org,
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/7] rxrpc: RACK-TLP fixes
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-ID: <2373937.1798842683.1@dhowells-thinkpadp1gen8.rmtgb.csb>
Date: Fri, 01 Jan 2027 22:31:23 +0000
Message-ID: <2373938.1798842683@dhowells-thinkpadp1gen8.rmtgb.csb>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

netdev-bot+sinfo@kernel.org wrote:

> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

This series is not a single fix, but a series of them.

Most of these were found simply by code inspection, and at least one is
theoretical (patch 5 - no extant Rx protocol implementations actually renege
packets, I believe).

I was seeing large transfers occasionally stall due to the transmission code
just stopping sending anything because a timer didn't get set due to the
RACK-TLP implementation not being quite right and because the in-flight
calculation was going askew because probes weren't correctly accounted.

Note that I have further fixes to make also - but they're more involved so I
decided to split the series.

David

