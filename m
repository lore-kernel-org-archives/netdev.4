Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209970;
	b=lyZ3zjbmzjJaG6paXFC/f/UCzRq7ISQalszVpCPhkDNjRUVHh4jre8nXzWz7Ef2e9nWq
	 Vxod32MZd0/3SBvjdSEBMC01fl20S+qYeZBWJM+hQV3NrjKsa68Czh1Psmagk+wiOVR22
	 jMDJG8FsdCzB5MaDj2M7C8Asuzyd+tvhafLWkYyGIScEHaD/Bey3YGyVzTtok5WKrpYSm
	 faerR9cho+/iLRhq0XQa5LusiKc9pS1sUYawpiwUkBi6q79RP99vsQnzKC+QfnaBuG0it
	 +nHAGjIbvd33Hc9K/OdC9lmVWDeLOcguTWyAGO2iDukIUEZeNrbIehln8w5NdRfEqqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GtS2e4ZkjxB1BTI76kTN+G0AiM1IosWzX/11/mzTYng=;
	b=OIOys/lciBc5qf7Q60taCVIYwcPUTF70gk4svuiY+lsxwB9pYKskQ/s7iUj9jVHUeN1/
	 1blrcF15P2S5qtnzdrkAkw5v6qFBW61H0Zq28goNquBXb+5Hm7WK6AsRPTsIS4BQXs3Af
	 5pltrCaj0vQRoMHl/Jsj2SwZXan9zUjictpwlb50zZeJTuYPif0MVZTjMj5VBv0XXdRvu
	 cAhejRxDVjGPgofOJHmUfBJvjKrcnls8m1kK4Lvg4s01x1mRLtNlJYX4CZRWFFIz6xnar
	 /gW1zDmfWeDpQm013DS2HK85h03uZQyzlQI3fHrbumld2trif99mOieN75yJGMWKTGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=kcr7i8Hp;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B5C606A31F
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 14:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27B5C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=kcr7i8Hp
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso27390455e9.0
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 06:46:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798209968; x=1798814768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GtS2e4ZkjxB1BTI76kTN+G0AiM1IosWzX/11/mzTYng=;
        b=kcr7i8HpHlfwgw+mDYyCsD5jKHthjcPsbn7w2ZTh1FNWAJi2DgqMYpXexTewPFwaF2
         MTAUbpSEU9C0ASqGHcfhuJbwQZ1FbdNEhXtz6XU+5ITK4uAHUN8YNFhoMJ3ztpTMgaPL
         M9Xag1j4nXqjyksHu/IUKQ4cH2x/m1C3wiD/JgXQPDk70NGN0/j6JYeAiTUYODpH02oZ
         bBeUe6OptgkPHSH3kNQSQIksklIn6kW7qH+JyCFUYbqfL9+8ShxdcYrxxf3FXUCYXn8d
         lW/H2ed8Y/dRaQVQBF70ET+6JPxJmLlGgMl65ef9kLnXrjsCbPIAlrzGR79mOMUyJuoQ
         QYUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209968; x=1798814768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GtS2e4ZkjxB1BTI76kTN+G0AiM1IosWzX/11/mzTYng=;
        b=XeqD39mSzsAbdpHSo+ljHdZDDzdsGKEVr5W+FUpWIE0I3r7CgBqlX16ONmEJE9I0RX
         oK4hTiqP/NbWJW4nllyqiGmQvTSgrUaivPJ+paKoy3PxiwnMa+pAznrJ54IKwVCPyAdi
         X+BnxaA7ffQtCMrMAnThC9fSIidt/rUnrgzRSNs7tLxipLk6juRTdoi7iLyHHvHynU0u
         5BfCujLAW9bZ7nZuhqlIAavDBcOd/O4fiKE02MAS9MFg7oyM2WZ8InNqbpkCkfzqF/X/
         RSMnG9vT2QyY/5g6oi5Gv3OtH5e6Wr8Num3c1zc4G8k/nj7Cyf0kvIdCqSFr9t1Gc7vt
         fpVA==
