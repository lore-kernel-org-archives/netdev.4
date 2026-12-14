Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275323;
	b=HKPssLcJ3pi39Z0Q82saiIjrB2JYp2LL2/14+2xwYUUX4lAlc+hOz6BYRvaXTSxZPK09
	 RhjK3g6pv1Mvsu94UOUTgXrUXjn4p5t/xnclBY4QQBK6FMSM7cOpOz7ABBscQlsQIatTe
	 u2lhiKjAOAw1bTZsRPzT9VOLaOezjjG8fZoDdPqyIblJnL1xcwD5vUnNFN2ovIl9/CVBg
	 Ku5j9cGIgVGHbp/fVpC89v0yKsqj3SBvgloDPs6SGgaK1tRVRAmAdvl+xr7+w40saYvon
	 Gh/hyyp3H0F3NEZEYcyYRj4drT5GPwOHZDqtjae0gS0fLamJQypz2caZDcqE69q/nEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qs8oWdEb3CbVG1hcPiF3jEuBr/5LvAsCsG2n45kDpc4=;
	b=MTKa1gnOSKc/2zhR5q7xdJ+O0gH4tmzew4yzRhn12+Z51LgsMb/7WtfUY683d8KfFtti
	 AOrFYLF+//v+rduKHyIzACSgsS/4Z/HzIBuC7BCqab0poNzgCUCakMe8Xxazi5wo44vno
	 WC8pSbg4Dvk0brxwkpiKm3sYsrkBdPyViD4m9ZkqG3PXX+7pVuIRtrT+kuoIJ5GCSXsgj
	 xaj4jdCPfFq1AP1CW8L3XpzJaqD3ZGx5U4GY/InXsdEfOAFebUPfmy6nFYnm2tVDES94+
	 uW2KXJAy/UBdlFphjhKJlZ8gEfkoJBxUygYqV0vyCKjgdB778gyxC95aTIeeZlx5JmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2B+5urG;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 591FD606A31F
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 19:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 591FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2B+5urG
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1c01e6581so1015223a12.2
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275323; x=1797880123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qs8oWdEb3CbVG1hcPiF3jEuBr/5LvAsCsG2n45kDpc4=;
        b=F2B+5urGhzsg6F91CeR5q3XpVKVxPG2+DOJn0ZXpdnUe5Z0lihT5/rea+Ln5z1Yj8T
         5Rj65CgwEZjesXjkrbon6YdHSImxk6CXhK/QCrbiP32/VXg1+I5+0sh5XHVIlEFp+dBX
         6MRS/9wsXhtj5v+YZtHLQMNcHt/4HJr2aPHmN4ZW7fNc4C8WZEbDZFZlpgdlmk/MNzI9
         Say1wplUXw18wtJV1UVFaG5brnVcXCXIxOZz57Ro8/t9wCuqnx45dSvtYa/DQdgIA9dP
         8b/XEIzF+T3v4YdG0illS5TaD5qQegasrEcCX1on7TX3xB8Fdyn1J5s39jJr5qdVc2NO
         V7Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275323; x=1797880123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qs8oWdEb3CbVG1hcPiF3jEuBr/5LvAsCsG2n45kDpc4=;
        b=p/3xMM/MT6+RJt0Sd2LwxMOQQtP2/jnEhqicj/BvcfVfvhr6AN1G31fg0SNR4JeTe2
         5q2WgJoSMtwADhd0rZsYTt1oVzQCPXSUZZZ/vUbQqK2fbXjMjPM2lI516DJlTa4nxh+r
         yD/XIn8RcVAUYJOFLUoQLD9hbY9+hnvf08uwP1dgHjkvcXgBRaFUjnUg4Chkl+UrRPGU
         JIJGLRTvu/5iGPRacviAfd/0aRAJkPMxktGd0hT1xy7PdPnOJZO0SwHKZGqWL3BTGect
         jpI7flf6g5XMdejmIfyf2nItsdIFHp+wfzwo7PjlrcgsL0i9ndXVrRNz+tkGOg7gIdDf
         v7mg==
