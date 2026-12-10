Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880979;
	b=zUawr7hEXTuru27vFI/vGgwKZmwC8l+PBQIgRVq+yVFNHkQJW7Dn7dE23inWLSTIkZTj
	 ZVIxY+07WgwQ1f+PJVSvmhVJvWphmIrD5PArtJrI+XjpdAD7zyT0pD8n70OtJUAkG22JM
	 V0074YkBW6ubt3Bruk9a82ADwoWJtWcIxxl4WDOVXTkunmmpXZz6FRDG2gT7WJIp/EWVZ
	 JZrMnilohv44kDxst2jqfMchUnXFXWP0OFd/XWqQ1kqCb7Ske+hbtMOYErt3LNHzGcB1X
	 cLeWKt/l2PD7TUmUQ0wFgyYUVxsqDYaOLyIMnBO4BY/1asM5sVHt9FQSr/TCMYj5WRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1QdipOktYDrV0twsnDezu+GJvMocLyfmc7equQZf1iU=;
	b=TOuNUxN6IcvRGe/cR5HRne5I78bfQpzrQ3p5ItKlo4F0Qw8hZrN7dM2V+21N9RqonAL4
	 dO0I+H+Ls636x/SL7SsvBYTb3eJqkCcLxKWVfh/LUx+A8qyusPZtoncoVU3TLF+Uve+Pc
	 898wI7b9Nn0CTIeKAD9+S0q92K+orDKJjYQWgdS5LPE1VWzyxr8rYLnGTBXNkBVk1MXhQ
	 Thx93hNYAw2EtNCCuFANnSMA1GvTqJZ8M9oYuOp2JTHspPIZNok+lxUB/2NgggrUE9S2x
	 g3tTZww5L/8w2sGAGFQTgZGxf25ReLsUzpWYhUrXmENLkdXX1c0JLXoZToTf/Y+D3Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QZeBsvfu;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF73606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 05:36:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF73606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QZeBsvfu
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f066a193bbso13863525ad.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 21:36:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796880979; x=1797485779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1QdipOktYDrV0twsnDezu+GJvMocLyfmc7equQZf1iU=;
        b=QZeBsvfuE+NGI7pSv4LfiEalOTUh8vtk3z44X2/K+DV4DQoVhfWxDc2IXdasDstAaM
         imrok9RQ70yjwLEyK9V2cZ6jTueDgHXTDMxAbAPlPQ7dbKs0GFJDY1lsYGeOmyxI23+d
         z42OfXTZNpH2iaCce+0uZyyUlzYlLHairJmfG8nhGlj73XPRfL2v0nc4X6OCu/YZDHIO
         HlbcGE2154c0iJJSH70bmca/ytw/C9LaDzHWoHgPjgNbEW3rj8CABYVCMm2LGWKPrkfL
         hVjNkuunIQmhr1Lxjxt0MymGxhq05ls7dZe7VN/f4bu7CbaM7yjFUH2bgVsV8GH12X5b
         GaWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880979; x=1797485779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1QdipOktYDrV0twsnDezu+GJvMocLyfmc7equQZf1iU=;
        b=Z7N3cVafk3UiGDWt/HlHeJzHsXKDmnfj+OHVmLrcT/N6utxezJhWeHpCGrOQlU3cRB
         ax421yuizV19r5gqc8NidSeHBx40XuYCEXcheMUbT7NENiVFCCo16pX9zKXQPQDV0o/Q
         XVTn6mY5heXFVD32d5HPuZgLIGSTTxv08tfubUkNTUF+2MnOxixf342S8773QY59mRhw
         FKvgOdUBUy7LPZViStTkaFs5m43M9N4OQE0C37Emzym/U0Eght4VPNoJUX1xfZsUgxea
         C315VcGZRXPRmOKQ/Pq25PoNFqlcFuQi5Dp0IWlhq3hEGwlTq1OK+OGTMrnl3KlDAJTV
         eLgg==
X-Forwarded-Encrypted: i=1; AL+hErGneFQC0UKBwxa10FdfAn+PSiX5ZwigqC3zYL+kdTsulxTEDSuF9KSsK4ORbWBI/o5fJj1dKbY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+VyURPBHy4iJBDrLe77vMEIE6LZ+Jb49pHm7ZLhUXMQGEbeTK
	rswbpOGXwxUjmgweMQt2Sa7gcJlTAMghMoPaI+1n/xZ4B/xHwWeYiIrXncMq+jRfdw==
