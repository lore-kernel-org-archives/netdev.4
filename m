Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058165;
	b=ryu3lVgrkYEoSqhtUoclpnqAbl5PVsZOtgg2YYvPsDfOltVUCL4c6vFsrF6WVoD4qUzf
	 fSIO70r0xw/9zME97s/GFqJdMf47ZgvIxx8TRBf8KCfV/aPO3K0RjuLhqRRCaWfW9TT9a
	 Wzf0f6YHSN90+owLo7VHIUVS+76tZ6kpp5XlM+1EJYbpigGJK9doY9NqAGTYGJYQRv+74
	 fF8uWTV5gnMbChMbcSZJc6fqi9R5h2dbkNrK78rvssN7zSw5KrpT5t5Pg0ohYFRvQ3a4T
	 9+rlOzba+x2p0mbzBtPE3iDnimTf1f/X9CdLD4R0SUBcsdEOJmnhnb4u0fyYSomqQEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=odz0SygPpfJxk8Mz99PiariBqHpUcYofAkZry7utFws=;
	b=rYuG3/eJJy67tvCclK8YSNIcjJhML1YSvS7prN/sWAbymExmMtlx8DREAwfzxaXO/G98
	 Ih0S1dH48bNi8waaFvnACNag3qHEflz4mbAMBB7hYX//BjPm1T5oHPW0qq/SDE3b/WsWo
	 m8lx0NIIxSY9GKO2gSOJsuPiSsR+ijeHtKvPaYEdi4ExUE73+iwdStjf9EoXFEemeg+c6
	 C5TicL/aJzqubolKpXKMV3Zs3wJ7dnGP9huzeSGDMcSdL0Y68/34od2/baoU3o5ADGpuz
	 3bbZcH7HhqEhhzFlk7kbo5TBecPvMIh8jTYfSiK6/DmUJXwXuiF8MeqpX2z88vKxn7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2nwzJf+;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82FE4606A320
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 17:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82FE4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2nwzJf+
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8a070755c8cso5086241b3a.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 09:02:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796058165; x=1796662965; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=odz0SygPpfJxk8Mz99PiariBqHpUcYofAkZry7utFws=;
        b=X2nwzJf+Z/8kmicc1ebP9K0cjE2f767PWkGlgU1E0ZIPtCFuIs98Ag0FJIrePjuSBj
         Ihvk/Ha1rw4JIvSY7vzlh1lZLhUw/SP4lp+xoHTd0VGz6IvxWtQxhBwojSPdw7hCZvBj
         h0k27F5v2acNPosSqtpMe/wmvFv7HN9vbwpwDbHOyIfazkCv4fM8ZF0iPK1kstUzpeb4
         QqCbbVbcDHeF7d94clkVo/g2cgtlB9xY7HkSq9ocf8MD0k9CXav8cyBUTqTNDezohM4T
         8ZeQb7nFRaNaCRdeDJRYAtcJ/kntHZTqpWaWu+cGsCiRWhGi9aSDrYIj57wk6AIkmkDx
         dssw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058165; x=1796662965;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=odz0SygPpfJxk8Mz99PiariBqHpUcYofAkZry7utFws=;
        b=MwBJ3kHGd3QbKPfloS0yr4pVAGdWl1ZA4g2s7FV180syU8SaGmK5JsSmWM1H95+mU2
         hH6Qv1BpNPesJM//osl7RSknFszNX0pSy9dlIkHxmVkaQ8mciITeIQKzqK6TCB1I/VpT
         WSgSLmpbllXP2AR4XuD2Sf3VNtlkp1OBsQgBmYBPfPshG0Z3Netf7O3icpzQsAN3UlbP
         5xPff2OKfhd/+um4eGD1e40gotofMIAQYmNtsiQ14j4ieI1sbDUme0L42nbVmZAx3stU
         RXfgckcYmj9tkCnux5HiK84U+87eGVaB+rsk5DMBQLp89TIXrSZpcnzwZbdPoEKiHVAB
         Bvsw==