X-Forwarded-Encrypted: i=1; AL+hErEHG/ceHKLuRgKnq98vzwT3g0Lw5Y/cPnTh23l+nfeju4Bx1aaGBeaViVpHxxGObtiA+io2eCE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbILTdFzzMJfSzjxFZkcJFFbfkGCWtoBd0wo6bWr8MAkYJbEZK
	7u0Ct36HzfwqHVrW0+aoPx89cvf0aS6ZPpTgbEaRBEslln1BGT9YF/LX
X-Gm-Gg: AZFdTZexmyB8NAjr2eFADvamJ4pUC6jdriM6LjHKpUsHYo8S3YPJbn3t3f0dnTreOBD
	rIIi6lLz7vOgHgAHz1KXQS7nnxbmusKRE/XFeJJaSBoB9Ew2o4wlb4Z2B1JygmMuYk1ySDc/QmW
	UjE8vwtGbSb0XcyIejY1QW8tQasFWfd80ErZE9FY37e8k4PsQFbK7cBqBZBOD5gVWAio5+LRRtk
	HrEeFONUhXGWtD9wliRBBO7EkGO3CKZYwD/81wkSfx8XdrRPdNrFvMk/OxPg8z8khC5ui5opWhJ
	QOEJKDOKz7vDKFl3gzWecVkNdUoVzsZ/NQbk0P74fvR5LIJPb88uJKGY0Jt0F8IOS1wH1JBlYg2
	73NJBWIG7qnwjBJiM1KkyQiOGPviV5OH1KWSWlcRuuv/isUND4cweKP0qr5R8+rZp4a6iRbKVLc
	0quYRYuslFogzvvG1pCIRCSHBG/gBGWybOR33RXyck/vpYOSd4WvEQFVni+IO/FUavf7sZ8W+7U
	8boy6WbYBrZgmPe4JcyEEsxOdtmanAzR5woFCA5wBCDLRJhbYg4MOsSubuy1+7nPE2vfnWm3VZN
	oNFNQmQmpJXTZdRq+aRLNpNzMIgt2GWGIcHY5boRJJ5e4/mhmuUIAW22yCV0wjT2nKzT/Af3UBd
	KG5BjMW3YuHNUpY5h0tDziV/UB+325Q==
X-Received: by 2002:a17:902:f606:b0:2ef:effd:4606 with SMTP id d9443c01a7336-2f49f38afcamr68812275ad.2.1797275322582;
        Mon, 14 Dec 2026 11:08:42 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:86e6:5008:374c:ddd9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4fa9a6f9bsm7293325ad.69.2026.12.14.11.08.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:08:42 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: ast@fiberby.net,
	davem@davemloft.net,
	donald.hunter@gmail.com,
	edumazet@kernel.org,
	hemendranaik@gmail.com,
	horms@kernel.org,
	j.koeppeler@tu-berlin.de,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	liuhangbin@kylinos.cn,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	tahiliani@nitk.edu.in,
	toke@redhat.com,
	vishy0777@gmail.com
Subject: Re: [PATCH net-next v11 2/4] selftests: tc-testing: add fq_pie per-flow class stats test
Date: Tue, 15 Dec 2026 00:38:33 +0530
Message-Id: <20261214190833.10550-1-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179649826210.3148.8670883871173722658@kernel.org>
References: <179649826210.3148.8670883871173722658@kernel.org>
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

Hi,

Please find our reply to the review comment below.

> tdc already supports a dependsOn probe: if the probe exits non-zero, the
> test is marked SKIP. mirred.json, tunnel_key.json and taprio.json already
> use it. Could 83c0 add a dependsOn probe that checks for the new iproute2
> support?

We are not planning to add a dependsOn guard here. There's no capability
flag to probe for here (the companion change only touches the print
path, not any creation-time option), so a dependsOn guard isn't
available. Weakening the pattern means the test will pass with or
without the iproute2 changes, hence it is not correct to do so.

Thanks,
Hemendra
