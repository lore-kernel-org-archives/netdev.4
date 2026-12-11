Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017586;
	b=RS9ocG3vdtrB0MimbKZZhhBIULZHYmc1MiXxAuGmywy5TIxVEKXX5QFDY+kpjt4oOYPE
	 AX4WJhlP3MHb6vjqdcZlErsPKqRFg/qGXGJqTVZnFlopXZsxouXvQ4GI9AVwg74gg2X7v
	 WyJlSSIQ/gmhChCPjnFmO+1/PHcW9YCx1IzL9C89CsP9+bQjAHEthksOnCaanpHSAYNYs
	 LFvCZ4hDtyB78YLvyI5IMVkujQSpkpES8/pZbLrO1cXOc3I0AtdzDFjwLoH57OCWgaPeh
	 3que0XQraWqC0BRxIcnnXjPmlUy/8HBGr03WSXwuvuRxWXc9JDiTuAjXNegD2j4y9lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017586;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=McWXOST+ELprOXO7OQjHws6SB+2aE8JN1SeF2v8DZlg=;
	b=EXKURmnSInNz7fyU5E1vS9KmxLVCqWJUSdoTXluGkPd05hqkQno6GqV9n9/QUzV4WWvW
	 Mx9zoa73rBqFopnaf86U7uPorzYD2v/kEWdfMXKbe8IBKKu4EHR8NLIBl8zvfiLuLY0Sb
	 WUgUeI1IQ7hyvh0lYwaAUs5w2abX1nUCr3cF5YSuKMwZjtt3eE2q9IpCsYoFEw1i2q/xq
	 WiuvWTWQ9OSzI40QsyAnPSFxZZ0Io+xcsbJ2pPLXBcqxheCso20LOQAyQbKQoEfPiY315
	 xqdgSXygkO7yXqBeBU4wrQSn8CwNuPYUpEMSovrBNtAAkFpOZQnkDrFJDoXiccPIY7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MLzpQM11;
	arc=none smtp.remote-ip=209.85.221.228
