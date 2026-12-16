Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452029;
	b=SlLTpGIlugcQrbuZOts2ydd3qpZ8DCdN3dADUA1UHZbWLsSOQjkNRh5McPXRxHrKbDqN
	 ihsCW3ZDj8P2ZM6gItILmp3bT6BjrcoMn8yn+2tn+1x4vxtqwNolM7++1/+accJgZ4EfM
	 RRLdt9GlM+1gkXnQlw5n4mnfBiJmAxr3syjVI9cGaiyoAkZAWJ7GF5OQ6GtCdU/xURtMJ
	 Si0Jn2mb6Ghw3DZQqrMTG8VQ6Xbz5yB7pPm51I3df45UeNKztEaoyyol7IUupL7XdhWtc
	 5bJDZkKeSDDOLPQyaCacwG/Bmc7AzKvOr01F0YJZrL4kpCqBnSiHfoic682+IhdevoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dz0emSc1OgkIgCVw97YsPEPCE/hvRUnFGv9VD0aoEp0=;
	b=Jax/lHuY6sMV1tQkKGBly++ZjIUXUHLWTwt8h8LcNLm4LSIrTRNK6gL1Eo3b7JvjJyNa
	 jTiWFW/4/6NNggqLEkMzyWqr3F2hmJkKClc7uOFsHWfgGy7NLaEqc8+tKAAYel82Kx+Cy
	 yLv3KYohmZSLSLoSz1jSXN1Nxonl9j+4Z46Aprm6Mz/mv5OlLhR2IE9iehtrfDCulK6/n
	 kSx0cp0iHFqb1nCtQtHWQgSYv0tMYJ52sZueFmYYP2swQlDVjSZ19Bt7hD6uUKgi1K9SV
	 QOZoeSfK2sceP2F2VbDi4qcxephVgQyVDBWkIBRfp/NxfwR90enD9/G3DWD+gQ1sB2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fNABvbof;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 210D7606A334
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 20:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 210D7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fNABvbof
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so1279652a91.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452027; x=1798056827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dz0emSc1OgkIgCVw97YsPEPCE/hvRUnFGv9VD0aoEp0=;
        b=fNABvbofQ+9gIwlknFR+WFl/9YPUUPHecpEclHKPxkP4g3+0bPtk1/HvoxB7cqCdl+
         KaFVjwS72SW/v1RFsrTxtjLmF5bIB7G4U6JmuczjovgcKWNWEloNYFqbn+HJWpyjnaDT
         hD8EPK1J3cDoAEjfYh6fQpnKJp+IELu+3UjbXNzfxjsGf/ui3tjWc5LZehpuYRwHB+Rc
         nlh6lJh8BFwvrqvVowAJHr7QjjwVnF1yMHtEEvfNT3jANu740ymrUaO2JTXT9cRXNYAH
         eu8/rSwQNfBLJlHsRup7eqgxKGmSqIWWmB9lOkBuEaMulVZFpbxsURS8g0Fl1wYjsGE+
         OzFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452027; x=1798056827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dz0emSc1OgkIgCVw97YsPEPCE/hvRUnFGv9VD0aoEp0=;
        b=tIdjmwH4ebRmSptWDFcEfLS2MI0d72Jj/hnRO3mWHxO/dHEvSRi8L3KUKliOZ5xGAs
         ROZCTr8YcjkWyyouPINt2U9BjgqioFQw6gHQbKY2WYglHlylx4ROboMb7ol3CC6qikPw
         laR2PrKV3Wqd4vndpUkvvGZUj9ZJ4pB1LyWRXKcOKnAiqgmyBZF+dVENTQfhnXPXMp+z
         n6vd2gs758njZN9+KRbWe0K/SX6L0GcIsnFvtzqgFOJ4jpftie03reqg3UaAEQQQTsfz
         z1ysgkcyijX+3cF2GM20+4sHBwqVPJgNb6EGYMozFdgfg/fHG6zxKRLaKZu8NLoOkHfb
         yrag==
