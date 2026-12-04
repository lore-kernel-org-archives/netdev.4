Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379192;
	b=gPDsOFpGuHHUMGCFW9AmQS2pSomnB4aqOBjYtyDl2DKhxwm251PZEK9lpsJOeGBfhO8j
	 WJl92M9RMF5qjFUUB6hKLLNzvN8Ns5v5Fbgtf3j808ty/XxpCTMXliwPMHnyUts9JRLIJ
	 5K5Dcc55vkyxsMInQ6jfczcuR804pp77lAtu6DAyIjfVCzmC4gUiwSEny8lgN6dWb5ly9
	 IkhKruwIhGtWnnz/OftIQQZB3gWtUw1QbDSK/agFMZzV6x0xCLCMzjdVYVLkxkG/uvCrM
	 Qs2yDtuZ+2sasjz/Tj44+aEhVeubZQB2ZL3oZyo9KAZX7tzYoW3ne3SlGf3VxrV+MUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7oVbo+eMwxQZy/lOY2MbV1To6fu0dLXEKbjdMtBqDWU=;
	b=p8Lc1TjvAR33S15ygwU4lq/F8bTGYi2V3ywQB6qTOye+52y4SLGma1YIA8xRlhOjmvCk
	 fucYTNxkM+mmXy9Rt0fgO6wrnMDfZ2JLT2R8Z8NFzoYud+0xKPgsXVCoK3Fdlbd5QzCKd
	 XExGjnM0dxTNKmxt3iUf3U9PoxD9yJRfP/UKuvXOux/b+DugAJLldTOTrNhcWLgpx7LSt
	 s3weoIQ/6R/kqYKC5WdriY8ncGbjRzncplcbSpD811+Sj2PpFWY+AUY2GpGCcrphL2A39
	 o9G2y7/wKWuJmw4vuUTzIF5U/pip7SLfoyG4uJ9WbpFhfLkli+m3z2fFN69YYljXYhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=faU6e5O1;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75BCC606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 10:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75BCC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=faU6e5O1
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0458cc9easo8371255ad.3
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 02:13:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796379192; x=1796983992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7oVbo+eMwxQZy/lOY2MbV1To6fu0dLXEKbjdMtBqDWU=;
        b=faU6e5O15U0JjSexncDPs5+psNqCCA7Npj9nhns8wtj9ZA4ZoVDqDRwoTjtkKIPOam
         h4/jY+uuROPVEaPEsGHsFqZYJXUWrQOqTwW99OQlWNUzewIbA6u01W+s2MgjVnNPXxar
         i58+rihj5RT3pWvFD4aBK0voH+ZwtWs7lujwDgtI4YvY4tUFY0B7ghwvvfT+qb5GE34K
         2sRrU8b7/9CBYQ7fAyTTsErpqwydcsZmOwxzkgRm9wVKjUo1zi0jluB2Y/7lH7lpT3w3
         EDy2SsIfOY2itfz5J9F8B1h7YKHFIB7lvbz7eEdxAW3eFoLNjv5dDM+qdsKEMPEcfrM8
         lWXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796379192; x=1796983992;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7oVbo+eMwxQZy/lOY2MbV1To6fu0dLXEKbjdMtBqDWU=;
        b=bdTOKt/VyOmcPI9cVoRGJe1oNNlCJdcznt023a7fH2Mlm9XvNUBM3Qz+7fI9jrHvBw
         3NCIiiBAb8Zr3HY21/zkhWMllNGTDgSBRIrMNLPzp6qducWIAcIRbFMkecVg3Fsw2Lwz
         dpq2N9LMiZz4eFENbLwHJZ+CPz4AyB2V8Bsax+ZTdlRQ7yUPLff30OoIAg+F0cwEyRXG
         t+VoGf4duDbd6/fLAt/r8Oma5XLHAes5Xtl1piPfDkcoB+f1QWWkjSphCGlt24nxgtdW
         wqisfNOeWjMQ01mW73S0yX/+UcFXPvXLgLj9CsQ3kMHYM8Qd8e21/6tgAGajheflItDu
         HUOg==
