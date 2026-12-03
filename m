Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268035;
	b=Riq5R8FlhgoCZ2mnwxxgXhJEVyLkujoFd6OViJteDlNV9zL4nFKj6h+bTBRW5eb+OvNb
	 0VwscKU170XJlH84ln3nM7dvU+t3+RcQhO4cqH1noj0CKPmf12HpVMpcepW/bsvHVsSxl
	 e+5HdGDu31/tjMUU4nkPua2d3Z5LeCJ2aOAPmMc4HbtDHgoVXCzbBfVAVvXToWW/164e3
	 O21A0BbfCaFAlpVMzTzPEh8gw3wlumeUW/+QByu7WfVJDN6LStDVbQ9Rs7sspjTRtn+eN
	 E1DNluWuYTvKrtO1U5MPT5TiR4b/keNin7HpJyCt+AksZowa5zcSye16G9cZm51wUHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fa5+/s4C8bANdG/qbg1265bGnG21v+Ys9kwVkAqPoMw=;
	b=jjcXoXIIItju53L1+/tEHzq1bcFwgIXwpm9lIUuf+OoH35+KliG4quoZV2WzhpQGUNQ8
	 BzgikZAb0uj9y0dnpeD6PyszMVUBhx2RzZlwsjQplGLuIg7f6h1hnWBv9b6w82OIP4Nxp
	 x/O5x4Jw5Z7mv45TSxMx6u1lMsVFoc6Gqu65BMJhupweg9hxw7xE2P7rZqO0Idt68dS9z
	 wDlb97TaI7XRtYBOHU1bpmL9tLZtfsg+1MQQ/qfgJSTfXF/LIILos7XkSOu6J/nwBgfSR
	 bRZLvcQD3tzosOGtmov1c50oW7h8kIzQ65wz1aY0v7TDULwED512KJdevyYva+3CpwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZUFuvAZG;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 223DB606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 03:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 223DB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZUFuvAZG
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cddac941ed1so6238914a12.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 19:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796268034; x=1796872834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fa5+/s4C8bANdG/qbg1265bGnG21v+Ys9kwVkAqPoMw=;
        b=ZUFuvAZG6Oj0gZyQMd0WDgyVCymYeTWhXZCe4p/wrocNl++6EWcaySIUXalVuNUcCo
         hVMuhJn3m+gQQNM9gRsmK6mJcNtNFSpbJI5bhnQEUqw800QtNhccNJWruo3MnZUS38HW
         LCufJanva6CUhLueSYVtuZB9ocY1y1OnutKdVUkxpeRHyxF2D9PhyIN6SbhXABWJoIus
         YrDcxAk6xJOVdzv4Y+lR7ZXM4qdAzd3XqvDn2Lh6ickTK2h6qkSWYrOOtyqvSMhzjeWM
         LlePbJp+5Hmo5deb9HsWsF2uyjDI789PkFYRNVC6dNAGxXRNZ4be2EDS+vewpCqPcD4K
         FTkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796268034; x=1796872834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fa5+/s4C8bANdG/qbg1265bGnG21v+Ys9kwVkAqPoMw=;
        b=e4GZiLTlWjP4cJRHkePqTv0OO+fHDcnu5lRa8vjXQC7ikE0kBdCxkIuCsH77yxWy2F
         76H/F/EgOb226zmS8SYqHNDAukCw69aw2DOfP2rsPvTdNxqairdo2tEFQ1qdM1Vb85ej
         KqmeeDF7kuLTSLXl14dfqYncPLABP5z+/Kn53BXNhPErHr0+oLF5mVI07IJPEnAPIrCv
         QLNnOyMm0xhQDBzsJPXWVf9CtZaqXYf3aMkyCFRjNUjW21L7/DOWhC8wA/4WtBp4alXD
         wwtPAKxX94B5XZk3vA8sKXdYsY7/JvdIUOI0Kjj6EL1Nj85S5E+zap2kW4qveIw0EU1F
         MUDQ==
X-Forwarded-Encrypted: i=1; AL+hErEkGTTEITflXmSFsieiPETAZTkmTnJ3nrZ5HPFPoIT1ex3bbhmBf7qJToBFU9JJvMnn3HgI9zs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Xz4aovh4zAXeQjz41D2zkYLPJ/cM8EMRHIuymaF0C+y5qTB9y
	5IVlVnla0Ut+Bt5TNIXJ5yQzQQXe5yOjBvDZqoVX2+2efal5KSlgHnO+gFPvpVmSbA==
X-Gm-Gg: AZFdTZfshgoFKXV/cPs50pMj5YdAQCCyH/2qKCM2HLreqIFlnadm8TWygz8Y/y6bJN9
	CIRgFw3Guzsug/cL9O+K1xBM+NC3fqr99z0U8Mvpwew2rVQ/egIPXIImE13CMTlcqcxoour0dRm
	OXFZeYlHBroiTfIZYoZYqU6876V7FVKdS1mwW8i0j3GydEZdFlXLpDbN7WZHqrU5WECEq0j9QuH
	sUouGrJCwvR09f5NIJ7u8iJ+uzVtJIodMwWbWSJB7rOjkdYdnHCj8QL3OR+xsn/5uuoNj2y9uiq
	+ZLQAra26+re30BZvFHU+sx5GbPpy2k+GQbcJwtBMUC3n/ihqW+N0TCTqmlPjxqtL823D6H+f9J
	yEEssZrGlnb0U+4sKNcarZOV4EgmTuZ1Hkffz4LPfV0Mw7k3VoW8BVKtbs9vxTNSxYgm0DSg6+D
	urkQ7YSYizvhI10np6Oe+ec/G7CyvxR2NN2iBbWrs6WA0bBoiGx2MDYK0whjZAy7XPKYQ5DfsI2
	1OMjBy85EZw/T9yCn/vkEe9SEFuAEjQdYVIAN9zCSECkUnvsWASHs7TNld91lgG6pnm4yk+/7oC
	heZsHF3wLPG/XzsXdzGOn1+ihc87xI96TloKM4hmuFvBmB7WSvx5ytVZfmctvaTxVmQVfk5sH1W
	dT0VdtQBHC/JNh9HkF54=
X-Received: by 2002:a17:90b:39a7:b0:3b0:ac2c:1619 with SMTP id 98e67ed59e1d1-3b41c961e33mr41213722a91.39.1796268034224;
        Wed, 02 Dec 2026 19:20:34 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b457a58d04sm29141298a91.0.2026.12.02.19.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:20:33 -0800 (PST)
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
Subject: Re: [PATCH net-next v3 2/3] net: ethernet: ti: am65-cpts: wait after each event FIFO pop
Date: Thu,  3 Dec 2026 10:20:26 +0700
Message-ID: <20261203032026.3938698-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179626594448.3146.5046422925015545198@kernel.org>
References: <11860c23c6bf9e54dfb10715615641aab8415ee1.1796179313.git.jjc@jclark.com> <179626594448.3146.5046422925015545198@kernel.org>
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

> [Severity: Low]
> Should this have a Fixes: tag? The EVENT_POP write with no wait after it
> in am65_cpts_fifo_pop_event() has not changed since the driver was added:

I omitted the Fixes: tag because I haven't seen the failure. This patch
is just to make the driver follow the TRM's procedure.

James
