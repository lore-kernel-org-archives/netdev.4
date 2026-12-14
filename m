Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248161;
	b=ePDOFw+Txio/ciLuNFFi+62heFT/XznedLy57k5dwOTyvMKNSaN9/1EvE65t7HLpkxX+
	 Mk+sYi81VBlaXK5C+AJAN0oeZK17Jl24DpO5trt2bgt3AtIMw7HM1iAorZIJu7vcPWn+H
	 pEuWSKkIIsVolBzAvEdErpZFB36pwyC5L0iX+uCaJf2kOxvOvaauVEj7ax5ci0IYThoPI
	 uXnXZBnxPdCDFK74SairCJfwRP+iZVtCYiumsgCNYOvGUua6nnyt7aYjt4LJlMe1zPXAt
	 qxHgsrnxzBuBVfBV89b7DEJPbhNcRhqrj1lOQU5fOvhgGT4JTEBt+U+K+uBYDWT4X4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1bNT+oqSVqyNGwl8fBZPmTfvQBYyM7e//GD6PyC6xYc=;
	b=N9K8fXm05EJNifvbneNdGSs4fr48wiMlj+5SV4TgrCUgOvzAgvfN2Z1DMt3jOUEdLtnK
	 11ulimkEmeosvSpwQ5OS6lSQfDVxGf6MzBBRmY85GHhg0I5J3hymAM7c+NkTCVeZshJW1
	 M/Ei0SJb5G3gxP8OuCTjoIuTMNL3neSzxjyxLJUnDmMmY1a9HafEK5Sz484SaxdYY4AbI
	 EojP4Yh2pJk7S29TfKUOgO82m919SVJt5ecMKnrqpGKvHtsCecHLSzBjffHsYRz+6rng1
	 FJFnwdUy3nC9Ep5RKXk11uQi5IxxM4XoI4vKhcNke2AOYIJml8Thg+kG6vOpUB16suw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iSRcHkcg;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0C7606A697
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A0C7606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iSRcHkcg
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so1312181a91.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797248160; x=1797852960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1bNT+oqSVqyNGwl8fBZPmTfvQBYyM7e//GD6PyC6xYc=;
        b=iSRcHkcgE0UUdAg3KWMyCgE4RFC37vMrehmjxsSwD6a+Qiee9qlN3Wprpm/f0+o9iD
         mKX75tSzP66aqZB9Ypi8Fi33mJ6/HDn9mgSOpE4Hre19bpFrBFIIojsnuXHFmi1UDOOx
         i1tXfKvHRcGdfJgsv2I7N+hQ4EDUjT9goeEy+FJh7+vk8VAMGJerBQWcTqkqASkTGysp
         iZN60xhr1lin9aXfYeEz+65/RRLLPuALe++TyKgDU5UltJBrUcEfJZufOQ2X3R4gZfgl
         YKKQ1bTUuo4xZ0AC1Q4i3Sl1i1j7kx7WV4Fx8sty72cMVU8lBqKULghSr4f0CoeWkEWh
         SLsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248160; x=1797852960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1bNT+oqSVqyNGwl8fBZPmTfvQBYyM7e//GD6PyC6xYc=;
        b=eAYHdWCj3wxzuz18cs++yM3lm7Mgb+9fIfZBsPA2/+AVrGSaqPXdGrmcNSiFG20Y2a
         XBCDwiaSRDGA0ndDsR9jAzkX/2eBcqa4j0MNqZs9sws6gWWoezkXiEkaG0hHOoPD8rVx
         rdt292gjj3k7N6TLOn1rjtpjVCAWmA6fBtad5IrlcAGNvkld+Vr2CRV5sCtkndo2++Nl
         gbB7kZXJNyabRSemmJTRIugxg6UY11+/9ps4JmpaT9JROuJe3DtL3V+2JlaUUv/XhvPi
         +u74iemzF0LFZ32cd3WRgig4dGPRm3TBk1k6Qr7CLTTc1GCk0KDFFhZ9WyPGbLucPvbv
         PWJg==
