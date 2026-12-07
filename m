Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610252;
	b=N79GWemnp3hBfHCY2DYmEFH6cF6Hjio6fwpJ29kd+uXR52MZ+TdiAqX7f5MRhJui8m0T
	 WyPtB5lQDIbRQnLH4I9bcmGqyJwpUgf71iUIoA0yC6Q3BDsF2O9PiXwiY9zPQFgxhf2zQ
	 SauvCWdoTZckFygXScN/vOH1LxpN5ORZBFvGgfPInBlTgzYyJocKPSJNxHcYa7ieMkDi8
	 cj1rlttrseNw+TLqF3OFFFF0RB3w/et2AN19iOpm4/+Yuya4rHpsUTJLk/hYcSlfhk2bL
	 NVNYXUgXsm8njX+zyC9phoZWYZaG1uNU2Quz8HTOsZzp+Pq83+BeBoxtIIhXAeZdGbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XG9nW7LeI5jOkSYcxVsV1LO3n84mZ7+YrPacvDxjZHQ=;
	b=IAnogXeO92xhD56QrFf6yJ6nF1wM+w/XrO4fSUV0gTkGICuGSon9Svpx4o9lt8AKKYhg
	 uwYQTsZceOxekYWYa/4eVWif+FoqmDFaBx8UaONZfZXub1iKHTZaCpH3O8/x8m5orX4F+
	 +pxoDbvoRwyD9Aos9kOhVHiZFTDusDnxrSf0yxvEd7uqTP3zVKhnmfBrafBQ1LvRzl+Az
	 UxoW4VuwbMuWTSP581z6WqEWFLbNK4gha4y4Ke7ZhlGzhbiCKYt+qibV/dmKPM/L2oAsd
	 s73Kxl88H5MIe352urmscL+VAJtwF+fdOz+D4O9fSCbFPgPQmHDO8EM7TOUJ9Mlww9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4OhLa43;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84979606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 02:24:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84979606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4OhLa43
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f04b676219so17699055ad.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 18:24:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796610252; x=1797215052; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XG9nW7LeI5jOkSYcxVsV1LO3n84mZ7+YrPacvDxjZHQ=;
        b=P4OhLa43tYGwoBC3Og1QswsdMB4WJK7rjtq/wQdRgq5cchSqlBaUZq+MGMJT14UR5Y
         qU6JbCUZTPOMmP7OvteRk8Rz2kJHTw3Lis8He2j6XS9b+ZLCSDqRjCRJISBzr/NGTZEC
         3u9zaVPQgKV0WkUfNixkdWO23Z+396wNr91el7wpcpUyVWU3x+X4UvZmpgT/z1wmdrAQ
         gnnqpcu9o4OgqmPOU2KR2l9LPjV1UEin/IqfV6vXvp2l2yx2lSjZ4bwZ/GW4LN6OZw0L
         vee/+vzLbI4WJHIxSJsneO33Hdh8zWIjM34sVvnSS0VXtoko3Twt+X/xyrMBwqgyOQty
         UFLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610252; x=1797215052;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XG9nW7LeI5jOkSYcxVsV1LO3n84mZ7+YrPacvDxjZHQ=;
        b=vu4dpc/QKkR8Ll9KH5UQdlSNEh06Lci/4FxCpDyW888Jykp4nVYvYVS6uezR8bDdr1
         zHyEOtwxzPXaEZ6CUrQAPTjywcISGEgCWT9IDS8gLI27FIMLrBBYcsw9/AXce8D1a5jM
         SBHM8HuNq3D0b6kjv/M4S/0LI9JMlfDAQoleUhKPcVI6e5Pmu5TwGRb7tI9FAZZKIfjo
         F8ghu52+5cS2B6Ed2oB1S8UQWBRb6lGLxVHwtv4bPF0xL1aHgeKcVsLKZKGrTBQO6sEE
         gO1lzS9ucvczixoNZFM7LDsIGvFuixQlxfd78paDsH72fHzRchNy+FNJYmq5/Ea402VI
         F1GA==
X-Gm-Message-State: AB4q+uGDEsD1/HKEOKyftX+g577GCXmxhDo0HWqvmSCjPrQR4rfDmZtx
	TSTtls4/7ec0zlkGZCUbWSKb06wHM3VKEVNOhXPeXHAjwzFIB4nC10q/6/1WRsTy
