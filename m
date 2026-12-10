Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884066;
	b=nX99EnZB0i8c5aoTp0jegbZInPsWp9boVXlb/p70CtH8O40qWNSRSR3dkAdqmvd9RimK
	 pnWoA/I+xxuKaAtaV7IQXvGF+jBECYTS5m/CgiJPSBIzp5wf236JzFie43MyIHypP/tLL
	 Fh5+HTdN20kc7cAd+rmUAN7QedOlhJgzKbR08m/GtwhXGMPJy0Yzfmm9xVrskNUgKEHCF
	 DKJI8wQXaUFrGeB9wjVi0FiBWq1dY9vLADPPnMi+bLtC7W2L6vaSal362y05RhAbwfpL1
	 3u1JjLg2cqjoX6axkULykmsiNGTqhcwwmXr4v8NlkRudha5ZsLAvR6SwNEbsoSJZJqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884066;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=cBEUXV1a1ZbGti3nGGD9cZFsPetA9ljXxUmd29/XlmI=;
	b=LVyqSxxZa2UUqYKRIC6oapHRszBy8QoBP5kuSKYlJT5cuE+HomWZlA0r0WJ8yflf1oEv
	 Lil0fDcrDKuZkWKNmkLCzZcYgdsdPpmf62rKcxYzHmy2cmOe2iJx8f3/MndSUo4yz76lP
	 a5W6erYkgYqtLncKRUflJxdqApb26gCZ/jCmXfLaQIaqShNItWea72jAXBGwGUIANSaoo
	 /46VU9/RP2quxfH/h7DKc7rzepmmJyd/9vSX5tHNMRIOVEGboZ56GNg9Mtkg+BHqaiAdV
	 iATU6WA+WYguaP0ez84bJtK6elLQzzqD/dkx2Kk5y2Jv5oBCoJg0BDtc08rGvQKPuKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=WYBrzQ7A;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FCD3606A323
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FCD3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=WYBrzQ7A
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 563EF3FE37
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:27:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796884058;
	bh=cBEUXV1a1ZbGti3nGGD9cZFsPetA9ljXxUmd29/XlmI=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:In-Reply-To;
	b=WYBrzQ7A5gTCcvxZR5QehWJEY0soLkWmCSax6ys+bc86i7ZKP3YqS2CPHn/uEkehL
	 PjBnh+mrgeS6Y8tgfARF6pW9HNY83aXxmK/mAj3Tdg84kvZ4GZo35jWJWPV/1LOnkI
	 XYGj/WGeoKm+vZChW46VgODagQEfIMxI/Tl3B2LU75Ur9woJm1pwugMfZqvlqbaQyd
	 3V+FyO3H5lm+qqlmy9ywZL1kWInS0qp1DJ2yvUEsRn353ycYPR03Kbn7/jaJnEIHTe
	 8pbDE7ZSO2STLtqIm1TvDuXi4oQzQN7ecVQKEwsfwPqkLAtsdLPE0RoLDrkZaMSHuj
	 wDy7DVtWb4ZB2BxRbw4mng1GAeYQFx2Tgqm3yb8kwEVkewv47nkikH8v1MAQ/KpE1L
	 2E3I54MP8+4juJ0g6lHGOJ/zvBlUDvvgvVobqXpsxPfMkAgvb5N3T7JKC4R8bwgvBA
	 oft7HFI+Bh4RtozOHUtTJ7ULeOWpNTL1GF7E5lE9aIfBUfBZJmeafUoPe9KCmbGr0h
	 vBc8JefNVf+pAcUmOk82kPkRMbgAA/yeFUP0HC0zSBZWzldcfSxiIXJftKtopVlJFB
	 MyqxEqpCdwciQWVjqCw/773Gz66ivD+4uYzYNUcDfZh7m8E+D17kakBkpjqRzQgvR/
	 zsrXRZc4GXOVxWgOzCyLIQaE=
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cde7b015b0cso137226a12.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 22:27:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796884056; x=1797488856;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBEUXV1a1ZbGti3nGGD9cZFsPetA9ljXxUmd29/XlmI=;
        b=DkwR88DI7HzC6bk8saLaCxCnHGKEuluSp5O6aRGleQC7Mi7JqJ7tZr5GMV5I7gNkzQ
         geQYtNZu38xZfsh8k3iKD91hiEwF6wB2KVcEubegvMnB849xiMtb0V7sdfOxg8QtGF2l
         PS0TqLGUlhy9s9s77jTPAykLvPJvfWtqRuV6eep3EPlg2Ut6xsoXEhoDKVDgAKnFJx4g
         panqrOim4rhKis/cUYAlGqCeKoS60y12OC+P0Q31EJq5dEkAFv6fto3Dth1j4PeZvYr0
         q/sY1O8WLC3yd1kOzugCeP68onO/Kargwwbj8hEHz4ojroKNNVAtd5lgJqpa4iOKtVmK
         FFWg==