X-Forwarded-Encrypted: i=1; AL+hErEcYTVPOqL35ewrQSUB+F4iSsysF9FY6iYEuoRb1kmoDlSoIAH1rghkjiDvsJqq5g8cT7ETNrU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBHVi7TemXY4jayDg7BIZUzY7c0rwDXWvWdoWsiSRlqFv6wlOF
	04jjOAfITTacbYSJxg+dkC8RPGkLv9GA0QaV6zIhOizaOxriwGt7RjqD0rgrBHHR8Q==
X-Gm-Gg: AZFdTZdXUqagKo6gRb3mTqaT3La6oScgb6vtVH1cJDw6jzVCu4ocW6ph1MUn3nQVY6y
	5b+aHWT7X8NOAlsLMl1Jwrv0YoMtqQNI1MdgmN0bDgOb3ZuDe4W/timQsQbLEHmD5weBv2s2Qpv
	cg7FQ9zWd4zNvobldyGEGt1WwTNq6BPerf8ZFSqZOwz1u8Ja7Dp2Bw61+WA76n3xOG12y8Q0YZ8
	WAJa+4cWQwCpkkV2gwTJJDUdbKclSUDeqLYY+e2AFp4JuME4D2sBtrYxrMKyV1JpZLstE5GBPF4
	5Og9nYN3SjGUQzb7ZJ9wmlrBBGxTMeEdOQl1Ex16SadoyiQNwgSozpwHHmG5ldW4B7pjqHVzlZi
	VgL4TIvjYUh1dwQVM/oD84kXVyXmcatFJbBznwGFwuIPskw3Fk+0mqAcy5p8a9fZQvswxgTIUPD
	dQ3PzCQLE4DU0QtpXPhW4Xg5z7BbUJJlZQPEAUPeCucQxv9KfIrYppTvmFSTKVVtzci0tUnSa0U
	Mvb+OyNcO+Ew69Pv5lIOYq9T3V8BD7JO5p+VT3s3y3DLdvJk+yZLCWzAWCpwNfBlQ059pWeZte7
	/rKZH54y+rlA0DZDUlEFB4zda5C8huw285/Q2npXtAVpkimc2B8xIrbShfOrfCHnSW5e8kCK55j
	OhKTZG6zI6he3bloeZPo=
X-Received: by 2002:a17:90b:2f84:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b8e063afc3mr4938672a91.24.1797248160307;
        Mon, 14 Dec 2026 03:36:00 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4c2b03sm18210883a91.8.2026.12.14.03.35.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:35:59 -0800 (PST)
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
	0x1207@gmail.com,
	fancer.lancer@gmail.com,
	jacob.e.keller@intel.com,
	lorenzo.bianconi@oss.qualcomm.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net] net: stmmac: xgmac: fix flexible PPS outputs 1-3 before core 3.20
Date: Mon, 14 Dec 2026 18:35:54 +0700
Message-ID: <20261214113554.1288535-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179724716145.3136.6036174580239834977@kernel.org>
References: <20261210111619.874604-1-jjc@jclark.com> <179724716145.3136.6036174580239834977@kernel.org>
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
> This handling only runs on the enable path. Can the disable path still
> hit the problem the commit message describes?

Yes, that is a real problem: on these cores, disabling output 1-3 while
PPSEN0 is clear succeeds but leaves the output giving 1 PPS. I can
reproduce this on the DE25-Nano. PPSEN0 is clear after a MAC reset until
an output is started. But it isn't caused by db456d90a4c1: the disable
path has never set PPSEN0 for outputs 1-3. In v2, I will add another
patch to fix this, with its own Fixes tag.

> [Severity: Medium]
> Does this check leave XLGMAC uncovered?

That was deliberate: I don't know how XLGMAC's MAC_PPS_Control behaves,
and the review of db456d90a4c1 only discussed XGMAC. I asked Maxime in
my reply to his review whether XLGMAC should keep sharing this function.
v2 will do what we settle on there.

James
