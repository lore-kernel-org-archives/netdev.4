Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798513001;
	b=IzhNOFJsdP7Efhm3opmM8zX+FDeqeW7Rfq+BPZ6RMRKDMkohh7RqyKjvzdttNepJwNa5
	 dW5qrhBCVR8PXZTwU29FGpqc2xT9Pc8ZCRSp59mRJSdkM6o/OVqplTvmLRb8XO5mAVYf+
	 0dNP03qn+kR9tjI2uNbsvs8kCDxkYNlsl3TFAR46hQfA3smrs268rcO2bG380jElp2Ovy
	 iPZxHCDVZk1dQmuYx4pK2QxzbqP+XnVoZ2XpEsyktxWXz1yUbSYmWqvaOJrPgZA8pFD4O
	 d5qFG4VZcJAUHNtIifJzAT33n/eCsWJxFvRymarX0zu3wKzxkiL39iZ3A1FAM38s7fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k0smSDzzE3ykdv69ODvD2Ct9iShzTuBnUB1b+Go0Ejg=;
	b=HvO2ZMWGLV1k1qvr9hGe9mSz2g6df5o02RgaEVy22um7rGoaBzLWuImrUOnqlDfzS5fC
	 butmXQectwVo2GEgNn3PfJUZXN6oSEevJDIXKkvcH65wnGShrVlCx7O2tadV3r+yTtczH
	 FaUF2gflAj87OFUMl+drm8bkA38Eh3x7gMzriARW0PhJRpZE2PRQH3cw+M703WZlRnRJ7
	 dx6//DQBLgvyUTHweZ+VdXRs+p5t0+hX1yIKUH0Tc0J0z/v+KB1Fbza41lvbs06qlPib8
	 Bm+mWoCaSbI4sQREkDL+E7L9/KmeP7aV+BOhPTt86UcbmHyuPqZy+g3UjRY3U60E3gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N/5pM/oj";
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C41606A683
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 02:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C41606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N/5pM/oj
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so29926755ad.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 18:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798513001; x=1799117801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k0smSDzzE3ykdv69ODvD2Ct9iShzTuBnUB1b+Go0Ejg=;
        b=N/5pM/ojuBjF/EJuGhGq8GzFC1ZaEhq/uV5znlEAh94cyF0Vh4p7AEJ0MDu1RU2Ywc
         t0VjIxAooniOF1Cz2fujiyHLulBAHvkH2akIr9KUolyVb5GvleuuAYbCfsGES6lZ8Qdd
         pWz33PaQSFANtl4Ch9KTbyq5dRBV8yTirvGdtultzCTfBfrQPNuVpxIyxV0LwsX9rRth
         CbAXo7E99JkKKyoSsXrsfSWIf3gRqi9GOe16/WjFLW9O6SFVzDZvVyIxJin9FPAndCgh
         9HIWoVzpHO8vM208jN+SVm+CC3J9MYeDs3VP35prCReeJNVQg8daFg/NZiBFTM0UcSbI
         UZ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798513001; x=1799117801;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k0smSDzzE3ykdv69ODvD2Ct9iShzTuBnUB1b+Go0Ejg=;
        b=cEGNO8YevH/OfcEsLyvUuPDrbsuEygzQ7dvjtrlaUZSbEdhjvRaIyKxw2rkeP1wd8d
         /baeHc1+YYH6XpZq0335wf4WjViyMrLHQMQU1gGW3PC6CPY8Hs5oBrTX6uxsUFXXju1H
         htpl8Pk9XIKgBq1rLCbgQAMH9pz1grhJyyz/ko8rP9FJ4pA0VhZyfHCiySWdYftxtY9i
         i2Uf3nE0i8S7yYCZco9SlA97BfD/N5qW1PXgrTQaYBudPlmsO2S+HdB6rpx/pvVfIueb
         U83U/4ueF0wu6N0NWtMfkvHFMUHQ3iy2hNB3mfPGfvQKgkQvKqPa8oKZYiMl9qQlmOM/
         9L+Q==