X-Gm-Message-State: APuU4Z+OTbBv19r1ItqPhpdqjd0+4mFSYhg8IIsDa0JxhLSuL1jQoD0Q
	ATbZYQYDfBeDDeAGt4qoJIcn9xEj/AW9lMnEOLYRAo7LmiBpAT/RP/9lkC/cpts9
X-Gm-Gg: AZFdTZdILONNc5dL9Xm5kqLzYTJmYXhPeXdIJy6qsXb6ngCWPkQAgc22N5KMrtMDPC0
	/0gwjKlK4/GgHB8ZqEXqn6CRL0xlkAANx28UWKt33kZpAoNAZfGMQtDofgP521ji/CZbTcVPxDP
	tqqX6+bSDnHjFFDvT4FR84aX7YNWLk0J+ogdmGKcydhcgJlkTsFHpD3dbJEM2naqrrKT35Ek6LY
	ANpkWEQaNFRGBrv456bIV0MM0B66phun0ZPgugMJygh2t2FgIGyfsL53b3hZIO3qv1OtGnp4hXw
	I+akf+9lVUTM+314Sdf0mML4AQiSvAuumsqVB/R2bL3upfTPeERyZhwtfJcE514NpfeshJUfnqG
	ijUqkbVUkluorolK5Ej91A8aMb3OhzR022JJp7uCG54mdGVNPMyln8NQwToEsmij2xHGAqwXL5B
	jfMl7akLXCt2LZErQ9SK0b/27t+EnKO4dOxydsLbfz8SyTgWyQ2ov6HcY7FhUhu9gFjbDr9Xmld
	+i2Rzc220Cuv83H8sFASgpGdreW85MtB2I3wQD6qi3r9rFvu17tVXkyiAE9VmU4DkE/qmF6sAQY
	+sMnDCKmnMpNBXYS3FDt0PZx/2um5e26Z2uKrMRLEQV30FUlG7hcpjc=
X-Received: by 2002:a17:90b:562c:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b5e0636263mr1277734a91.31.1796379191482;
        Fri, 04 Dec 2026 02:13:11 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76c0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm3155195a91.14.2026.12.04.02.13.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:13:11 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v4 0/6] net: dsa: motorcomm: Reject isolated redirect targets
Date: Fri,  4 Dec 2026 18:12:51 +0800
Message-ID: <20261204101300.3680838-1-mmyangfl@gmail.com>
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

Port isolation takes after REDIR judgment, but software delivers such
frames. Reject such offloading and handle bridge changes.

Although triggered on YT9215S, target to net-next for low severity but
major refactor.

v4:
 - do not block hairpins on standalone ports
 - derive port isolation masks on the fly
v3: https://lore.kernel.org/r/20261201081459.2104904-1-mmyangfl@gmail.com
 - compute the isolation masks in pre_bridge_flags
 - fix code type
v2: https://lore.kernel.org/r/20261129115556.1669188-1-mmyangfl@gmail.com
 - recompute redirect rules on bridge changes
 - reject bridge flags that break redirect rules
v1: https://lore.kernel.org/r/20261127142732.1337041-1-mmyangfl@gmail.com

David Yang (6):
  net: dsa: motorcomm: Remove local cpu_ports_mask
  net: dsa: motorcomm: Do not block hairpins on standalone ports
  net: dsa: motorcomm: Derive port isolation masks on the fly
  net: dsa: motorcomm: Reject isolated redirect targets
  net: dsa: motorcomm: Reject bridge flags that break redirect rules
  net: dsa: motorcomm: Recompute redirect rules on bridge changes

 drivers/net/dsa/motorcomm/chip.c | 261 ++++++++++++++++++++++++-------
 drivers/net/dsa/motorcomm/chip.h |  11 +-
 drivers/net/dsa/motorcomm/tc.c   | 143 +++++++++++++++--
 drivers/net/dsa/motorcomm/tc.h   |   8 +-
 4 files changed, 348 insertions(+), 75 deletions(-)

-- 
2.53.0