X-Gm-Gg: AZFdTZeoWrTRGTVqF0TvLxMQ6E7ZHGXa3M6+FWlyegYHB07XR83tFyZVR5Kr/NRniVh
	MXcFqAAnZ2BpUPWeLC6r/d3MCt2VmYsSOrGZ/q5s3WE4UUpRhLDCfLAu+7EvuanKTgs8UCQvJ5d
	oMf5Djr+tns715kZ4Cd/2p0ppgetf3QXIuF+v3yCRfYDI813PNknpANUFcVwg3ZFZYbvXPZoqYq
	023ZanQlOrV8+kmQ7DwxvMmrOtC326FrRQj1kdWxK5sgtlwznhnEsk2dks0Rtfr6pffEPpLOmj7
	NWLgZZ3YVW9gmw0aXOHGM+nTxWDstY5T2FrSjPiQZwZgOtdoaUggjaWzAsXebrQ32ChAcEyLj18
	ZXRVjF48TmfMLMJj6CNfrir2b4n8a7C8iCSCG2OJ9ZUJi74aGAw49NMXjPJ9/69FIMFAC2roLDT
	RO9qQqI4gFPJwW0UzSxy92pZFXnYi+gNqosbpZjJSpuCKnyBEp4r7H4nfQ/NyXJ/rSrkjBFRsAU
	TRilz//Q08CNFyoSn0XynCklxy/MUQn/iDQCQR3rKfD36OOgkD/w86+M/QoCd+qH86bkCFX8r5u
	WMxmmMgc//P442V/jiIZonazkFu5ggrLr1HbsZFW9TA85rxwlVNmS1U=
X-Received: by 2002:a17:902:ccc4:b0:2f1:af0a:5b94 with SMTP id d9443c01a7336-2f1ba15840amr84709375ad.22.1796610251534;
        Sun, 06 Dec 2026 18:24:11 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76a0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c0e3sm40003505ad.33.2026.12.06.18.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:24:11 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net-next v6 0/7] net: dsa: motorcomm: Reject isolated redirect targets
Date: Mon,  7 Dec 2026 10:23:49 +0800
Message-ID: <20261207022358.37700-1-mmyangfl@gmail.com>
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

v6:
 - fix build warning
v5: https://lore.kernel.org/r/20261206022040.4020726-1-mmyangfl@gmail.com
 - reject bridge join that break redirect rules
 - ensure no frames are dropped during isolation update
v4: https://lore.kernel.org/r/20261204101300.3680838-1-mmyangfl@gmail.com
 - do not block hairpins on standalone ports
 - derive port isolation masks on the fly
v3: https://lore.kernel.org/r/20261201081459.2104904-1-mmyangfl@gmail.com
 - compute the isolation masks in pre_bridge_flags
 - fix code type
v2: https://lore.kernel.org/r/20261129115556.1669188-1-mmyangfl@gmail.com
 - recompute redirect rules on bridge changes
 - reject bridge flags that break redirect rules
v1: https://lore.kernel.org/r/20261127142732.1337041-1-mmyangfl@gmail.com

David Yang (7):
  net: dsa: motorcomm: Remove local cpu_ports_mask
  net: dsa: motorcomm: Do not block hairpins on standalone ports
  net: dsa: motorcomm: Derive port isolation masks on the fly
  net: dsa: motorcomm: Reject isolated redirect targets
  net: dsa: motorcomm: Reject bridge changes that break redirect rules
  net: dsa: destroy the bridge port before the leave on join rollback
  net: dsa: motorcomm: Recompute redirect rules on bridge changes

 drivers/net/dsa/motorcomm/chip.c | 309 +++++++++++++++++++++++++------
 drivers/net/dsa/motorcomm/chip.h |  11 +-
 drivers/net/dsa/motorcomm/tc.c   | 150 ++++++++++++++-
 drivers/net/dsa/motorcomm/tc.h   |   8 +-
 net/dsa/port.c                   |  12 +-
 5 files changed, 412 insertions(+), 78 deletions(-)

-- 
2.53.0

