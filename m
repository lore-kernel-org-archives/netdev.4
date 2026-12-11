Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025140;
	b=ewkwGDBLP5PRHZaKQhHQuRQUoQdv1avuh8RzGNlSZqpDDqteTB6JbAb4C1fhaK7LrFRs
	 ZI/SQDhjpBDKztW6OUX/w7g/P8YGJBUMisldqvos5AYeMEtn851WPo1UVdP7iZF8StAIx
	 WXGg9W0L5QRGKhNqXkvn/xSryGsUsrQFQv7qmY6ehSnxwxnVZJ1nS46TZw8+IHNCl/FnJ
	 5HDv2qhWMMBZS5fQoT3OFcwySU4HjIRpw7B+vn1JtM8fFvd+riDsumIAkWO7EFWJItY4h
	 0AbTYwviI76rTM//NZTuCAdIsOKDMT4HndJa800yDEGzkwpPKdg/23LMm2Q2jvZWs6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S2aoONwPvYYD07Wp74Fk+31sI1qaIhjenlLwCRqtXdc=;
	b=Mnd0kWi17zQJp0BTXrgH274y8spsmPy6vQDp0pI7nOsYI18OlCaAdH7+VQG7L9Lw8mme
	 /RPhVSF7vS7VoFfkAnRtYfUj0y7l6v7DqoGINB9AaXJKL2WTIcqAIROsk+hvz1rw3VMR5
	 XFMhzBBgUMriqTuvCZmDWT68VG0gVIAD2htmxrK/fqrdV4WrWRoPnG2HmPhTZ0eZvZCK/
	 PYu+B1d5goTzbqR8UM2SMgXEYAPFepckcwBAo/TrH52FGLXJvoEyzSPMpNjltAQZVyjzj
	 Rok0KXoPJP5ThAc5CC3Yz6NgqPlfQZVcGIopZrtZ/xV1Gm4nCEE2papThLKD5cF5pCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ly39tLRZ;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC137606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC137606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ly39tLRZ
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-716d052dc23so616695eaf.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797025139; x=1797629939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S2aoONwPvYYD07Wp74Fk+31sI1qaIhjenlLwCRqtXdc=;
        b=Ly39tLRZL5H4oo1EB6yTI3qcEewJNULxKSCgmbmqfU5PEOTT+gwgzkg3ZUHOW848Mj
         54gwXWJEXSOY7nE8+yym12ZgzVJv7r1K5SnyDwIkGuwdFziDZwnM136QoZ58ODQAh+tf
         NRiDWuudWuqHpQGdg7DP9nc65MNHALT5NkW+zLO2MA+A90kZEM6TcrEu+sFz1fXzQ8p2
         roE0nIjJkoEmgA1FCipng/0YJRVX7H964EAsIutRR7R33mPFBweWzNqEqicrpzCVjW6K
         0ChjZxECrNR40eL2EFYxsYUh+4nRyrDASMTfDsWT7E0NVu9z45BlzAQNIXwQSAxVASx7
         pYqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025139; x=1797629939;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S2aoONwPvYYD07Wp74Fk+31sI1qaIhjenlLwCRqtXdc=;
        b=Iitnp2UqNkfYJTgbDioQCVdjsZ9aNWtbB1+rSgAk3Z3WeiBs746Ok6ZvmHq3FGRw8O
         xQUn/9QDt1o8eLr/tLqEFYKr7H4KvExI/MgMFoYEnjeXOlBgSynfl2davdYvTytVHY/z
         Pesr23DasvfvXRMezNSmToo+dRCwV5Zye7LGo3PVbVf8iwLw3CBCHBY+HcACDJes+aJL
         JFRKsS6qKlocCBjCT6fPtnDbuUlaBnDX0mo//IT9DAuOm9WaC3x8ag8b4b+UQUQkx45l
         UdKPWday9/VyTh/xrdqc2zOUb5K61wxTw+vLJwieIEBPuctzIW+1oggDHyW0SYY42DC4
         LC6w==
