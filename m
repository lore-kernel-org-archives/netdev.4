Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644768;
	b=xb+fmlPC9/3CxSKviZ4acehNuyH2P5FKp3ccKY8bYTRd3y9Apl1n+TT2gYOHorD7+2Md
	 CccWY5TGbctLaGOX+6ivtdmtUcv4FnR65gGTPfbPIMMp+Wc4nCaiHtrgEw5sVmorb8aLS
	 vBbluQzzorcpDqQp440ksFGhiZQTtKOgWqCi/O3C1iGlcCNQCahuZFNYcm+hyBVpI6zA+
	 Xlwhf/y2YuDX2ooD/5mzZODjPmZ0ueXh0AkJx5atcoAcYS1oAb2bdjeDn63vt6LBIC8iW
	 JFeCXiQ28Ds1vpsVISYUQzdH3vCOvt5bhtRauHH0pdG7GYLwM6LZ/u3NZldNZg+jpQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644768;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=VliV54ZA13n7ydqaobjGUkn3EMjVdS3ULUPiUaWfOd4=;
	b=x3e2pzhABbtjl4ivBIaiVdS8VMTZR6av9299Y6dO/tYJi/9v4PArBPLJRRIRenNaDTx5
	 KiQOvk/uPTbb+OcR1lM1hgE5XxBIKeea3TekzJ0NpM4VBvSWbBW9YCCnrkvobrRSES/jp
	 J59DcWHiE9QsVcGmIN9J0QM5gTOJIIkQVIi48rDoEoDXivQXbMAjR8oeUCTToDGn+h50g
	 TNOjghbWGOUcbROjtzF+C6rqczNsPALh2uVh+jkykvQl9+uEW0eB6rGDPa2aJuDrh5QPm
	 60TaSRKgUZWpjrUmIl1oIcn5whyuzNfxwtWZlPDDBCyX1VuIVTkUWlQ4IYYxDfF9+gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=iIz3pzTR;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6B2606C674
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 11:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E6B2606C674
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=iIz3pzTR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796644768; x=1828180768;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=dOKsTj5Ft/I9u4JVO3nRFIo+cKJ11u+p4LIHyLQxiuw=;
  b=iIz3pzTRmq5yRnLG7sC9tZVcF8qIb9qZMtMXbxc/aqZAfqHuRilWufLN
   lncu1/F27iIfFlj3zyqYnanA6rBeVbxyAiMMaTv3vZjfvxW2GRyniw74R
   XcSch8VUca15cHvDhaSEEWUHGn5TPSp2Q66L6BLAq6ae29CKqCMJk+eo8
   L05Y9fj1WfgcRpxX12RloOjw/kgnU/U19xt7ocL/if8pPltlgNUdSz9Mv
   d4jrHlBi3aS+kJgPd+7wQjNqlRpqNQXsD/fHDXVUD63zzDRz8LyAL7YiB
   WyzOZZ83lHY6Sr+AjYWvL4JUREq4un5qnd1PBk913fhsFIl/StDwgyyAq
   Q==;
X-CSE-ConnectionGUID: P3x/zS3KTnufjaXO0GZq8Q==
X-CSE-MsgGUID: zdQKZbRHSTCcb027djdX4Q==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; 
   d="scan'208";a="78475847"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:59:27 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.87.72) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 7 Dec 2026 04:59:26 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 7 Dec 2026 04:59:24 -0700
Date: Mon, 7 Dec 2026 12:59:24 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Wanhui Fu <fuwh1120@163.com>
CC: <andrew@lunn.ch>, <olteanv@gmail.com>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<rmk+kernel@armlinux.org.uk>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next] net: dsa: mv88e6xxx: Free irq if checker setup
 fails
Message-ID: <20261207115924.yftezwshpqbtjpzj@DEN-DL-M70577.microsemi.net>
References: <20261204080153.1587161-1-fuwh1120@163.com>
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
In-Reply-To: <20261204080153.1587161-1-fuwh1120@163.com>

> mv88e639x_pcs_setup_irq() may successfully request an irq. If
> enabling the checker fails, the PCS structure is freed without
> freeing the irq, potentially causing a use-after-free.
> 
> Free the irq on error path if it was successfully requested.
> 
> Found by a self-developed static analysis tool and compile-
> test passed.
> 
> Fixes: e5b732a275f5 ("net: dsa: mv88e6xxx: convert 88e639x to phylink_pcs")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>

Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
