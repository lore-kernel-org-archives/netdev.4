Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506103;
	b=gBa7clRCwHdQT2KwVem6VMtULE3RvFDqcEXVTrAvkj051WunXhaNqQR7SBLTk1ANU6d1
	 f0AjPqFi4uqfkESY+fmZpljabHB1/ykwtOGiT/mOxwApYg2Gyxv8bfGES0y/nFs7BxIt1
	 4ceIwz+dDOBYnP6cbbsa5DvBkdjKx2rn3VqwvOC7jdCMVXpIU4gUiIJSJDL7ebQBWA3X2
	 MW3qPdenmd6GrQj3g6Xrr+9te8MJedSevHCg4rei1YjuNiqDy2B9sQn6SxX7YtdEGERUM
	 A9fJBuGxKdKUeXpBsXgmT2UWkUDJgiaDqYuHi/6FhGmA0m+6fRS0vqOEkDI3XDqL/Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SA5VG82Px9eIaxruXsYIUXX7vlbZqmPMtG+ldDS0deU=;
	b=Z3ZHk9xgS9jyr2bchGMyy5vwbIrX8mcoRRembHzmcV7sx4fETyv/zwY8sSmH8xcIL41+
	 JwinGLA9ut1xqacgklWNK3cSHArZOKdxohKqy6an0b94dhGezPHdb1hdROMaOth36j7O7
	 SUxDyBVqCueq6ZD0XEPPOd8+ljrw7O+zRT9Gh2e0xxNm0NfurYzI2wv7HkIznbS0LZ0Ww
	 1sZstpZslTA1ukHKOKd8xyXz6mRHTjv7vYxjAKOXal9Xhka2Q4Z/okLtmcGQ+RJSUXj5+
	 Dux5dKFgoL9PDQqPe0PQl5xBSgn1W1F6wQZpyG/RSKGw+JbbDFrhS1dzPGRy+onkoEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Y6KvKfyd;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C4EC606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C4EC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Y6KvKfyd
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f4f5bf835dso5117615ad.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797506102; x=1798110902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SA5VG82Px9eIaxruXsYIUXX7vlbZqmPMtG+ldDS0deU=;
        b=Y6KvKfydsv3bTvGIF2usRQ8V5U3SEJxN2o9QRl/xgwYrPuNfjbAmAETX1gb5b7pe3i
         Bd1/VY74nYrkt0mmlpKHFKRauA+Eoy1keLcvt4ujCYoyH5fvcgHB5gch95iDFm1bcc2W
         /ibMBqOxb51zntJGlApr/2R9fKrK5ka/KHJ3fmcZdgn/cT05sW/vpbDPspccSUuSYfrb
         d9MxbzOmCN05DFWPOfAyZ0s0Z8EaC9I6zhn1Xysyt9mvBBw4nkAO15qJK3mV33wiLrHS
         lKb8qbPAGPRUNJ7ttqHThICUOAZB7iHfLLEBaOzd2gweBqNkQENsLdCC4kuilpsrJOtA
         skKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506102; x=1798110902;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SA5VG82Px9eIaxruXsYIUXX7vlbZqmPMtG+ldDS0deU=;
        b=NYtqIP2Bojq/V9mSdopFnnH7ht8QN1Gz8yn/gghML/ZMDdWrB35yNZHN1AdGmQ1RiL
         /NT3GP0sPf7jgVsgcVryZ6TDFImDbEk8VYe/4negY7blYcVncktKPRrdTZDdZPXD9RXb
         m85OLtq/6+JAd+vexrhiruU10h1F4+dvwpkYuihA9NDOiVD72wbr5+0DJx0/cYcXq/6r
         HmBZOMR7/f5HXoEXrfQKDVD81Nu2zWLmO2xGCdBlyQyGeuvRIhVx/Yewj6idWbh59DhM
         K8QY0OFyRXdSNAPCpgqJ2q5iALvA4CgxS47Skm8SLnvCHAeLQS3BYgUbB4tNp28/k7u4
         ishg==
X-Forwarded-Encrypted: i=1; AL+hErFpRGzKYt3SLW2Wq+0Yi6fEuw/dW9Qr+ySCJEcJl7P/3T1Rq83S9F3pcPkhPFvOtJlCr51ia0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtMTgpXBn1dvChiCqO279B/1pG59F7nRcJJTdvyYB71GMz18J9
	QLozmhjlU4+IzlQlYhSCY/twBqa94Iv+WGQVAXde0McnKoErtb4H+E5CjmquWb9REg==
