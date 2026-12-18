Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602822;
	b=pnwbHJjk0mGer18UymYo9OzKj3X7ECW5Bo5DbJvtXlbSdkgnE6FzxS7bOzdq5xsxkJkx
	 BZuJMcXLG/JWjVthptYFO2F21n/yGXt2/h/Qn6phJzRmBp7QVEmgbG8pr6uZ00o2W4rVQ
	 S6s42RtoosrNgT7nKgLdDO9RiKmH2uoFJIVAVij6T9kkNNb1jte5ZkzZS7fiRiIwsWcJf
	 5W7UJOCcf7h3zGS42Gfus0uFontjMeDls3xuOnDICPlbLVZe2gzqXo3iHwGK/3Yma+42G
	 rPdhkXHU2BFyiw/IaOEaejsRjoySPxxP7rl2YAgNqgCWk4aqZCOiWw+SJHaCwDi8lQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602822;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=wePrirynwED8Lnn8XlPFdDxx5AKe+3X8Lv9d6YMArLs=;
	b=Enb5uJIAcSvfaJr+xN15ou0w+1VLtrWlRGxVFWmQxyVFnoGGIFVeF3WK64/mS/54TbkE
	 KhCfbotAFQdBkSTaExPb6AnhlgCwbu0/9lX3kTVIP4KMMpSoq/1xvecU9ZT9v3YUDDvkR
	 EGb3tYP8nQ4k0HDuOwfLhwmseY0Bj+sfqlTU04LC0+jEgIA3xgYU/t2XRP1XVNDPfm2HS
	 Q+w5Y+B+pD6LIawVFs7gTsrV7w7LBPbL18WqXmDQsckoOdOZHJG5XrrnV4n0g+K9DaiEu
	 MkvXGGmoHVZ/Ug5IFqjJ6/kmMvUbcKt1t5A+NKr0Elx5HY88tkB6HmT3q7G4ORKEImA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=SumsBJ8g;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4271606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 14:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4271606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=SumsBJ8g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797602821; x=1829138821;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=UKeVF7lCt/LqmZUdH+8ukHrw6gQzDnuyxUKO1wIqTqc=;
  b=SumsBJ8gNkqxl+h+m6Qm8bTo2VKdBJgOhQySIQXO0MZdhhly4iHUgFYx
   PHRVgULqqxl/Y3OwDV0piULpcIpaLlWNbZg0mztMoVFiee1IyqG5c3wtE
   eBzwtwwBPDARryeEhzJLX9pVTRRJ0y9kTSYrrrH5zxYfKjbsFOU5y/Pfx
   zS2fvDXyjdjhT0rB3cfRDG2IFSlAX7PeMxhxw+RyDSq8ubEppUgPjhCJ2
   YUz8ouCc5PHwaNE+9VbkOE5RrewhpNHfzMGJPRiX+aC8Y7xpuJzLGl1iW
   jHWzDUwvhUBUpKkL1HVSXcoIR28d74QyvplGrY4ujLsmJFsMXJ34VV20b
   Q==;
X-CSE-ConnectionGUID: w8+43J4cTJiH/scT4jYNbg==
X-CSE-MsgGUID: VhwbHwxxSCK0uHcw22trjQ==
X-IronPort-AV: E=Sophos;i="6.29,107,1794898800"; 
   d="scan'208";a="67094274"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 07:07:00 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 18 Dec 2026 07:07:00 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Fri, 18 Dec 2026 07:06:59 -0700
Date: Fri, 18 Dec 2026 15:06:58 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Simon Horman <horms@kernel.org>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
	<netdev@vger.kernel.org>
Subject: Re: [PATCH net-next] MAINTAINERS: Add dcbnl.h to NETWORKING [GENERAL]
Message-ID: <20261218140658.r7lflvfvxnuflvrl@DEN-DL-M70577.microsemi.net>
References: <20261214-dcbnl-maint-v1-1-e70c2cf241af@kernel.org>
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
In-Reply-To: <20261214-dcbnl-maint-v1-1-e70c2cf241af@kernel.org>

> This is part of an ongoing effort to assign a section in MAINTAINERS to
> header files related to Networking. In this case dcbnl.h
> 
> Signed-off-by: Simon Horman <horms@kernel.org>
> ---
>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 0675dbf094ac..2c9b81749c2e 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -19572,6 +19572,7 @@ F:	include/linux/sctp.h
>  F:	include/linux/seq_file_net.h
>  F:	include/linux/skbuff*
>  F:	include/net/
> +F:	include/uapi/linux/dcbnl.h
>  F:	include/uapi/linux/ethtool.h
>  F:	include/uapi/linux/genetlink.h
>  F:	include/uapi/linux/hsr_netlink.h

Reviewed-by: Daniel Machon <daniel.machon@microchip.com>

