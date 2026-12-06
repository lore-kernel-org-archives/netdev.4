Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576272;
	b=ZLipc7YaM3/i+MzAJN2yqg8Hnv2wwvStQd7njsf6g7kNfWsXTPf7I4MkcGRi1/Jv1ocg
	 JThBV68/zi76UakHtDw3GIhkIgSFQQCdz8pJm3NvyoNkFqZAB/SnAva/Wu8SlVPQDCbXc
	 PjEBuwP5YQdILyajwpuBI78O2AJr12+rhnLu4EnbePq2XWk7QN73bI66n6IHQBNuKp0g+
	 UBOgnWTzcBBlCv6qBUuQmN1P6pxVZbNzFCt3dtSgRXcsO4G328m76e6wOpj0AT+zPLHMg
	 chptnXGJ8hQQxTDmq0GfBydnHqK+U3GOPao24HhfuKLFKGei7u4DILM6lkQr1Y2Uhcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oNEw0D1T41IUt9womQGHSegUN7AnaRA4UV3BlbkoALY=;
	b=sv1J8+6IC/+0GXdNTtjEpHJGGYnzMSF58O5Ojgdy03zVUk8SuOxyzwBLp1TBPrVdMCJK
	 djxAubp3I3p3WdDPmoCg3MM0dIWTlRyya7nYH1UUc1Dk5/in+5QeVEgi5z5f7+A4v2taF
	 8Yk/8bOLUXIOPN8crkNWVunCrQNJlQDHjff0Mq0HbE0ZmNbduR8hC50UIICo5wc+I2CM7
	 DIKz/z3OWdKfglSQ9f3TZy7JNePznM39RY8RCDqcIm9YydHHNpL6zIMfSepOugpE5w3Y5
	 cYYXzb9l6uT3ubvUqH1M5NORArSX8jfLTJGhjbT4OawHm3yHw3v/hRf/3hCdGsJOnIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zYqHnOMi;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D1B560A260B
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 16:57:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D1B560A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zYqHnOMi
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso29392195e9.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 08:57:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576270; x=1797181070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oNEw0D1T41IUt9womQGHSegUN7AnaRA4UV3BlbkoALY=;
        b=zYqHnOMi+w8Bp8Dt5+voXO4Cq8dCTvXZTsbJ0W4eNNbWBneGRR4ECeVOxliaXzDBtm
         j8OHz4r/Agi6XQPcfxyYXeNNAswCzAptsSYT2kY0l0owYecJCcJm+Bg2DOQusgOLRJ8M
         7pJdfHxR/J/NLPrXWrM++YqJph8Q2wZc6rAvJkldaljl5vfkrkEP392lU8hJpC8wFBAM
         jelL2bwDY96M1vFItaeloO1jZsgJwRg2ycGq5dlrJP6gzeGN9jWiqiLsskfX9hQx+dv6
         3VR4HvYGIQcFUMVLCg4D7Uf2Y3eWjdAh42VlWoznHeiliYoq6ZmzvNUQNrIuigAIXq4p
         nrWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576270; x=1797181070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oNEw0D1T41IUt9womQGHSegUN7AnaRA4UV3BlbkoALY=;
        b=yNZzLWYVIG/F7eG+lyCYdaZQ2gTwwC3O1OIVP8+WXnNdPwXbR97hA69E9LR62T9w6k
         +yWwt/qqUoozj9iZyZB5T5YphtPV9f2dAypGDgf+msShlFcmnpFpGgRqnWyTTeU5S6Sy
         v1mLNN43qOqevFxDudioKIvBm6NWDKUKEK3clZlp7Z8MIMLpXVMDPO8VKubc+A1b9yDl
         CBEfxDxq2wdLs+sCZNMN9bfwJeXMGMU8d5GtMN1Vg10os3eB0HaRWAiT5j99O8J7Foi8
         nKbU3n19Jn42vmEHxCOSb6fPa+hSgbkUlKMflv/oyB3w0vjvjHOJDFunr7aUtdediy7X
         /NqQ==
X-Gm-Message-State: APuU4Z/76I/pnYgaklS54B3S20B11w11oTIGrd7y8Gcx1tODHbYg4IXJ
	8BURQXR1hJ8nzC8Q8yTPf92tA+pMM+YoVwXc/l9/EIauTrPll+JOAUFH
X-Gm-Gg: AZFdTZffezd0vd2FAI04aO67c6AEDQ10K4fQHMYNJea9rjz4A9EXTCwSugthUqeZGgZ
	7p8xMX8Z+ByrbbfYpkDFZvZS8ihFyvudg5iExSmABTOZz1Ln2K3djgszCGDfyRNM6zPqySGkb/Y
	d28yxhBA3e3LU6snPg+2DsY5TY5oBETyc4BffUHa6ewLINOl5ggNrSFkcQ1O8EtofrsGCeCi9dM
	AFGSLTDhXpZic6DuiSnblCjfJbRuDYJ8GiOU1Bmoopa/aZIlDt0IZHD+6rZ5cak+ZWyEFVynCt5
	7AFuDc5rduLNqDKyYZun5cp+hj305rX4lCgTeCoOj3upFOqArvXYID5FZ9KgSDIJauOzPlLiqsF
	ys1PT8pZHu7yVQQ0wl2YlS8sCafMUrmpcHp6oOfzTuOmMTpQ61tWSnY2M91SkRlsMgSgPfhCf1M
	tngbOqkkTV48zAQwLOpiicudCt0jrzuXlQwkqMSDdOQFT3QrbK2P4Kmyl8ggYacsHoSPZ0cePml
	D8QLZai5iPSZc3nSthc4zcpBJnDQj7AjzOIfkk4ENzZBlJphMsIAHb6yOn+p1/JF6QphQvZ47s/
	38AO1LPdivokaqDTqIBATTXnXqH8Nzz06BJitCpr8x4Q47kfAslcdhDqrvLxsfMG5ATC6PuOWQ=
	=
X-Received: by 2002:a05:600c:1d8e:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bbeb89ba77mr165361865e9.19.1796576270452;
        Sun, 06 Dec 2026 08:57:50 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8aadsm18472648f8f.18.2026.12.06.08.57.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:50 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH net-next 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Sun,  6 Dec 2026 17:57:44 +0100
Message-ID: <20261206165745.71153-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <5d62463a-0a8e-497c-92d1-12b8d513c110@broadcom.com>
References: <20261204143652.386911-1-wafgo01@gmail.com> <5d62463a-0a8e-497c-92d1-12b8d513c110@broadcom.com>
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

Hi Florian,

On 12/4/26 19:22, Florian Fainelli wrote:
> A separate driver makes sense here, bcmsysport.c is an older version of
> the block which does not have all of the features and the register
> layout is different. We could consider creating a sort of UniMAC library
> at some point to serve all of our drivers: genet, bcmsysport, asp2,
> bcm4908_enet, and bcmbca_sysport.

Thanks. A common UniMAC library sounds good, I can help with it when
this driver is in.

> Are you going to add support for the Archer data path as well?

Not in this series. I would like to look at it later, but I cannot
promise it now. The Archer parts (classifier, SPE, TM) are only binary
objects in the GPL sources, so I would need to reverse engineer them.
I think upstream this would be nf_flowtable offload like mtk_ppe, and
that makes sense only after the LAN switch (BCM53134) works. This is my
next step.

If there is some documentation for the classifier and SPE that Broadcom
can share, this would help a lot.

Thanks,
Wadim