X-Forwarded-Encrypted: i=1; AL+hErHUOo7puWYnlv3Gc2GcJkWJczQEOa3tTsKkYA4QNjcySvUbca9fjC2HOvPOtt/R6sy0R9AhN0k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/rOEmoM7DGjBb+NpVvsar1OL6SFQ/seXTpa34pnA4oxleXNXU
	CVljTHkN70z09rh/MTGl/dauVaT1Kzr189RJetTBl4EmGQKZvRBj8/q4f+Ypmg==
X-Gm-Gg: AZFdTZfBnNeuqWLMFXdncJJYYHJ+kh3/AdnB6tRhy9ZUEiwtSU5VB3BHKiSwGJeRhyH
	93RgPw3GSkMM3scQCSCeCOSO1uryS44k1Jb1pSWj5T8Kb99ciE9b44hGBkJkCnW/P4BgYPrw7Zw
	qXsJstOchX8jrGUoaZyBTMbHKH6kBCUoBVZ8HQ96oZYm+bBwfqK4YoRYTSqiZckTjk/vGX/RV0T
	3wC4gT/8W9bK5gjojbsmWgIHM8AXWNLum0glF2iLIUUnyrO2gD5HCJU7Zb3FB00NaEL6dW51Scq
	TcnIbETFUoxatMV8m3E5n9Xa42CX91h5aMc3YoU+o9jeQl9noLhzpz90J71HVhcZGJKEL3kHI70
	eBs/Gfmj2zAgJku93QeRzviCN8QsYTdThQk9HfpUIrqR8fzTQYV3PdWKdFsvgMiopwzPryGp2kM
	ClGE3wSoiWBLsvEhCG9ZfEv7ysv6JrWEylPbQOasE1oqZYyV1k7lAU3Qr/m8yPQZqnOafXjMo5l
	cmvFT4XAFZlEVo6kakAkRfdRJNDdJAw0QtKZBfC9aJx5dSyiEaRrlpsgZigQtQBGcgMa8SNnmR6
	eB1PfsiLETc5jcGUpC2yL0lqoUvOZtuIr5ZAys8T9Wvqb64MwWc8P/HfPzmNPrgFoddaMP1ksbH
	/QJ9jr3DNS40p8GpSdYVh4ThtFdgxXUpidLvLrWfYpGWuHJI3+pd2dUPfXrZEYyNURWo=
X-Received: by 2002:a05:6820:609:b0:71b:7f8a:be6a with SMTP id 006d021491bc7-71c4cf09fcfmr3341959eaf.19.1797025138871;
        Fri, 11 Dec 2026 13:38:58 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5aae08d3sm517988eaf.4.2026.12.11.13.38.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:38:58 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Jan Beulich <jbeulich@suse.com>,
	xen-devel@lists.xenproject.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH net 0/2] xen-netfront: release TX grants safely on disconnect
Date: Fri, 11 Dec 2026 21:38:30 +0000
Message-ID: <20261211213852.642577-4-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Two fixes for TX slots whose grant the backend still uses.

Patch 1 makes xennet_release_tx_bufs() free a TX skb only after its
grant has been ended. The skb head is usually slab memory, which
get_page() cannot pin, so today the head can be freed while the backend
still maps it, and get_page() warns about it since v6.14.

Patch 2 keeps a TX slot in place when xennet_tx_buf_gc() fails to end
its grant, so that the disconnect path can still release it instead of
losing track of the skb. It relies on patch 1.

An LLM helped me write these patches. I did not run a test: there is no
Xen guest setup here, and the bug needs a backend that keeps a TX grant
mapped. They are compile-tested only (x86_64 defconfig + xen.config +
XEN_NETDEV_FRONTEND=y, W=1) on net 035e85510185.

Yuho Choi (2):
  xen-netfront: don't free a TX skb whose grant is still in use
  xen-netfront: keep the TX slot until its grant has been ended

 drivers/net/xen-netfront.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)


base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
-- 
2.56.1

