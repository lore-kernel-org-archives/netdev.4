Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926636;
	b=nKd+xluFPxhdSgpX0Km0qHbQ2XjYobjPEHbkicTMsf+/clrkas3beeKUyfNYkctafWxx
	 RHZA1cF9lTvvYBCNTyl31+5a+RmUQSzZ8gPPCHcIVrDXvy4b8JnvDyRUQJgxEjhrBRi8f
	 wl3AhUKBULpDcBRBHyvNt6tx0G4j40DoNhgAwYb2FaGeV97M71Erx3Bj33xbSAAeP7JXc
	 jVBBngQi2I+nP5+epg+0lKZKGRsoEBfNQyjeudtGic9Z9NjfGxh0I7FrGWeqNNjZa0yx4
	 uch8/ix/EyUU/Zl1Ltd9GvnP1lgLxJKs6tsm0X8lEYh7ZBlm4B7A7RWThtsQ4PKyehQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926636;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=UmVvS3yxNhVgKqkbCmvJOLvVIZqyzDkL9KYhcyYPgGw=;
	b=UULtmofHrfYmGXAS9TbmViIK9MlWQ1XgSJdVZCGIr4oIabfRVUKL/d10fSwvHiOKy86v
	 Sqkamg11AZEotSkfeMzfZJIc4y5ThgjmhZb7Y7aWtyEH6dLNfQ92SxViomhNVnGm9JhSU
	 Yxq3B2ls99JKU4Gin2LMO/8EJ7gRxgz1MYzSMnjqqRUPyirSfWeZvbqGOsojn+ovICCBt
	 b5Z9rGiVwC8psZ/OmbauRFwG1M48q1p8ORRvB+tPcMPh5DCRTjaeUKBktVMUW1XScUF7f
	 sw8AfhBALSyq7YATUTBNx6HlPm38STDjYXQJ7bld9Vbxv7pg0jLK9Q9ZcP5NJnwlPJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="gTOuPH/i";
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 103B9606A33E
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 103B9606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gTOuPH/i
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so1532990b3a.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:17:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926633; x=1797531433;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UmVvS3yxNhVgKqkbCmvJOLvVIZqyzDkL9KYhcyYPgGw=;
        b=QgdqyUpaAX/gNPYkGCet/41W60emU4SsPjmeLtnbAL8+rje4muRN6MZOjrPpgjy4Ur
         QLRlxtjoC9gzBcJGvdZGsCCTqNR2UL4zgaRBYIG3s8iwMBKoBbAr5e+e3aRy47CraMaz
         CvIVczw3n2ZLirF6wjsttTCg650uCrUOhifn1nGctm1P9F36nX6aWzMfQdjS76CVj0de
         l96rGSYtKizmLO25YowojIMKvKkcKb/6TYuWiuG5Jg2p0riRnHcjHS/bcgYYz5n8C5PP
         Wm3MDr0/DPNPT8lZ5lFsQ4p1O8tEK826CtrvWKjz2PhIvHgsRELpM7XH/28ifbkHt0uH
         zxog==
X-Gm-Message-State: AB4q+uHeZnLihml4S2oofOePuAz5GwEQ9pwX7zEKbmuXOEkvaDQnXB2r
	ZMGOsgomzOIwVqBVnHDuuloJe5nmnSFfFoZiQz9nkG+azmr4WEZppVqCvMahVCnD+nDD+TyvHtj
	DGgUW+NBeJ2HIJSC2koRmX/D2+l4uP1rI8P4ZY1UYTChU4PvkyJSHePz0SeDjGjNtor+JeXbwyU
	WgGaF5yGt4gUFFNgo8yXixAtBx6HepgOZspsfxOZp4SrxuQjYhGQCYZ4rbbL5VwRLTjmW/siyYy
	hiH3ZAB1cVdvW5k
X-Gm-Gg: AZFdTZdoLXsTiNuOW1Eu9MfBgkSwXeT9CxYAA6R8fXKRipgvZ3ZO8y7sA4dHJ07oDH4
	u0BXyGzcDnE9zMcEuLymkntE1PpUUSeEN7A0taArXEvTxInRNSfzybh/JVJWcqZ9pA27YWE5XHw
	SBP4tEnzOqzDfkz3yymSS0azfDvi0dYqGMdWUYcfxtyMn2tqJaD3rh4kWjVgqsvlxmHxvA6lF7Y
	fHgksdWWt/kCo2ViVPAx4LVbf3yuIWhBBEJsOoqV3Vgg+sxg0mXtxOvOXZuskKd1FbvXinafXNv
	26qXBakvwG2emHemGC807e8Pay7i7rUxzD36DLVrlLp+HLxgSIiO4TMoJMf7lD5ZIgxPHwRL1Tl
	fL2DNZTxI00TA+U3dQZ+T0mrCgN9df+waqBZmEtNdAJbJywWr0fME2Z5Gd3VlcZp0HWfUpDt/gJ
	8EorSj6qH635cD7BACZ0eT80b1BNUQvKbzX2aEyx6T
X-Received: by 2002:a17:90b:2b45:b0:3ad:ce34:f63c with SMTP id 98e67ed59e1d1-3b86f3873ffmr7226535a91.30.1796926633210;
        Thu, 10 Dec 2026 10:17:13 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8b947541csm35555a91.0.2026.12.10.10.17.12
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 10:17:13 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495dd0f07eso14780085a.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796926632; x=1797531432; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UmVvS3yxNhVgKqkbCmvJOLvVIZqyzDkL9KYhcyYPgGw=;
        b=gTOuPH/icZ1hT0VriTM/GR3bbmMo2Qg0kh4g90JNCIwmVivkJDF0hJyESkTO66Z3Z9
         Q4BjTDMy9SPl0JTG53sW10XMy9K1rQSA1GRi6MeNqY2QaQq0eHFG6ApCbsXRVWU6h8vx
         yA4luuR9GOb7TyOxcQ54Klu6tOP/nUAk3fneY=
X-Received: by 2002:a05:620a:1786:b0:94a:d45a:4fa4 with SMTP id af79cd13be357-94ad45a6014mr515030685a.75.1796926631590;
        Thu, 10 Dec 2026 10:17:11 -0800 (PST)
X-Received: by 2002:a05:620a:1786:b0:94a:d45a:4fa4 with SMTP id af79cd13be357-94ad45a6014mr515023585a.75.1796926630950;
        Thu, 10 Dec 2026 10:17:10 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4bfe72csm21995985a.16.2026.12.10.10.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:17:09 -0800 (PST)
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
Subject: [PATCH net-next v3 0/2] net: bcmgenet: Support for NETIF_F_RXFCS
Date: Thu, 10 Dec 2026 10:16:55 -0800
Message-ID: <20261210181657.923745-1-florian.fainelli@broadcom.com>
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

 .../net/ethernet/broadcom/genet/bcmgenet.c    | 56 ++++++++++++++++---
 .../net/ethernet/broadcom/genet/bcmgenet.h    |  3 -
 .../ethernet/broadcom/genet/bcmgenet_wol.c    |  7 +--
 3 files changed, 51 insertions(+), 15 deletions(-)

-- 
2.56.1

