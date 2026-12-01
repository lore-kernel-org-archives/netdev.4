Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113771;
	b=plx11i2bgSmIY1vuZX9R3wEEwT/7zLBZsBS+VFyyUhUffmI9UbkTSxbDN1qKQmODXw1d
	 BXApnDDtkFJPpWeTew7yhslC3tNxMIZQ6J6D/xlsHsNNSk68haFrdQ5qYHFrojL6uLdyc
	 ROVKdmWvhruEQlwHInqRkw4pTkJboNJ9ePSlX1fVFaC1dKYUx94bZ29itxUUv3iO5fpoF
	 AmwjNhzfSMT74yFSvgKM1X0iflam5FqVq2Prv5eC+td3fPK1Gk5QxKEZd2ewkR26BXZN0
	 2qHBOELbdVIw0hm2JbQj7h+f8zuwqDF0nNq6DpUhclprzRgUy9bzEmp97wdopvNehOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rxALb/2J0Lopcyg1a50poxtDnymekbd5aQ4YeDQMjS0=;
	b=sWZPZJiWkuupkKd/vHDDDS3mklx33SET3PJ+VvtrdD8b7Ssot4ub+DApRjZybomecXNi
	 UiTJpFqUzBkJq+K4Kv89N/CaipuLexmc9X5UV6uCvkcBMuZUkl7iSMuLSY3pP6VaU34+t
	 9uwv0aLVkRxykQJjoL4To6+0zNGSrEYi/az9/1la4L401c3+cf/NwoQUFf+frocHvJZIm
	 EJE+cFZu0/nHvnJJb7Aw+iuAaSw/qDwp7/HjWms5u8ajBNlgs6P8GbyZmxv1Wp7GsPzko
	 I8454q/TFIqmkQOfdRd3JmHrFNRdTYP2ms2e4pXndtfwfvhehfYfVN5s1kIQnmaWTDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qJQktBDC;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D58606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 08:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9D58606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qJQktBDC
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso6859834a91.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 00:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796113770; x=1796718570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rxALb/2J0Lopcyg1a50poxtDnymekbd5aQ4YeDQMjS0=;
        b=qJQktBDCu1Bi9Px9P4NOTAdpgMcRkEcw0rtHIQ9LNBFOh59iKB3TlgkMpoQlPsZLMV
         aUp0aCL0IJvYAuy33Wdy+HEgWse7/e5wO31RYfysY458EKjyM2Cg6gyJtnYdJres/TSd
         +ANLZ8H1gjI7cwx1GMMrMcMlqye6OfPz5U4CxoASWaqb57vBb9ODN7CL7hQoMiMOeKz2
         De1bTa4LwuOJ9wAqoo9wAF+58/p4bQERmJ7SPYnMyOVFpZsQm0okj7b4I1Fuj2Q21AoK
         saJJRjZdgtUWr5Etyf0jdYl4E8epTBVXYfMvar9Vv/Y6dKaBsXDSWfbQCKlq55/3BETh
         tSkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113770; x=1796718570;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rxALb/2J0Lopcyg1a50poxtDnymekbd5aQ4YeDQMjS0=;
        b=iUKJk6ciqceLedYYHlLW3rEaodCAgrvYATlNcd0jH5bFUPRyjrDffsfzRwlSrgVnCj
         ycc14V0OPbplfiMt6HLr3pWIt+7kRmS7QEgDgkm7EJiACrtzD81R/kCtt3S8h6UAkT7Z
         UL+b3+05Yya3cxY6h4hmdI+ZmEtAyTEpqHkbEpMStfPHUI0VvBEnET+s+/e2WmjfXtsP
         KnOSh9RdOSdowFRa5Kyz3eRDJEDGu0kERtzi0k+fhvqBXu4yO+cdEaDqosI8QdxkcoPY
         2BcJJN4Q+sNHPPK9pnJFUD6VJLcTwukzJqewJGAFncT+NGxWEyAkCEBeDUqgaM2kgxVZ
         tgFg==
X-Gm-Message-State: APuU4Z/2NCtK5voehNdv834mgnG/KlC/T55dRVHJMRbeVf03vjoTWhM2
	PYeLTTiiJoxV9NfR8r88GHK/lREL1MsWqOtJe8lvPIsOF5t0fwFei5K9nP8h7mv7rA==
X-Gm-Gg: AZFdTZfHTdRdOtmQKeW7Bdax0xkL9uA3hgN0TZqj4vwnNx3iTE02lvtBSml3mERfZcX
	xMxDicAUe/tZ0/6XKFfOzQifZtNOPtsr/Ucci/O63e/uy6yAqAZBNIB+QzXjpNFMAdZmYLXA88Y
	13ZR2gpNg5iBah/UHT7/C1j0t2Wk6THbNSrQ3/1tZObmYqfioE4hb88e+mMLzlodcqW4Say8odl
	2TiUzO/x7nZ6VUMIEOOjfxfGYD/dMPhFhICjCN1OY/+HXuN1CUOK3iJ+G/ViuN8PPgdAAAYU/hd
	vdV7B7Y4Lf5Ds7D9ewEEdjBiadky6QPInPuzlA1xxEeZ+12YABRDNbg+wDCTNhroKngMbcCyAHD
	I9aczvIUetgO2QsboWXvHFx87DZIfMKGkx8KQ91rysJplfT5LdRWkInxDZShnHOUbJzy+xZ1gAG
	vj1oEpjmAWD6bj/9PTY6N0HxZK4n3H/A98JndC5jlEwLoNNkXVDQi9Gn1LtmiPpio9UkCt4ad6n
	HIEDEViYWQuriztpti9ZsHW/qfJdSp5fK0FQUhsSTWumNguwIh0kPFV9UILyVUNm/ekUAzXmjbB
	8p52uZEryVCxU0MGDSnTQzowNxro6xke7zfy4z4bplBO5rljLUi5kHHWUJwFHoyQuV7uWdKLZSq
	8PP7lVs1x2iOguQMJwWs=
X-Received: by 2002:a17:90a:e7c2:b0:3b4:f983:e52b with SMTP id 98e67ed59e1d1-3b4f983e5f7mr14789306a91.5.1796113769970;
        Tue, 01 Dec 2026 00:29:29 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm41081844a91.5.2026.12.01.00.29.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:29:29 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next 0/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
Date: Tue,  1 Dec 2026 15:29:21 +0700
Message-ID: <cover.1796106489.git.jjc@jclark.com>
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

On Agilex 5, an external timestamp trigger driven by the FPGA design
never reaches the EMAC. The EMAC's trigger input takes its signal from
an HPS pin unless a bit in the System Manager selects the FPGA fabric.
Nothing in the kernel sets that bit.

Patch 1 adds a boolean device tree property for an EMAC whose trigger
is driven by the FPGA design. Patch 2 makes dwmac-socfpga set the bit
from it.

Tested on a Terasic DE25-Nano, where the trigger can only come from the
FPGA. External timestamp events on XGMAC cores also need a separate
series, which will follow.

I used an LLM coding assistant to help prepare these patches.

James Clark (2):
  dt-bindings: net: altr,socfpga-stmmac: add altr,f2h-ptp-aux-trig
  net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from
    the FPGA

 .../bindings/net/altr,socfpga-stmmac.yaml       | 10 ++++++++++
 .../net/ethernet/stmicro/stmmac/dwmac-socfpga.c | 17 +++++++++++++++++
 2 files changed, 27 insertions(+)


base-commit: d35a725a7c96504f7deece4dfaa83bee6a98fe0e
-- 
2.56.1