X-Gm-Gg: AZFdTZe2GGV2G418dCC0/C8UeUNvhysz+2qAxRiSbBPt+uIIKdnsdtJlsbReqZPR5jm
	R8DDbSnsGIvVF5IrikZRO998eaQsTmyBExCoeApkXdUv+b7xM05rz8oEJg6xH3addTjPVT1wN9n
	/AHayY6tOR30hZh8L/xos43JgVylInKl2uQpHnrkHsIZxTduJ0qBhEJWZBy2N60DE2h4tlOoaTE
	PV2k/528i9AsDHHmVkr9meSmj8GCWPGbO3LdZtXvwO5jf+HhFQn2I/mCgmbA47dxcZgmAgfMKaO
	O6ye/p2LzzKlnppoGNNv7h9qznudwkvO/tlfvAxPaDQuAzThloYMvwC5Ba7LCpg+03OriOLB3js
	RsNA7Gpj6wecDGkEg9E1cT0L46vlQ/FQ+ogQ3Wczm3+fCp3lX382Vsvd1suwSe2a8P7D0hSos9r
	wCNP2evQFeVCQzptdfBNvBGde1oN6TnT5JTH5+bE1tqIXCHxxukK9eXXP+ERo9/4K4kTkYOEg7L
	9YozMLs03WOzZytnNt89m06jIgKgRR1QjPpsKpSY5vutIMEeV7RlxSVFL7kARXkWxh5phkgjtBz
	o+rHi5ymKLc47LTSsnBGKAUFbW6UYhPmprJIRu3w2EaTMGPCUHd4Ni9565eoPzijzDeI/MQvKxf
	XHB81R/kImXCdAbhBGnbDHxSfKViSCeWTku/Virl/
X-Received: by 2002:a17:902:e5c5:b0:2dd:c053:82f1 with SMTP id d9443c01a7336-2f548b5167amr14444265ad.40.1797506101673;
        Thu, 17 Dec 2026 03:15:01 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54a95032asm13898865ad.54.2026.12.17.03.14.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:15:01 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: Zxyan Zhu <zxyan0222@gmail.com>,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>,
	Rohan G Thomas <rohan.g.thomas@altera.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next v2 0/3] net: stmmac: xgmac: deliver external timestamp events
Date: Thu, 17 Dec 2026 18:14:52 +0700
Message-ID: <cover.1797505982.git.jjc@jclark.com>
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

On an XGMAC core, external timestamp events are not delivered after
being enabled with the PTP_EXTTS_REQUEST ioctl. There are two causes.
The interrupt handler reads the timestamp status register at the GMAC4
address, and the timestamp interrupt is never enabled. Patch 1 fixes
the first, and patch 3 fixes the second.

But a local Sashiko review of the fix for the second revealed a further
problem, which was confirmed by testing. With patches 1 and 3 alone,
with ptp4l transmitting and an external timestamping channel enabled,
the XGMAC timestamp interrupt fired continuously, a CPU stalled for
about 20 seconds, and the TX watchdog reset the adapter. This is
because a TX timestamp waiting in the MAC holds the interrupt asserted
until it is read. So patch 2 makes the interrupt handler collect TX
timestamps and hold them for the TX path.

This is joint work with Zxyan Zhu. This patch fixes the critical bugs
that completely prevent external timestamping from working on XGMAC; it
replaces patch 3/3 of his v10 series:

https://lore.kernel.org/netdev/20261109134506.2794160-1-zxyan0222@gmail.com/

The other two patches in his v10 series fix other less critical bugs,
and these patches will be sent separately. In this series, patch 1 is
based on patch 1/2 in his v4 series; patch 2 is new; and patch 3 is
similar to part of his v10 3/3.

Tested by Zxyan Zhu on a non-Agilex DWXGMAC2 board. Tested by me on a
Terasic DE25-Nano; this board needs an FPGA design that connects a
header pin to the EMAC's auxiliary snapshot trigger input, and a patch
that makes dwmac-socfpga take that input from the FPGA instead of from
an HPS pin:

https://lore.kernel.org/netdev/cover.1797033254.git.jjc@jclark.com/

A suitable FPGA design is at:

https://github.com/jclark/de25-nano-debian

I used an LLM coding assistant to help prepare these patches.

Changes in v2:
- Patch 1: added Fixes and Cc stable+noautosel; the message says how
  the bug was found and tested; reworded a comment in the interrupt
  handler.
- Patch 2: when the queue of held TX timestamps is full, drop the new
  one instead of the oldest (netdev Sashiko review); reworded two
  comments on the new lock.
- Patch 3: added Fixes and Cc stable+noautosel; the message says how
  the bug was found.
- Added Zxyan Zhu's Tested-by from v1.
- Rebased onto net-next.
- Link to v1: https://lore.kernel.org/netdev/cover.1796744156.git.jjc@jclark.com/

James Clark (2):
  net: stmmac: xgmac: collect TX timestamps in the timestamp interrupt
    handler
  net: stmmac: xgmac: enable the timestamp interrupt for external
    timestamps

Zxyan Zhu (1):
  net: stmmac: xgmac: read the timestamp status register at the XGMAC
    address

 drivers/net/ethernet/stmicro/stmmac/common.h  |  10 ++
 .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 110 +++++++++++++++++-
 drivers/net/ethernet/stmicro/stmmac/hwif.c    |   6 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.h    |   5 +-
 .../ethernet/stmicro/stmmac/stmmac_hwtstamp.c |  12 ++
 .../net/ethernet/stmicro/stmmac/stmmac_main.c |   4 +-
 .../net/ethernet/stmicro/stmmac/stmmac_ptp.c  |  10 +-
 .../net/ethernet/stmicro/stmmac/stmmac_ptp.h  |   2 +
 8 files changed, 146 insertions(+), 13 deletions(-)


base-commit: e88a6476165f448f65b13e6a849fe1ff71779c40
-- 
2.56.1

