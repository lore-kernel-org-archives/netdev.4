Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523667;
	b=HLHAZNIAMmEx2ZEKz3GBasUs2H26Oh54vDHdzcfyrVeKx9/qy1l/PE4WTgiGpL/FU8H2
	 FwlaOOpPa1bE9shnF9FgE7HNao9TnsKMKK9HoVQdtZZsrIPDRr0VsVLvfGpEdbqvvYZfK
	 SMywIMx+TD74NlTV6yCChEV8OFLPSXpr5TT+8zawxEMCUBoVQvyyjsu6Wcpg3T9DxboIs
	 41KpFCCCsP4Ljax1M/GBM1XoP4ibm9GmUNy1j92k5CtxOy3znotRsOvTDOs2HEeqcoMdj
	 cpIfVBOiloBSXoqcAWN/mFcoiU1GHaTKUGfSH7fKVUPtOu0hsbFxSMvvcJbFfKSChdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7TxEIQ0MCmxuO2P7/BvBcmSKDQ5Oh/7Nxoech62ZLsE=;
	b=ruEolYPfkQNA0lRL4kfg/Fd51sA9rmuIunjxltccxO2sQdsACSZrwAKSlxc/GYPE1nc+
	 vLsytFgrgseTZrLweieOkqRJSNevm7H4NGz3ygcAhROxdu1T84bxvDRJYyRVpdhYcsrO6
	 QWkVc3b46+w7o98aYZmunYQJPiaQ79dh7hgJ2gDOeyUsuM0h8MkcH81HZbJY4E0I9m2mL
	 ohGh1Tb0LdyaC/lyuJrmqA4vDbWqHGfSPDIlxJtOayAmcB1gEGr1QX6J5n62CLpx4lVL0
	 v+fwk4k+lkncNjXk4l//agCgMrOMj5D7j0zqcoc0ubpN9zbdvVb5UkHKU5FWkkIZIPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6UAqwoL;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA24B606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 02:21:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA24B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6UAqwoL
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so868449b3a.1
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 18:21:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796523666; x=1797128466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7TxEIQ0MCmxuO2P7/BvBcmSKDQ5Oh/7Nxoech62ZLsE=;
        b=q6UAqwoLvQHH8ITmj2SYaIxH6e+BaGd7/32Ssp+Ka5SPe2uZvTmTHooBprDdSA+rwt
         q+2yjDl2LFsMrzErMfsDPnQKSKF6PdPBFEOQ98PgF4W3kR5MR1yfpWOO7oYbn9zJnH71
         qmijCIETBZOfQxwG9Ngp3ep5OE0k0aVpaqcbcP6BcMTBLma83M0H+e7Bz4yPWEcFtLJp
         Xp5BDPZPfOl695MlouBtnR0OloHPX+/r7zEBiAcLS+Cw+KE938P+LmoMZbR6ugff1bB2
         knnar4hq2GErcqkirZaOOeBcXwgfW+qM6vrZ3Fh8kOrWxmjFMgmOD/y61KBMmr4sZLbV
         gVbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796523666; x=1797128466;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7TxEIQ0MCmxuO2P7/BvBcmSKDQ5Oh/7Nxoech62ZLsE=;
        b=VU/6YUk1GdNFtEejUKOPsfcb4BWEkes2Ayve5Ljjpej1YDX+pY7Z2vd1CZIIGLpYsD
         Cm8i3CDL0PwtSz8NCu0DR4PLl7Trqt+oCr814qEbvRS/cCWrOKE0kj4I8Ph/iNNa9amF
         n21Smetb76CHcZHM4EqvKkkH+MFXn62xlsYYSXRcRc/NfwT087polwMcWCH+e0AvIy9l
         J6WKfT9FZIL7mwIyjwy376YcVVAZNjo54oENhiiGO6LmAgL6Q1hS7ap4GGwdfhux0amb
         uqmrybw/VdD38mt4Y4ZugcWd0wzZe8b+87lULPFpJJKjjmtnVfeA1dGS1TzTqsRgiMCo
         oSZQ==
X-Gm-Message-State: AB4q+uFhVpCKj586J1NsGcVubLlAQuIJv+SFcrhViqeiX7Mnhlc06wca
	jca+M/gf4j4HC46nkgkE4NIoVsTsq4t9+8eSJlyU1v5xtcUz3145xPK1OGZegTP3
X-Gm-Gg: AZFdTZfIRCH2v0/zQGxfR54DPbNPT5Nuizj5ncdxXdb3joGLGM4ngrSl7OcsV4o5Nyz
	1SP2JHjkajSZ61IlU6p8L8ZvHdzO3ZldhafYES9o+g/b2O8MqlgIRLaAd9WACJ3onVYP8e/u86M
	K0gQynbSq43JsEvZNjXj3zHjnePjmJPitOprDW3Ome6SnDpYupBrRBB2Z65OLL9Lx7mp2Jcm+8T
	YYzu+nk9oEq4ahTV/GMP15fQlFAAA5Ry3pJgZNwyGiqoLtohx0yqVu0gNfQ0prcDlhXuTB0jXST
	pFJRcmmgzZhnSOdm4VbgKhYSwmcubzjwmOFHy8Bbs1IuUNxWvTPJM+ajsYAijefi/NoaEO6tVb1
	cmsWSXD99nfraDprg8w4fipwmWVZw2IIHJaowzIt+BNij/nQZhgZl3rz/WfJaj1JVV54RdkiOid
	zYEnSorH7XWt+H2DcJNsVG3pnnTNhPV7pYiJh/EciqCVDFAa0NVFcbDzq2W8gmI4NdNBdpQxXy8
	msg3FnYC4AhrY5beHWfXi9JX4BoJijx6zqlGcA8HUH5oO2KZQgUgvEcEh3zTNJSS9yASapAcc2w
	Emt14IKRKuLnFYlyGE0s6S5wgL4/cLzBpEwb8O3tfzk7NQiRMwnH6ms=
X-Received: by 2002:a17:90b:4c46:b0:3b0:accf:5c66 with SMTP id 98e67ed59e1d1-3b5e0696092mr6065652a91.49.1796523665842;
        Sat, 05 Dec 2026 18:21:05 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76a0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc7157dsm10435971a91.15.2026.12.05.18.21.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:21:05 -0800 (PST)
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
Subject: [PATCH net-next v5 0/7] net: dsa: motorcomm: Reject isolated redirect targets
Date: Sun,  6 Dec 2026 10:20:31 +0800
Message-ID: <20261206022040.4020726-1-mmyangfl@gmail.com>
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

v5:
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

 drivers/net/dsa/motorcomm/chip.c | 308 +++++++++++++++++++++++++------
 drivers/net/dsa/motorcomm/chip.h |  11 +-
 drivers/net/dsa/motorcomm/tc.c   | 150 ++++++++++++++-
 drivers/net/dsa/motorcomm/tc.h   |   8 +-
 net/dsa/port.c                   |  12 +-
 5 files changed, 411 insertions(+), 78 deletions(-)

-- 
2.53.0