X-Gm-Gg: AZFdTZezKnZ1Dj4Pba/6BgRiofnSBCN+Si46AKCkLEaRt8I646RyX7p9QQICrSmdSbO
	b+dcMtRD320cHeTxIyu8Itx2nbDmJFFjcsCkRWjuYarABew+vVhrv9QaRYOaiRN942M9XyaezSG
	tJWW3O00POJ0sFzb+zmg6ws+tsgYIzn28jbFUO3EWBJ08+mPrJACClWBNRav55YmGisoFEcCS2W
	iIOO14A19l1vDlpEKkcjuPTLMlGxNH1i3DATOkrXuaqx0C9DYXvxEeoh6Yun3D8/iwC5N9m3j//
	RrziGcoRrpHHw4rdanZzDvKESoGtatm81WZ+baYV01QGBucEix/u08zpw12oXV+DPgB/YvGOXUB
	BEpKDpAR3bGmEC8BoIKZfDnsQwwbIcm1PStHTRhQQga5fgsFxoktNGXOiEAnblZ1OajpZjyzW7T
	7UypKcHlKM2Lgd2TVEoxZRe+hCU1zXtOPnbppeUlHostcPgVvPg/1muzSAQYG4Nl8B4HzaRL5Q0
	TYutEVJLM/DZicRv/FEaEK/ToaP8D4zydQJuW0XqQ1netzXq09oIfO0H1p9Tb2AiRh/HPJwGCIq
	nNNQYyejDWngdmPtQvPr6+s07DSwC7NWfV5qR5vw+OiidRp/gz93Jx9mY8MCLwa5QQ3rI+9SiuV
	1ylKkwSMpdWQhDFOBMLE=
X-Received: by 2002:a17:903:1585:b0:2f0:a113:4e46 with SMTP id d9443c01a7336-2f42c56e27bmr51451915ad.48.1796880978777;
        Wed, 09 Dec 2026 21:36:18 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3dde68sm30736595ad.52.2026.12.09.21.36.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:36:18 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	richardcochran@gmail.com,
	zxyan0222@gmail.com,
	muhammad.nazim.amirul.nazle.asmade@altera.com,
	rohan.g.thomas@altera.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next 2/3] net: stmmac: xgmac: collect TX timestamps in the timestamp interrupt handler
Date: Thu, 10 Dec 2026 12:36:13 +0700
Message-ID: <20261210053613.855139-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179687388934.3148.6963013045124008222@kernel.org>
References: <be42fb213842b0e3dab92cfefb8a3a238c559ead.1796744156.git.jjc@jclark.com> <179687388934.3148.6963013045124008222@kernel.org>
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
>
> Are these comments accurate?
[...]
> Could the two comments be reworded to match what ts_status_lock actually
> covers?

Yes, I'll fix them in v2.

> [Severity: Medium]
> The only place hw->tx_ts is emptied is dwxgmac2_core_init(), which runs
> from stmmac_hw_setup() on open and resume.
[...]
> Should hw->tx_ts also be reset on these paths, for example wherever the
> TX descriptors are freed and when priv->hwts_tx_en changes?

This is an existing bug: on these paths TX timestamps already get out
of step, with the uncollected ones left in the MAC's TX timestamp FIFO.
This patch doesn't make it worse. Fixing it means changing how the TX
path matches timestamps to packets, which has nothing to do with
external timestamps, so I think it would be better in a separate
patch.

> [Severity: Medium]
>
> When hw->tx_ts is full, this drops the oldest held timestamp. Can that
> attach timestamps to the wrong packets?
[...]
> Would it be better to drop the new capture when the queue is full, as the
> hardware does?

Yes, I'll fix this in v2.

> [Severity: Medium]
>
> This adds a caller of dwxgmac2_timestamp_status() on TX completion, and the
> call is not gated on XGMAC_TSIE.
[...]
> Can it race with a cross-timestamp like this?

As with 1/3, the race is a bug in how stmmac_enable() switches
channels on and off, so I think it would be better in a separate patch.
The cross-timestamp returning success without its snapshot is an
existing bug in smtg_crosststamp(), fixed separately by:

https://lore.kernel.org/netdev/20261209121054.695949-1-jjc@jclark.com/

James

pw-bot: cr