Received: from mail-vk1-f228.google.com (mail-vk1-f228.google.com [209.85.221.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4EE3606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 19:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4EE3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MLzpQM11
Received: by mail-vk1-f228.google.com with SMTP id 71dfb90a1353d-5ecd9a400cbso867127e0c.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:33:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017585; x=1797622385;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=McWXOST+ELprOXO7OQjHws6SB+2aE8JN1SeF2v8DZlg=;
        b=MLwR7oTKLbFohEuF7UUVQwbL1oO9DKPJXo1Rupe4MFdmlzvQXrpsGJbsdMdKrRQp/Q
         na3zsskjcOQbcJ8RjpTYmJMqSimDsBCSDa7+RGCCCvJkxnzetAZpUguT+0u+s2xLSgBd
         yO199TMDQLjDHFZ/m3U1Gqcz8haue9x7kjy59mpKj2gGTQLrvepYAu8NlHAw0lhMxYmg
         KDVdTDutXJTmmRjL+5coILgFgRGEyGteP4g+6fian8FcD+r47QqdyttJvteBxSsFJLfz
         Jco+6vDGhK41hBP88RAr1YfTp4r5LTAf6v8p5ZPXXXV+KkbnWjbQsvOWBCR49IKGnEBc
         P23Q==
X-Gm-Message-State: AB4q+uEUqgiZJZibh29XHw45OYRcrwZGWwOoO+vnPIc2IsFUgCfwaotT
	810JfqoMdpUhxkHLxBUNBKj86Lw4HuM54xfcphe/bq8M1+B8BtbNIBi79WBhbWGUdyn3NGxfVEy
	FS3pWHUewt/xY4O2INHqV5FLR+pqjUX5cRsJ/k48aDnUbMStTo00ShOQYIhJlhwypmehlyX0I9n
	9D6D1BD4e1xTKAqm/1MjawE9XRy125qojAMH//QCMQbh9kL2U8MLQc0+HNxEbjHoY2mag7Kuvom
	eJwC+mEhytCXS4o
X-Gm-Gg: AZFdTZd86jyk4I02V9IHQr9Yj46fJGjZFk2eNctcYkUvDzNezdei3oadwiwzCFAZH8y
	MZ++MaVrk5lAPI9TZMcA/jIGtoqCGOL231rsHNT9E8/GWnYtsLNepNE+xBR29H4+a4c2ZtpRtMR
	mnQchmuwbYPJtrgHOHxvB2dwIjKyTXbwKhUL14agBslwBzUguMom1Oj/0ggPG9nVyjCBB9I0WEu
	h842NfiEYk6bMTChYRO6Je9IBYxjJl7Eauhfl8s2XS0X3r26X+duvccsk+mrny7qOp2v+LJMfTD
	Gdxeo+HWXzSB7fsfILNnSC5+X9o1SH5yqfA10FFwP0KE68Ih9qvNBBO75imRfVqxRL21zFSjOpX
	H5UBnOHe+4LRgxCG5besLRLtnHVMllpZXOI4QfKyrOPoCu+c8o3Mu9IviFhPpdlVmkDvsD125A8
	/Hu9RI1ztqopI6zKA3ZziN2Ut567lSyugN8LUimA==
X-Received: by 2002:a05:6122:1b05:b0:5f0:388d:93f6 with SMTP id 71dfb90a1353d-5f06768aed1mr3356278e0c.19.1797017584644;
        Fri, 11 Dec 2026 11:33:04 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 71dfb90a1353d-5f17c4a2704sm5458e0c.13.2026.12.11.11.33.04
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:33:04 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-384c78aa0dbso1665587eec.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797017583; x=1797622383; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=McWXOST+ELprOXO7OQjHws6SB+2aE8JN1SeF2v8DZlg=;
        b=MLzpQM11204QQPfJTi6AjHPBSGje+rSMrDYmhcGrCcq4Pd7Wh89cmrr17zuSJWTxg6
         xMPhBa3tW0QlpfJYiY+YyqtqOf+fHPlkhBQ51iYyI7jeZZr+o4Hq7H7fuDEDXjjv9+iq
         SwLO1B2hfeLP8n3ZTXgRzV1cHh5rLfIx7rl0I=
X-Received: by 2002:a05:7301:400b:b0:36a:270:ce76 with SMTP id 5a478bee46e88-389e36881d8mr3605411eec.33.1797017583370;
        Fri, 11 Dec 2026 11:33:03 -0800 (PST)
X-Received: by 2002:a05:7301:400b:b0:36a:270:ce76 with SMTP id 5a478bee46e88-389e36881d8mr3605365eec.33.1797017582649;
        Fri, 11 Dec 2026 11:33:02 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f3924001sm443775eec.12.2026.12.11.11.33.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:33:02 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Doug Berger <opendmb@gmail.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v4 0/2] net: bcmgenet: Support for NETIF_F_RXFCS
Date: Fri, 11 Dec 2026 11:32:57 -0800
Message-ID: <20261211193259.3750995-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

This patch series adds support for passing the FCS up the networking
stack which is a feature that the GENET controller has always had but we
did not wire it up to NETIF_F_RXFCS.

To simplify the implementation, we mandate that the interface be
administratively brought down in order to toggle the 'rx-fcs' ethtool
feature bit. Doing this live would require draining the entire RX path.

This was tested on a GENETv5 board using a BCM972610DV reference board
using runtime tests as well as across Suspend-to-DRAM (S3) to ensure FCS
on/off survives properly.

Changes in v4:
- Patch 1: unchanged
- Patch 2: properly refresh against git branch to include FCS bytes
  accounting (Nicolai)

Changes in v3:
- Patch 1: unchanged
- Patch 2:
  - do not account for the forwarded FCS in rx_bytes and in the DIM byte
    count, since rx_bytes excludes the FCS (Sashiko)
  - reword the commit message to describe the successful Wake-on-LAN
    resume path accurately and note the dependency on patch 1 (Sashiko)

Changes in v2:
- Patch 1: unchanged
- Patch 2:
  - replace the -EBUSY returned from ndo_set_features() with an
    ndo_fix_features() callback that pins NETIF_F_RXFCS to its current
    value while the interface is running, so that other feature changes
    are not blocked by a pending rx-fcs request (Nicolai, Sashiko)
  - clear NETIF_F_RXCSUM in ndo_fix_features() while NETIF_F_RXFCS is
    set so that "ethtool -k" reports the actual state (Nicolai, Sashiko)
  - remove priv->crc_fwd_en and the FCS trimming in bcmgenet_desc_rx(),
    CMD_CRC_FWD now mirrors NETIF_F_RXFCS (Nicolai)
  - drop the Wake-on-LAN references to priv->crc_fwd_en accordingly

v2: <lore link to v2 here>
v1: https://lore.kernel.org/all/20261204230048.3554713-1-florian.fainelli@broadcom.com/


Florian Fainelli (2):
  net: bcmgenet: keep FCS forwarding when exiting Wake-on-LAN
  net: bcmgenet: add support for NETIF_F_RXFCS

 .../net/ethernet/broadcom/genet/bcmgenet.c    | 61 ++++++++++++++++---
 .../net/ethernet/broadcom/genet/bcmgenet.h    |  3 -
 .../ethernet/broadcom/genet/bcmgenet_wol.c    |  7 +--
 3 files changed, 56 insertions(+), 15 deletions(-)

-- 
2.56.1

