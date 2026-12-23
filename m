Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998795;
	b=GyLm1z3a7JC2F1axbH9ghi8pZcBQ6E6AgYnlOFfhCn8FSaIh2xvHoSg0lFanrj6ty0SU
	 dFenqyzxe+JJvJLa5UV7Y7Jurt29tzOfMyS+xLWF1Thb/yWzd4LWAvkHK8XpM1sRVYPdm
	 atA5WyYlcS0i2gFHdllqMIA4p2pWPalPYFy3oPTxovnwZ1se7p03thN0nmKcLZrn71KhF
	 65s9N3d8wNJbUqjrJkEiRaqecL9P/HqveaJeVDtb6Ditpjy0T3fXUSREMSONXAUHEvCmV
	 5pTWewiafcrgAEhun6+eW9f/N02t2XIvZVERhy5ZhbQhY3PYHRe0diNZvURplmWyDew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xKWs6xXAks7ssxCcyJLH5k5LBdKwJ04m/P1o8tdInmc=;
	b=hyBY0GgUCAk4i8wi5yZybwpj7rDbawEjzC9zDdIlPilPRSSCBmAZZQ25GPyIg9cCzP/T
	 bHgxjKF0ktw2VCeK8LMdsfvBJXhPdUUQDQhrUB13LdKIcOomSTKRnYsw/gPQUt1jpmPf9
	 gR6mzNNgKkqLTt6Q8NWhuzmh9hO3X1T8Cs9yoAwae9L5McmqDG4wJPGTKMNmncztd6E+p
	 18Fuqq22f3BGgONAHAXEOkA0o2jryrXwsd3qX5/adJqCRIWSVAFDk9hBHYBIESSGrKUOk
	 jbGVI8AK/OlZ2GV3qSuBabfBDkRtowuluGv7MJU0VwXPXJlJVNiClU5/2jDA3JDBE0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b/d5C3P0";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFADD606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 04:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFADD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b/d5C3P0
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38adbe81e8dso1782774eec.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 20:06:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998794; x=1798603594; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xKWs6xXAks7ssxCcyJLH5k5LBdKwJ04m/P1o8tdInmc=;
        b=b/d5C3P0PLL98p3brfoIbAZ2Qm5dPYshRmmTCudewqxkqO0eS02CuUJSl3VgYl0yEz
         v5BU2LclHQt1qehnr3t0jbRSAFcgw6/D1NQDMWvClnzbTCqi3b7LpqJ2aC2yTwySmBHv
         +ND8uqNFqibtnhkNjnJSG5QlLSsCNefBHYBAs2Gki+2YsxlCT+ex1oteR+lAsZQcezCg
         bVn40zlFNaVjo/myZ6DRkYzMQqG6VaUE+IZDYFLO49+aYW32EC4sTMJpgVGnfmyznMsF
         rWlICG3jlrw/19jYkiYrMTV3N6kafhJA8Wg0nxpgZKfL9jjM8HNvxCuNboNEVqhKBbYW
         1cWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998794; x=1798603594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xKWs6xXAks7ssxCcyJLH5k5LBdKwJ04m/P1o8tdInmc=;
        b=nVTnt+VS1kc9Dfzk/GMFir83BeN/RNOszTJBDB07VhbebiWPuMY38h8SmatwycweXn
         tw9/fXFJhYq2noR6Vwd7YaW+Gh0ZL8Up5YmLeCqx4CUsbrOMRRYd2xRQKBcJW/ORQrXm
         gr0gTBQ6YN9M1s5jxIeu6yoSNTS3Cn1arMigVeKyDmCegYpA8VAUNGesqx4f6qrZV0QC
         m5m2VJ8uug2+FYWvsSNDATN0hPf8mmrjFqfpE4ysZ9R75HVg56Fdnf7R5QvF6CfqglRb
         B31QGGTO16Awx67CV2HC1uy007HkcPpTkeMRKvvTNANzSTgZJedxupWwdcCCdgPva5D1
         QLGQ==
X-Forwarded-Encrypted: i=1; AL+hErHRe8UshgSURcIcxqkOGHwwCbvCLD1rdonJ6JFIhpWKlyy9seyhJ7mf6gyPNURrC8cc7NVm03U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGw+/mZZf8ZcKAlzNp8KabvAbxx8IfSVbdL2OsSpuxTvMy+V5CH
	s1A55HK4RD4UEFN9GN7Qed9QDzBfaOP+BE/oQ0JVXWpnGXRTFmXcOy+s
X-Gm-Gg: AZFdTZcGsD9Xrl8Qea2IYQsoPgLFp7QzQMuTumxF+GXNn6A/nHdycDDQeZdnwB+WVmk
	jN8mjKHraVvM/NnShHfwZhTht1MF+b9epejh0YdqA6EGbS4D59q1y6x+plTTcSwtMXvTdy/ndPK
	PKLxY8YqOWSfXlyns7rM2AvChaePIHqkGLhWhw+nF8OlZ872A7QhCt5Qd3Y56XyZoENcI5bc3e5
	sRkUva/1YvnkbBbN8QPLioLefgCIyIeK7J7EWzSRKCAdIgeHtaxpWq7WhH3tmrTxHA7tP8lgmkr
	YzZEqKvvgLhhbdeXXTmk+BpXS2ejrri+F0Ot8H+STbFgAAIxoZSvZMA0RSQSS4TOyIb8lm1UjHq
	g7i77936EHCUYoTWkULLvilCkWwpAzpsM9doZrnOCh8oOSziUFpbI7CJCNDYnhGJzXpT58YcBMf
	ukUsB6wQEAJOfDU59o/m+Ani55LT9ViVUUrCc1tJ4WcJcvOcKSnXnBpCtxys1dIygtLJU0X3LTi
	JxDPpUDn16gy1FQ+ypgxvlAun/49ERCy4qeoTLYbH6KPgPoKsdqgh+GJV0D2KwweEH00xMy9nXR
	uB3/3b34/MzhXTPvIDz8sjgrw95JhX/w8IfC5fRc8AwxjIOaltxRLX/2rww8uKW+hXfLOSdCqsB
	8mGul0IVtEICaEa0osaCTmxi0nYHnv/ZLCw==
X-Received: by 2002:a05:7300:5415:b0:38a:c0ac:7432 with SMTP id 5a478bee46e88-38b278338b7mr5503380eec.19.1797998793627;
        Tue, 22 Dec 2026 20:06:33 -0800 (PST)
Received: from Mac.turtle-clownfish.ts.net ([117.20.155.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm38539205eec.1.2026.12.22.20.06.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 20:06:33 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	kuniyu@google.com,
	mschiffer@universe-factory.net,
	nicolas.dichtel@6wind.com,
	willemb@google.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v8 2/2] selftests: net: add a test for vxlan snooping moving a MAC
Date: Wed, 23 Dec 2026 12:05:17 +0800
Message-ID: <20261223040517.29028-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179799675537.179043.11884867277708005544@kernel.org>
References: <20261218032832.26394-3-ilskdw@gmail.com> <179799675537.179043.11884867277708005544@kernel.org>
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
> Should a missing taskset skip all three cases?

No, only the cached-route case needs it. v9 checks for taskset in that
case and runs the others without it.
