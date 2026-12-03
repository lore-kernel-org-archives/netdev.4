Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268043;
	b=EmQkm0NZFS18ZGR+XCy3AI2vgPjbznHSLyPNV4uVSR1jKmTEL/g8xn+z/vt03u1NfTac
	 jI45AmM2ZoVn1O4ZSEhgWt0Z/aBWE2oCE8FaQ1CuqlSisOZmTUg7SNkNoRcGj2GmNvXrL
	 iDA9rdjGBUXfWxir8pC2Py0PHwGXvDzc6DcrmJcVkpEBiFkFM/MdovqtEo2y9ZI4Wll3k
	 xhNZ8EI2XEsngIkKOpN/isbSZCPGqHrzQQjSLXZugu1Dh12Aun9AXoLswN1uyJ9DqjyAn
	 1cdgjYRYH62l1X2tT0rgGYKAfzs1cBFZqi/DAwn3Hvj6/MtXx5tiiBNT+xn1upzh/NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SRysOtQ1GcCxSIip6OSH5OwlcazymNbAVcMBxFSUqS0=;
	b=Y5D5FAnztoY3zGGBVRQyYEYohL1hPoTY8apm/iQrpd9LyeTS6Y6GGbtF5lQU4MvaH4H6
	 SToh+4ZTRNjCLBdR8ZThM4ysfwaDVp3Xubgyeakeahm1212/R7bUv/26dWb0Vk14D+QFK
	 ZijmI3TrxyRIZur7xBjf31hUgqFwtAkcNnGXSCXnS+iXYEo3BeE7ZlM9wgI4cGTqz5qLK
	 HKx0M+xbzuX4m/9yxynBfL8ZcJNtmQB6FkqjhpV5RKeH99peXhupVMC4aLnHR/7zCcc8t
	 EIDEj9mjVcnjOcI+8NMGs13xCycitNjU0whJmlv7SHqvm5o74SIhatxsGQWET1GFpQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QGNK+C6X;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF260606A32C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 03:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF260606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QGNK+C6X
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-89d6bd67045so270560b3a.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 19:20:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796268042; x=1796872842; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SRysOtQ1GcCxSIip6OSH5OwlcazymNbAVcMBxFSUqS0=;
        b=QGNK+C6XeakGJSM2IRCrb9DoJ3+WQ+BD/78OL50wBx++cde+Pog4ETuzMrzN8ti0y+
         xD1GN+aXK1ppQ5sC0hRJ33rDZ3g7iofPU8eKjlTKFpNWEhu7S5lZ1mdhYo9MDLzIlOit
         4wAK61PvgfLGM8f8zYq6psp2IKUnvzSyEeXE+xhnZqDUbxoVe7uA/4Cu74T0pXv5DbSs
         3cLX/nHIBsQm4BrES6I1CrmANMAylh547ULlUqxqB/jqoDeRLh1z7p/tnoV17hlgxaqv
         fG6cXDSyVeEqrYeo2QdUybwJyMTIVBnnmd7KgEvfXJ6+c4m+XYMU1SuoDiKy+v2EqcUU
         Zf+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796268042; x=1796872842;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SRysOtQ1GcCxSIip6OSH5OwlcazymNbAVcMBxFSUqS0=;
        b=vT+70zsPFG9n23GSl1GSueDM+CHH79j2Jrp+DRLg0zZtOld5uavPmhki7ClAF5rLR2
         uNDX/I8msqf01eWMx7KQGD9QKsgxJsKCdWb/LAeu6w03VhbL7b9Wshav8UwzCMOqdZgv
         UY/TdRieoHzmlXvGKjh+7fA7Abf6n+tX3eNdrLJHeXmdAx76w/MGCzLqIQFooBASaPh+
         L8B6OXtp2LCT3TSNTdc9ewdWKErXTGoR/KyYiPOBdMLPSrqCQBMN/H/2v+8FhsTYAAoS
         ZJjBPSEd8EviZQQVMMlzLlXIvK5BFOosgRUFRFaSJB4YO4S2fBsp2yyaX9V5UqehHw81
         Nk3Q==
