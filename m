Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123013;
	b=cwcCfZtH3cmDMuzzUmhzxOVy9OnYM/9CxRQ+NHRNZ36fRlpcgZLRjKOrT4z6L2jYIIed
	 VYPbJrHqB2+X0W7hvVDTk5NIVAjFc9NRL5/3wrVRh1oLUV7zCkINcG6WB3LmqbOJk0UAZ
	 P+ZL3ASHVye3gB+dAzr5mytmp32u6iQqNjV7Jvcz+K8j7kK8CFWUf+A+vSHqJidCDk48u
	 gWDqXCbdcB5mLo7dnWprhcTk0UjViBhaZ63fWGPaZ5ieX2kfTBr0cth/tbCVQQp6OuoIF
	 KoO/gbz3jPBw47n14rtwVlS+wj3ayw/aLUsHL/7H8y6PloItYuXcESV5MkwNYEbhHDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123013;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=3t3rzzRB8VBwhHF0Bwi5vHZ7DyJR4ZyQDs9FhTBWq70=;
	b=jm4HlisaRiyOj0VY+T8OV9rwvvJ1NNGzhBQQWBDh+izl9kUh2GX3Bmj48cpMDGN6r6yx
	 7N0GLxFcIVdl46b2Ohaf8sq9X2Q5BGEa1EjRHmwbqjlaOeIq6Ud+zptsplwBODdhC/Anz
	 nzKBtiEHb/Z6JAw0UmcA+1DYDthK+6qyLvNlN30l7+nKe7khQgGn6AlAlHHwOhAZjNofy
	 tK/QGXBg2Yu2Ayim+tXxFsFDL43fXax8fUVQrfjmlC3oe3B9eitgGyPkLL7BVZ4toLWTY
	 uZ7ySZTTVu4hdGVXEAmpMT7XTcSEqWnpkZRtxIw4L07xJZTZHgNYdeuRtsSMFOOMbZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b="J+8NE/Vc";
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B50606A335
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 11:03:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86B50606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=J+8NE/Vc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796123012; x=1827659012;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=pBdJIB5H+pwNAcLabY2ZANHpKbMaajBItfL2t/Rng+s=;
  b=J+8NE/VcYd6gFccHw8qTsDdMglhd+XU9VFnY8adwkkWgbBj17vc7RVZQ
   WarCjBYs/HAkOVoH0AM17SqhBujopmq2nB1kbe2qTaKDnUWo5qMVdP7tg
   g1yy4tZ0qDVe43EJnlKU3eGs1aRfPsYmwsLfvcYyORRBqSMt+eg02yveH
   HFrV31jpzr2f5yqf4L3VWb2WaBK+SFjYjriV/o2xlDbGRcfRUwfydhSAK
   9wtJeKGCTuSWjfJTe8OUoUxgTMN6CK7iUmIk9ObttOwqm3TCBY/ZGEZp8
   3z47T0LCGZzb3fUhLFXqFFdu0SYV5NjWt02Ta00a5YKjgbqiKbLdEf0I3
   A==;
X-CSE-ConnectionGUID: d56EsUZ6QuSxhZQRQCNM0Q==
X-CSE-MsgGUID: t/c2bnShQkuttuZiVa546Q==
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="67502872"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 04:03:25 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.87.72) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Tue, 1 Dec 2026 04:03:24 -0700
Received: from DEN-DL-M70577 (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Tue, 1 Dec 2026 04:03:23 -0700
Date: Tue, 1 Dec 2026 12:03:22 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Alexander Duyck <alexander.duyck@gmail.com>
CC: <netdev@vger.kernel.org>, <andrew+netdev@lunn.ch>, <davem@davemloft.net>,
	<edumazet@google.com>, <horms@kernel.org>, <kernel-team@meta.com>,
	<kuba@kernel.org>, <pabeni@redhat.com>
Subject: Re: [net PATCH 1/3] fbnic: Limit TLV_MAX_DATA to the firmware's 4K
 page
Message-ID: <20261201110322.wprte4iyeumrkfae@DEN-DL-M70577>
References: <179555657536.7867.497419917946087787.stgit@ahduyck-xeon-server.home.arpa>
 <179555666503.7867.5412092334351708366.stgit@ahduyck-xeon-server.home.arpa>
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
Content-Disposition: inline
In-Reply-To: <179555666503.7867.5412092334351708366.stgit@ahduyck-xeon-server.home.arpa>

> From: Alexander Duyck <alexanderduyck@fb.com>
> 
> The firmware builds and parses mailbox messages in a 4K page, but
> TLV_MAX_DATA is derived from PAGE_SIZE. With 64K pages it becomes 65024
> bytes, so FW core dump reads fail with "No data for core dump chunk"
> and the dump is split into fmsg items larger than devlink allows.
> 
> Base TLV_MAX_DATA on the 4K firmware page instead. Nothing changes on
> hosts with 4K pages.
> 
> Fixes: c6203e678cc9 ("eth: fbnic: Add message parsing for FW messages")
> Signed-off-by: Alexander Duyck <alexanderduyck@fb.com>

Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