X-Forwarded-Encrypted: i=1; AL+hErHis8F/t8JQq9btH76xyvLiUsFJNleIYXB6lKdPDFaQ/atJT4kPMJThziCDCw4GRvRt0We7Jss=@vger.kernel.org
X-Gm-Message-State: AB4q+uF62oUU09pQzjXMPmM4rsyae7a9HM+aep3OKd0D+1t/fRslFchz
	plScIMZPvd1hEF2LGMJBlvKVeHcCnHTP/8ICuoOPUwbVqamHcqhzStYCkrJe3WXy4S4+Xi3oE7B
	GOfIKOY7fwbT86xJjtZ4jSj9Cjpm2JP4rn6Y+YdNd1Rm8Ivw67vXfv1T4O1QJwhmHjkFfcEB7dQ
	==
X-Gm-Gg: AZFdTZeFEcOOSIVy5BaALRFCxCGm+bE0nO4ChMXdhe37kaE12rbfCBnODEQPvhdMKK2
	GdtwRkT87PHIUaCyVhTJGzlxyxIhYcSK/aayrJ+QQSFmgfeAas2okGNcj0G3z4+aBkD6/WbY96e
	YVm+0doXiOtcYRSrSL0Y8HrX76KXYwq1JJB4NYI9C4gcPleOnXJjo82bT2pa/2CDMWqjFfChe+B
	nPPAXtASUi67HAs2hRTjCQfBP+tML4wxMrMZvMtueJWP3uVEzt94BxIncjx4OueINx7xyA3fGkN
	ZPh6mZ6PS+s1hHVlNmMU3AihltoPjMf4VgqqkajDduwnM13PHQu8b3z38HfDVOuroOCGt/oPmWj
	ThSTORxNa/IALX6feMCGgD56Vx+way7NbSpG0eLr1lfvY02nsy/DCn2E2bjNEYUvHDWqpKS/VqS
	J+qFlKXcbhBO5mJQHuzSmYUY6APKVBBDBGi1p+awapaMq4JDRGbBxpkCqjV6LAkvO3pvxn2rwuk
	FJwP/+yuloATGLgaWe6SKCQWXAo+aw17K1HuERdUYAS9TE1K5GDlgsPwbXxj9mRfvYeUW4gfSmB
X-Received: by 2002:a17:90b:2d50:b0:3ab:a188:b898 with SMTP id 98e67ed59e1d1-3b8703c8749mr8104201a91.2.1796884056505;
        Wed, 09 Dec 2026 22:27:36 -0800 (PST)
X-Received: by 2002:a17:90b:2d50:b0:3ab:a188:b898 with SMTP id 98e67ed59e1d1-3b8703c8749mr8104174a91.2.1796884056074;
        Wed, 09 Dec 2026 22:27:36 -0800 (PST)
Received: from localhost (2001-b011-2008-63d2-e2ad-839c-8d60-1b1f.dynamic-ip6.hinet.net. [2001:b011:2008:63d2:e2ad:839c:8d60:1b1f])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d35858asm2385368a91.4.2026.12.09.22.27.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:27:35 -0800 (PST)
Date: Thu, 10 Dec 2026 14:27:34 +0800
From: ChunAn Wu <an.wu@canonical.com>
To: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>, pmenzel@molgen.mpg.de
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com,
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH iwl-net v2] e1000e: add Dell Pro 14 systems to disable K1
 list
Message-ID: <axpGVq35DvkwNkBw@an-XPS-15-9520>
References: <20261209011831.445883-1-an.wu@canonical.com>
 <772a18fb-ba5f-4929-bf30-29f1d15218bb@intel.com>
 <axkOu5fb0pSnve7K@an-XPS-15-9520>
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
In-Reply-To: <axkOu5fb0pSnve7K@an-XPS-15-9520>

Hi Dima, Paul
With the patches you provided, I got postive results from all affected platforms.
I think we can drop this patch.
Thank you for your patience and review.

BR
  An