X-Forwarded-Encrypted: i=1; AL+hErF0Ok8moUdVOECNodCEkHK17DltZj61nq0mwg5JNvZQj5CTkLH50RqDiDmy8kjLV8u1qU4aEeE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMEO6qn/rSx0OqO2VWfCjPVJ7ggxvhR8ke2PRKDj9vwqg0bHFi
	hRBTOi9iWQtl1CK/taU/2mBrPMYNqCYp+eMF09iPIpGyBCHwifnTpXi0
X-Gm-Gg: AZFdTZenAEnTMzeGo4Q8obTvEm4HlMD08tDyvwayi/FDwjBDFkp6jh66TwfR8uMwJBL
	PriqTxNAMx0NdmD8lDKyKom0/Aca2/phJJ/TtZiCqfQlEoVyikmD0zuLA7k8Yaz1NunIfc6suGC
	5iJwwXLBmf28Q2QtnD22pLja5PhjOm17p+oSeTHR0ZO/0soQFa7N+G15gjTTN9P8FDaW01D61Yf
	bbIUXVDoovtWM+RUh5FBIBClT3ASwYCdFxUxyouQRR2YEKZLhhDlZeR5svpisaQGrJtEL2dibfY
	lvPDEhrhh6I22MhuXEihd1vkrLOweVxQF2obKsNiC803yTg9bJmZU/BhbghRY6DUMEolNlD9O0E
	sChlwp1BvTc8RKQRnaaEEFJlVPmEJH5F/9mjyuOjsy/t9oFddnRlrmTiEstuSsFXLZaXzHNTSMp
	9hNAwOp3RTWLro1F/E30pL4N2Eh7XoSKY8937U3VonH12zhSt8lzAnYd/coTYUoIResPyoy9y8z
	cFxdBza4O/vbMUVmT3zTUrtb/Q/WCdVlx6ssltM2NoGkl0/n9mDJU5OPVYAAQITKpeUdUq1Kp3t
	RuWhNo6unb0oO1RYL6XvyfifdImPeT9yGDKBnyGq0yysvHVGzj0iP5D66RtcAw7Je4i/21WbgO1
	kGpU5wtLR8+/hBUYirW6tUjzGgXz2sBh+XQ==
X-Received: by 2002:a17:903:b4e:b0:2e9:6333:fba8 with SMTP id d9443c01a7336-2f772151cb0mr126437215ad.16.1798513000336;
        Mon, 28 Dec 2026 18:56:40 -0800 (PST)
Received: from Mac.turtle-clownfish.ts.net ([223.119.20.251])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52d22fsm190317365ad.75.2026.12.28.18.56.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 18:56:39 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: kuba@kernel.org
Cc: wangliang.w@bytedance.com,
	netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	kuniyu@google.com,
	mschiffer@universe-factory.net,
	nicolas.dichtel@6wind.com,
	willemb@google.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	idosch@nvidia.com
Subject: Re: [PATCH net] selftests: net: expand VXLAN snoop migration coverage
Date: Tue, 29 Dec 2026 10:56:26 +0800
Message-ID: <20261229025626.57310-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228140224.7649fe99@kernel.org>
References: <20261224092049.38758-1-wangliang.w@bytedance.com> <20261224100221.57222-1-ilskdw@gmail.com> <20261228140224.7649fe99@kernel.org>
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

> Why do you say "if v9 needs another version".
> You have sent pw-bot: cr, yourself, marking this as not really
> to be applied. v9 is not going to be applied (or reviewed any further).

Sorry for the confusion. I wrote that on 24 Dec, before the Sashiko
review of v9 came in. I sent the pw-bot: cr on 27 Dec, because that
review found things to fix.

There will be a v10 with those fixes and with Wang Liang's patch as
patch 3. It is ready, and I am only waiting for their OK on my edits to
that patch.