X-Gm-Message-State: AB4q+uGcSJF0p3Jn1Epafq6mYHAoY8heolIDpGvPHxbnKmnyd0+fbASB
	ffd6onpdkAKiLq7B7V3JMUgRtztS1bwKRJSLZX64IRsi57Hdd82icg6gnHkImw==
X-Gm-Gg: AZFdTZewQPpLRL4HjJJGAH+5YN2fED44zH7FC4RGgw5/6IUb/sKYx/w/rcpo6o7Ls5u
	/p+6gJ7z4GtoMJc68YMjCA4gvPxaQQqVV3TRkQCm9mnNjA2Iyas4LrS2NM/u8clm8R89V4xDXHh
	UB+N8C3Okt6z15Mrm9k/39cTlXFGwlVEKnxoeJOGBx6eFIuBLlv5lRpWKHXrgOtKkuTau0yHbVu
	lM1jmN/Dp3lPRseG7kE5UA9G2vIuEoJCFr8M39nkoypi/DCoMcGMRTypCXlVL9ULxuGQtbAW/nO
	DdAuVYd+yKHXd9GIckxAYxSB7VFlXArOPpiXuK9qPh+NWc7XMgVtyP3w+eDwNdBo2t9WnZB2E1D
	XtDkFV7HvFhnRDU8Ku4LSQCkhzkUN05vCLp/iEk9GpUs6YzGKQTg0Vv4s0OuTcev8x8B9T3CZ6V
	hzqc6DlQsiu1b+Zq8h9xu27D7j8hJdqMSGe+ANR4AzYPI5BvHNvxaGg3qv/sXs8ruIp/PblFQnz
	aNq/VlOa0O/1vhVQowiZEXJbJXMHm5M9oS9qBYpc9ZV8VPvF/6i7su1nNCCBrzLNbNyYzsum0yW
	nI4QclF5q8fysA6CFmr7m3YBRnn4+9Pz47VTaMSOgsk/9TqmTz0AQmGUj5QMnb/1YAcO0y18teT
	Zpy4=
X-Received: by 2002:a17:90b:4c0e:b0:3ac:6fcf:81a2 with SMTP id 98e67ed59e1d1-3b946065646mr3168999a91.57.1797452027252;
        Wed, 16 Dec 2026 12:13:47 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a2b180dsm6058470b3a.43.2026.12.16.12.13.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:13:46 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Vikas Gupta <vikas.gupta@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Jian Shen <shenjian15@huawei.com>,
	Jijie Shao <shaojijie@huawei.com>,
	Rahul Gupta <rahul-rg.gupta@broadcom.com>,
	Bhargava Marreddy <bhargava.marreddy@broadcom.com>,
	Ajit Kumar Khaparde <ajit.khaparde@broadcom.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net v2 0/2] net: linearize TX SKB if the fragments exceed the drivers' max
Date: Thu, 17 Dec 2026 04:12:59 +0800
Message-ID: <20261216201304.3185090-1-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Two bugs caused by unchecked TX SKB fragments were found by an LLM.
They only appear when CONFIG_MAX_SKB_FRAGS is manually raised above
each driver's limit, so they are easy to miss.

Not tested as I do not own these devices.

v2:
 - fix the Fixes tag
v1: https://lore.kernel.org/r/20261211080403.1140438-1-mmyangfl@gmail.com

David Yang (2):
  bng_en: Linearize TX SKB if the fragments exceed the max
  net: hix5hd2_gmac: linearize TX SKB if the fragments exceed the max

 .../net/ethernet/broadcom/bnge/bnge_txrx.c    | 13 +++++++---
 drivers/net/ethernet/hisilicon/hix5hd2_gmac.c | 25 +++++++++++--------
 2 files changed, 24 insertions(+), 14 deletions(-)

-- 
2.53.0

