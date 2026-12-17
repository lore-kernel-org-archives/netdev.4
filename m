Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509069;
	b=SYsbDH+T41K/KBRZHT1ZDoEhGJaRv29l3TpKDwNskbNsRoy9thP2NMoFll34Laxxb5so
	 lq8xscg6EITTnesXrTUim7TryH9ChjlUge5uv+ld1Q8AOGsSp0VnFOB9zQ5XDP11kWBYo
	 9QWw47/jMl3dZ8lspXHRA89ETKFRSAJH3knyCC6VvIBHaCjVaxoc1/6gjuaPmocNEyuUG
	 6hXoyZ69tDzUgrx+qED4vcmYw6U8ZXnSPFjm+upHlshhdiDsl3MXP7CGYjT6ykIsBhw3v
	 gO2ZOMuDxQUVHatH68733D259B6T5aCh08j+JgRq905bmgUwHVPrGiCFKuUc3lQyyng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=koo9876mjRL+DgRlx7FiNHp1NxpQdFDXpE3AFXnnUzU=;
	b=h6llswpF1JXfVOzFPPpdJ1KdUmeKqFLyzXMtX1SR5RyyWy5oh11srmCgCHH5g71lvb8T
	 5r/pK/2yvVUCLA51lqHrDGH+4nJmYmGplseTPpNA46OsOH4V7j+bDCTKGqSqipRloo3lM
	 bTf6hxDnQNBJGjnCtUThPmtvrF0YrOLK4+VnmF6kZsx5fYbmuP6DKTDaK6eFrEuTnrOUO
	 vdSqwknw1o2aNIe59vFqyA81MV+lE1sMscyqC33q9CgAuwfUESsHiFFJJnuoA3Hmw+HRy
	 PJobxAHNeW/P04517eYSOy+GS3Pvcv3ScIv6we+MmZNUdDOHrs1PslhcXbXjTTWDDLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gefAAB5g;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D315C606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 12:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D315C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gefAAB5g
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cd69954c755so482699a12.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 04:04:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797509068; x=1798113868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=koo9876mjRL+DgRlx7FiNHp1NxpQdFDXpE3AFXnnUzU=;
        b=gefAAB5gvcJjVNQTjDUKThs69DxfMeeCDKpFGYpKjAv6YGTJA9sCoI3VtXK4wFk8oy
         kj1Kyq2AcMJHva02oj7eWWx55UNYxer3oJua6MA7Rrq+oNxm7TBOZhWqhkwzfnC3RMx3
         LG4Q2A2nypaSyCIA/c6jb8IFjxGhpXiFOPM75+f8Miv317kztkMjk+oCJbO11fn314i8
         +3QgQSN/+27bWmBKFKA3TE7W4rQbYBugkR5jn5XRWnje1VP5bXmZgccwCmAWzHGmUDrV
         pgMct2obhHne4phfISWM3z788HBuZOw/gx8P9Q3AW8GXKktVW1lXuwD5E4YEJ0DHm0UA
         ynAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509068; x=1798113868;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=koo9876mjRL+DgRlx7FiNHp1NxpQdFDXpE3AFXnnUzU=;
        b=yBcOo4Tw8SjipnFgTX/wWqy0wLhmXCOIHzxv/lWqVJINdmu+fapYH086VjqVsTRlS7
         jdb7Qrug0OuUjyoH3wlLmaM/Cl1wjb87YV3t6mhASnF6Ec72z1ZlwXo8LUU5Lm9/iNkx
         5EXUx2u8YOaVyAO0nO1JVkc9e+qP97yfw3O+LFTyBGFRwol+gzbmgKicc8/OyWSroES8
         WB51lufLbB2GMFQZObSUE1Md0IwlNMzP09Rhb7D+BN/sdvevEzkWcz+adYS2gM1knzmi
         JPANyBIu6kEC4e680TWkTzDT3jyr4S0SOG8eHhBGuTX73NQtKQ3HR121hxn9OkMEK7MM
         0YPg==
X-Forwarded-Encrypted: i=1; AL+hErH+z2cVWarfrLnB0Cd7SmmdN/rKc5JrPXM6h/YgytFalNG8l/Y3hfsNydtC2QgnCSdRWHsS0gU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHd/dJzozXQPcIIsTDivIjBx7abHwZIkHOKeoup4GZSqDGCcGvm
	czwXMm82wYJVD/aVHLLGEZnQYPBMxs+i53OZRYUyG2AxqaVatz0D2D/r/vazxe38RA==