X-Forwarded-Encrypted: i=1; AL+hErE2vFmrc8Xi5mki6/4VUgp8wqahXSccsHFQcULIqaIPN+hWdnPn9K6Kd7SaOOseUKGO/fRECBw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kPq06sdKCNY3gMvrUEQbgaUN1pnk8m88P350j+Opgmi6GS8z7
	tSY3eD7XHv10QxAOIrzby6TTk7Y8rKMK+Aw9kxnCWyLxgMKbCoacgo6vTOeKowwsCw==
X-Gm-Gg: AZFdTZfuishh3/MrzWsojHVnyes/resmZSKbav3ZPIiLrBlxabOckrwbRKZLT96Us7u
	CWpfICTd0VZG7Y/bR00ORztrnstnTJEiergyPoyH+5DzNYz0KavXIWufCV71AepGouiihDLVGL3
	DgzbD2nNQW8BCaI9vxVPhgKQYAyfy4fO6sPJsf82s/iCBbpG4jKnbj6xddJ9A0f1OgaN8rVUcwJ
	EjvWTAbkyp41sQPiJtZbNmj1Bn+4Qm++iugtpCbWkeko1dZfWjm+vRZeg073fMEsVc7LS9wDAff
	158Scyi7egUxEdP8UC+r8WrMQpaNdoKgM8LKh/1fXmiJhzuke9Jobq4mWsMZAPQjQ2XZBYPiS6A
	hK35w+yMg+kg+K7SB7DkKBUI6LYPEauHYF/8ypXDwdfywYLl/FnHr1Ai2UIxeT3CBxjuwE0MPWu
	hgmVxcJVHyY5HMmqiOzAJJlfUzmtHQglsyW42kYzIakyr3IKH6ztRNHnEbEdRRNITl6faoWV9pg
	cE4qHJu29rcvCIlgkyoHEE4sdHMzE3GyjJF4VSZgYHBBiKQX7nYCDR038gPg4WQ2OHvOvetF83I
	si8L94PKf2uyAdBMvGtYil+NJxRsqRLAu3qD33nRT0bfX2iGwzMSO1p4PpocYnRRw9P7sx6i+jR
	upJh5yzU31i9tPbq+SJZunXyfccbZ0t028bYp3Tys
X-Received: by 2002:a05:6a00:a209:b0:88b:8701:b869 with SMTP id d2e1a72fcca58-8dccbc1dc9emr507987b3a.24.1796268042158;
        Wed, 02 Dec 2026 19:20:42 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873b278f0sm22915229b3a.51.2026.12.02.19.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:20:41 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	richardcochran@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	s-vadapalli@ti.com,
	rogerq@kernel.org,
	bigeasy@linutronix.de,
	martin.kaistra@linutronix.de,
	vadim.fedorenko@linux.dev,
	r-sharma3@ti.com,
	robertcnelson@gmail.com,
	horms@kernel.org,
	nm@ti.com,
	vigneshr@ti.com,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v3 3/3] net: ethernet: ti: am65-cpts: implement PTP_SYS_OFFSET_PRECISE
Date: Thu,  3 Dec 2026 10:20:34 +0700
Message-ID: <20261203032034.3938726-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179626594629.3146.11520970966751095781@kernel.org>
References: <023fbf9c6866eb976bb77673aca2704b5c6121e7.1796179313.git.jjc@jclark.com> <179626594629.3146.11520970966751095781@kernel.org>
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

> [Severity: Medium]
> What happens here when the arch timer clocksource is reading the virtual
> counter with a non-zero CNTVOFF?
[ ... ]
> The commit message states the assumption:
>
>   The driver reads the GTC through the clocksource, which assumes that
>   the clocksource counter value equals the GTC count, that is a CNTVOFF
>   of 0.
>
> The code does not enforce it, though. Could getcrosststamp be withheld
> when !is_hyp_mode_available(), or the setup otherwise detected, so that
> an unsupported configuration gets -EOPNOTSUPP instead of wrong values?

is_hyp_mode_available() can't be used from a module. The other drivers
that cross-timestamp a hardware capture of the Arm counter
(dwmac-socfpga, and mlx5 and idpf on arm64) make the same assumption
without checking it. A check would belong in common code rather than in
each driver, so I would rather leave the assumption stated in the commit
message.

James
