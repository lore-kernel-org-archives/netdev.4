Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797160949;
	b=jYG2Z8distzsFDS/99bovtLC+/gI2e6yAtskRnbDCfhd+VmDVrA+Yi8RfERpwfwMPWos
	 P3TAC+nzXf8or5gxyEC2F1sCx2YYp3cLC1unW6nR3RyTYQxQ9D//q41pYj9B/NVPLOi8S
	 vkIbXpNEOF1Oa9Qry4Lq/EZ17cZv4gcw7KG7eXXSyPnWmK4ZvW3MAs0mNTdRFreUajZgt
	 rIdpyIOFc4Tbl4iBmWEqIqTIxGN8YQ7G/zcjrX5b1thOTpFCU23zEZo8VSmXUy2qaRjEs
	 qpa0iX9bqH11fxbXcXUUBETBPlvDIFep0AmBUMztIVO0kdqDReNBR380bBvG5p1At5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797160949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hdpbk6zm4Yx7KSuSCQ6CHQKwROGm43G0r4dUM/KvUPU=;
	b=gza4AT27l/6ynDMUUq5WyhxKqEkUDQOj/4WhfXeDv9FJNuBlhHnZcu4LRyAfmDj3l4XF
	 MkPpzqugaEPBO2PuRXZtYSfBxf9/JnRL1p3Wr4P9URXRqdiD2/oSDJr7QTkouFcK2Bwep
	 NSrv6NDgh7FWCdDQyJwV6EYoj0gnR7+GRu8gFMkO/PP6owxpGc+G1w5mDBR6P478ZctnR
	 Q9fwcmsluN3QR9mK+5VrOLssc+kcQbmv8XiWOyHzWNaocSbTqo7L3olNY4tNfoplsJ1Zi
	 eXj2JikQwloW8uxb5aF1Z6l8TH3PnWRvUrQfwR5l+3Br3+B/FLwBTWZZXRpg/7Y3nkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J/Wubo/y";
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFD3606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 11:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DFD3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/Wubo/y
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-170135e43c7so4481812c88.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 03:22:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797160948; x=1797765748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hdpbk6zm4Yx7KSuSCQ6CHQKwROGm43G0r4dUM/KvUPU=;
        b=J/Wubo/yG2+h5WOcu0RURbCH+T9dnfcI5clBkhid4zowFRlJfiLXmDsHSKT6NM0DUJ
         Ewx+oO8Ru/LWKyKVDvidutEQI39Wn+ONYHPv3U3zWR2dD0tw0otzyxVVT6RjUsm3ojdi
         J1DL+z65t6fuGvRP4zqT/ipf7w5Ee0LysnFTgz+3Y7i2aSuwmxmJW4yO+iIWCcZuxwXZ
         0F42Ss+LZjIUEJfBV9vSOfCxD3JZuUO1s+Z6qGhcoYLvOZUnv2aKwlLqQnYyzTMooo+Y
         jKgQwGK0tcHPhNr9xy2d1VE/PUkqVjVjtmHo2ow2MRk0iLAdlyKJi5Mcuhb6uKUh3mAa
         FEsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797160948; x=1797765748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hdpbk6zm4Yx7KSuSCQ6CHQKwROGm43G0r4dUM/KvUPU=;
        b=yanQTLN3u/eTdjOIYlUCh8OOA+ufVEG1IndZc14FB+IEZleeMXQ/54a4ghSho44pAq
         M4j4wSQOjIXmM25UASnRYAXs1aq4ycAifr8zX1KphD74pdaECcfAppcxKBekrh3K0MPh
         b2hoz/zdrqxTnQk4d9Zdz/v6Fn9/1RrUOXqznMGo9qfTN368BRJb4OoC7nNvCwpYZyy6
         dc5EWOGccpQGNDVFlN0yNPjqqhl8KIA7l7PiNT8uBdy0x3xTlTPNUHM2813Iid5pl5TZ
         Xbf6WDWaNsARA95OsCCTpBpKH0JcvnotgLcWf4AT27P8ZIiX+IExzSQojLeJop3XtCi9
         cNog==
X-Forwarded-Encrypted: i=1; AL+hErHOPFosGT4UQOat3kwRzwy5+eVVZTiNdFDdAmlVvgRZQGT8akmoMieQz+3au95d1NpGqwAy4aU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OuaSCqqJ2KQHckUNsO6+sKQnJEA8Dh3H+kW4rmDq+PthSsjfc
	VKfTZltlmNZArq45qQ8jQX1MkusBd+kYeg0MZKdz1FqZ/z0euqTYOAjC