X-Forwarded-Encrypted: i=1; AL+hErE+tDD/2rdVyj3MmnC3KmrdOjeSukkCbvwqZwlWRvfe4brCUrel3AWQvROKiY5erc8PIwAuqJY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Y2AQwrMAKNnzSj6Cm0MypR861VeFXnCgxd9YJnBcAuhR9yRUQ
	kn7RaPscz39uaI8UUrVsqZ88AfdYvx0jxn6x8IG8ajKnzd85ET18uQPw
X-Gm-Gg: AZFdTZez+dokp3KeapJ5NWcaOKOf55a6D7JZIR6am+eB62Gez5oTWs3X0FjymzrSpVb
	n3cChq+2BitNsYSmJtWTl1gEIv1N7X8ypcpLxK3a4bSFFtOnhd1gswn6cFwu8cp4GxK10WMSvkV
	Mvn10HR0UgstUNSsnYVtmUIRjx4PEm73gjfzp43BYJk2UbQmJJNEasNiZwPvPUFPjg92Wm1a1/x
	NAsPjZ3Y7flLIelP6YAwQQqBN/Xvwg4Jh/B0lcKlUNk7E+tZ7I90296qzqma+aoJj1957LfPZYZ
	4KTfnmJ4IVLEIaiHUhkiiKgiM3fqcwBOIJ0AQxjFM/n0VwNRSc4wIfcMY55+UqRLoB1oCtHY6fU
	5iHMHO4e8Jf5WG+Oi7JVt0a1orseKQJhwyOlLmZ8fVR46fAUWsX1XRDBcmY0rgzEhFGAVDjq61T
	+POBphlT5elkdKhyHgmJQseuTidW3c4hVG66i8/wK8LZlmuxiNPk4Xkp7HQZ16jGKoIz83joP1z
	XcqHek6vprVpSmGTrzVjUkHxiA3qxD1ZuShVQQ5n4UrgTVOySj5MmL+04BpIjf/eXbnkg8Ntvq6
	tpcyCSnhNm7U4ESIlP1/g6ilnQKawq1Mg3zpp5o18RYnxllaGyKXAnU=
X-Received: by 2002:a05:6a20:2446:b0:3de:46cc:b63c with SMTP id adf61e73a8af0-4014b5642femr34969228637.11.1796058164469;
        Mon, 30 Nov 2026 09:02:44 -0800 (PST)
Received: from smtpclient.apple ([173.249.205.2])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d0332bfsm18588758a12.22.2026.11.30.09.02.35
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 09:02:43 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH net v2] net/sched: cbs: fix 32-bit overflow in
 transmission time estimate
From: Jack wang <163wangjack@gmail.com>
In-Reply-To: <20261123121513.2112743-1-mhm.dawod@gmail.com>
Date: Tue, 1 Dec 2026 01:02:18 +0800
Cc: netdev-bot+sashiko@kernel.org,
 netdev@vger.kernel.org,
 vinicius.gomes@intel.com,
 jhs@mojatatu.com,
 jiri@resnulli.us,
 davem@davemloft.net,
 edumazet@kernel.org,
 kuba@kernel.org,
 pabeni@redhat.com,
 horms@kernel.org,
 ye.zh-yuan@socionext.com,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <8C43C9BE-9615-4C18-8C59-EEB227CF2B06@gmail.com>
References: <20261122064155.2094434-1-mhm.dawod@gmail.com>
 <20261123121513.2112743-1-mhm.dawod@gmail.com>
To: Mohamed Dawod <mhm.dawod@gmail.com>
X-Mailer: Apple Mail (2.3864.600.51.1.1)


> However, this is a separate issue that is already addressed by Jack =
Wang's patch series:
>=20
> [PATCH net v3] net/sched: cbs: perform rate conversions in signed =
64-bit arithmetic
>=20
> https://lkml.iu.edu/2608.1/09680.html
>=20

Hi, I noticed you are working relevant work about patch I send in 8 =
august, I=E2=80=99d like to pick my original work and send patch to =
solve rate-conversion. For watchdog issue, another patch is a good way=