X-Gm-Gg: AZFdTZde1koQx3vaLbZAsBT95w6JvhPocZX0JLBTBrNRJ+6AYAkjvyNgA8omyNTt73Q
	zucg7JySQh6iaKEN4EuLkIrJhrFPB461UCek9fbfKzCHVeA/s8G0aosJeNyOejQjd/wiAxXAHqc
	+AaiCmTsjBGuitIV2PRWj1IJB9/5akexzbcp6lbglTA/z7wMq2sLJDnp7D2+HJcHceLpIiXuGlz
	et8iGiBwKqmfhieqeFN8FUOvrQdn1P4polZgVHda9u/OuvVNjsgBkn3Bn4T779DyQ84Crsd86Rr
	YUzk6XBzEhIaKcoYjXtRXO6nlyZKp8YgMeZDsEUY+JgOhzYCXWziWXZFld1HjoDOJrNSzAPnTeX
	gUIYmNxI2UNivJFbH5jemVCypj5ZltHk62lDj2ggKR9Bg8MLNM0Xty3Ne7/hxoypVyN9/3bC4Li
	A02HNJxzC8Dej2BtQTIBB1TQP6ZxQR2NJdv7C+3b0titDfEiMeDlMV64XA7Tm6KBQMn05QSjV/b
	lFrVrYvX1FFLPCFiF5fQBxT/X3k95V5FFcxhHyyrKPmGjRMBtruMjce4IUM0YbFtZLS7uPK0WA6
	mEJucMvoKKvEKGxCNYzJrUNhhxvLJhW0YCvoagCWkEpi75M6edbuP5/ZrgM13rBJuiXL0VH2gv5
	66c+kpvsxyeBUtQa+kokgHgVMr8PfwqjCFWqXT4wp
X-Received: by 2002:a17:902:e5ca:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f548caa25amr18261695ad.19.1797509068277;
        Thu, 17 Dec 2026 04:04:28 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6a8esm73194715ad.61.2026.12.17.04.04.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:04:27 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Furong Xu <0x1207@gmail.com>,
	Serge Semin <fancer.lancer@gmail.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Jose Abreu <Jose.Abreu@synopsys.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 0/2] net: stmmac: xgmac: fix flexible PPS outputs 1-3 before core 3.20
Date: Thu, 17 Dec 2026 19:04:19 +0700
Message-ID: <20261217120421.1533890-1-jjc@jclark.com>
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

On XGMAC cores before 3.20, PPSEN0 switches all PPS outputs between
fixed and flexible mode, while PPSEN1-3 are read-only 0. While PPSEN0
is clear, every output carries the fixed mode signal (1 PPS after
reset).

Patch 1 fixes enabling flexible PPS outputs 1-3 on these cores by
clearing output 0's field and setting PPSEN0 when it is clear. Patch 2
applies the same handling to the disable path, so disabling outputs 1-3
after a MAC reset stops the fixed 1 PPS.

I used an LLM coding assistant to help prepare these patches.

This can be tested on the DE25-Nano with the FPGA design at
https://github.com/jclark/de25-nano-debian, which connects PPS output 1
to pin 6 of JP1. My notes on commit 5b9348168b13 ("net: stmmac: xgmac:
fix disabling flexible PPS output") mistakenly said output 0 was
connected to pin 6: disabling output 0 left about 15 pulses a second on
pin 6 because clearing PPSEN0 puts all outputs in fixed mode.

Changes in v2:
- Patch 1: passed priv to flex_pps_config to read priv->synopsys_id
  instead of MAC_Version (Maxime); gave dwxlgmac2_ops its own callback;
  documented the output 0 side effect and XLGMAC scope (Sashiko)
- Patch 2: added fix for disabling outputs 1-3 while PPSEN0 is clear
  (Sashiko)
- Link to v1: https://lore.kernel.org/all/20261210111619.874604-1-jjc@jclark.com/

James Clark (2):
  net: stmmac: xgmac: fix flexible PPS outputs 1-3 before core 3.20
  net: stmmac: xgmac: fix disabling flexible PPS outputs 1-3 before core
    3.20

 drivers/net/ethernet/stmicro/stmmac/common.h  |  1 +
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c  |  4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac5.h  |  4 +-
 .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 64 +++++++++++++------
 drivers/net/ethernet/stmicro/stmmac/hwif.h    |  9 +--
 5 files changed, 56 insertions(+), 26 deletions(-)


base-commit: 57f37cc793dcbf3dc40dd35493c128e2577eadd2
-- 
2.56.1