X-Gm-Gg: AZFdTZeMFKcxCVKR61dROx8Ccu+IW73Lhnrk7izhsqtV5fZL/n9Z1kXn1l8FXBgtIoW
	IAAARzdPRxJ8mFJzC1wZv8GzfC5isdm7hbeEXU0RVrnqQ6IsBtHBQN8ChLWAN0ZWvgCEw3Y0PME
	tnalhqk3hbrCY6CqANGUrzPG9y72H4Mtc6+8RGthpEi7fgKTHI7dS7XmOHsjlSfUY96X1BaKXgQ
	/tQmfldNm2VvBQkJJ0oh1ZPzuNeSzlFdFR0L3hf2Sh9q0htK6KIn/tNYBA9kakx+4ks6xcYc/pv
	cCnUcSvrRnyPLlPbmdmbpMf0CaTgBqUL+XTMk4S5zPuG8IFF7ALbGIMVndC/7XAlB203p5xyJBh
	vHIt2ngUzMQy6n9YxfVjII6JrMqUNSsQHcyunAYTrIJDhrM8QOToPk6YcsR/dfSV5WzCLYn/8T3
	zKIEhyFX31x8aduDTAkWeYgsuUMKFE5DDQmdlKsMLpLeDNinr2T9Z/7OREj+XvI80xcybjzFO61
	x8SSXxLbASrR3cfxA1FGLXYvp+G+IwJ48bEts+x+YoRSvSk455wXRqwVDFoU1mVLwbX0hrsMi2W
	Yc+edOXRr7FTk2n7AYpolzGjd36UCloL/6yA2anU6R0zXBroOhQNYw==
X-Received: by 2002:a05:7023:c9da:20b0:1b3:b8a2:825d with SMTP id a92af1059eb24-1b6250e57admr2596606c88.3.1797160947629;
        Sun, 13 Dec 2026 03:22:27 -0800 (PST)
Received: from ubuntu24.lan ([2a10:8744:55b8:8f4a:ff78:50cb:64f7:daa9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm13976327c88.15.2026.12.13.03.22.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:22:27 -0800 (PST)
From: Yiyang Chen <cyyzero16@gmail.com>
To: zxyan0222@gmail.com
Cc: alexandre.torgue@foss.st.com,
	andrew+netdev@lunn.ch,
	chenhuacai@kernel.org,
	corbet@lwn.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	jstultz@google.com,
	kuba@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	maxime.chevallier@bootlin.com,
	mcoquelin.stm32@gmail.com,
	mlichvar@redhat.com,
	mohd.anwar@oss.qualcomm.com,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	rdunlap@infradead.org,
	richardcochran@gmail.com,
	rmk+kernel@armlinux.org.uk,
	sboyd@kernel.org,
	skhan@linuxfoundation.org,
	tglx@kernel.org
Subject: Re: [RFC net-next 0/3] ptp: zero-syscall PHC time read via shared-memory mmap
Date: Sun, 13 Dec 2026 19:22:20 +0800
Message-ID: <20261213112220.533100-1-cyyzero16@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210123421.2340826-1-zxyan0222@gmail.com>
References: <20261210123421.2340826-1-zxyan0222@gmail.com>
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

Hi Zxyan,

Interestingly, I have been exploring a very similar approach at
work and ended up implementing a shared-memory-based solution
for fast PHC reads.

> - Is the fixed 10 ms default refresh period sensible, or should it be
>   derived from the PHC/counter drift?

One of the challenges I encountered was the relative frequency
offset between the PHC and the system counter. While periodically
refreshing the base timestamp helps limit the extrapolation error,
it does not compensate for the frequency offset itself.

This may introduce time discontinuities when the base timestamp
is refreshed, resulting in either forward or backward jumps even
when the PHC itself advances continuously.

Similar to the current proposal, my implementation does not
compensate for the relative frequency offset either, as the small
discontinuities introduced by each refresh are acceptable for our
internal use case. However, for a general-purpose interface in the
Linux kernel, I think this is an issue that needs to be addressed.

I suspect that addressing this properly would require some form of
frequency estimation and clock discipline, which might introduce
considerable complexity if implemented in the kernel.

This made me wonder whether the existing auxiliary POSIX clock
infrastructure in mainline could be a good fit for this use case.

Auxiliary clocks provide independently adjustable software clocks
with vDSO support for fast userspace reads. With the auxiliary clock
support in phc2sys, an auxiliary clock could be synchronized to the
PHC through both phase and frequency adjustments, while applications
could read the synchronized clock without a syscall.

It seems that this approach could achieve similar goals by reusing
the existing timekeeping and clock synchronization infrastructure.

Thanks,
Yiyang