X-Forwarded-Encrypted: i=1; AL+hErE2omCZ5fEMavI8cNbFC/Ayaa9fdmHJineOPxSTwGydrhzvaLGU7pUSMXfpM6soqNpH/kuUYVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLuPjp6zw3t07TT/ESGb9wFEz3YiUsUUdRlrs7n45QcjopSarr
	Z1XOKmqx7flpoM0Yh41YynSvcGpDOyTJN84CEPkmm361sezuQSfQEwCcQd6neK+EtRxZ
X-Gm-Gg: AZFdTZcRhtNFsYQ0bOFBRVQG7JI79oRKhINn/Y8tjViBpddzaHWvB/qceMVkU2iGNK+
	adDF4W0LaOvNs+JnzB/dwranJgVBuE1mInRc5S94ssTxg2cc3nqcO9HIW4SUPPbLLVFfoXXeDPG
	SQwwd7+OdJGS54gQ+pgvN8CFhFXJC/II2cdhidd6WubvKTOCsh2CN+W+ULqaSTWmIwVKwTha/mC
	WFuWEhf8bM/CIuu0i/gwYNoWpPNZpGIhl/QD5/RN/EU8Wg6lPHC3oD+Ed83exqg2Fyd+JBSIG/e
	QMzGb+HktKBq9I15JQqDATCMEFw/IYqPV0UUl0w5zzOHPj4KDLzEMhsEzhzivZMtvRn7LfEa0CF
	mZ/BwdtOdZVYGC9vawkcGdu2xDX0aBaVwO6Lq6u0SqrDZKerKHkVNCmdDJUCloKTpWrriLHmiZM
	x9J0lWB6FEhe+YPv3PHk7M0pH83lKBltrvk5yM/Nx8jDBFk7o8+NdT9iPLfbpB9IpT8j7vlflb8
	RdBS26Wd1pmYHCh5e9qAEGXsFXuyXfAkrd4GIrfYxJ5ynX+cneb7qbIz9AnXiA6p+Q/q6dOCuvg
	gfWNfnDvhYIk3/ZPmxpE4AtZosCz+YNJ6Pk1YNeQ4NG7mkFhfisqAxXvlVpvR/gfoHXKFh/9BfN
	1Ei4ZXjr8lRlg0LwklU6zvXb4QeRbVelciQgd53pwGOUlIFGC5E8SX0XP5XmDdddsF4rlneYTpg
	wckeo/5qOwSlb0o9Dp46R1iRVC5rI+e4I1T6WWjl2blMxr6E7RsOPNzhnTag==
X-Received: by 2002:a05:600c:4684:b0:4bd:9135:5a95 with SMTP id 5b1f17b1804b1-4bdcf85c88dmr213540405e9.2.1798209968601;
        Fri, 25 Dec 2026 06:46:08 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm474751405e9.14.2026.12.25.06.46.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:46:08 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: bot+bpf-ci@kernel.org
Cc: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	martin.lau@kernel.org,
	mason@kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH bpf-next 11/15] bpf: Track the length of the packet in the equations
Date: Fri, 25 Dec 2026 15:46:06 +0100
Message-ID: <20261225144606.26725-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <a1785c8ea42630eb4d32cffbe553684b339a489528e7100d74c8d0af5cf55e55@mail.kernel.org>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com> <20261225130949.55536-12-sebastian@sebastiandrazsky.com> <a1785c8ea42630eb4d32cffbe553684b339a489528e7100d74c8d0af5cf55e55@mail.kernel.org>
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

On Fri, 25 Dec 2026, bot+bpf-ci@kernel.org wrote:
> Can this BUILD_BUG_ON() break the build on valid configurations?

Yes, it can. v2 does not have it. If KMALLOC_MAX_SIZE allows packets that
are longer than MAX_PKT_LEN, the verifier does not track the length there,
and programs load as they do without this patch.

> Alternatively, could MAX_PKT_LEN be derived from
> KMALLOC_MAX_SIZE?

That would not help the programs: MAX_PKT_LEN is BPF_MAX_VAR_OFF - 1, and
no pointer can have a larger variable offset.
