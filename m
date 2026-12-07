Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666441;
	b=IgLHfL2F57VfCeG6NkQSoFY8XX0UPiWNxDNC7W8O20VY4Ed2zoyIgeQitnhUsIuG2cIr
	 +kq5pA2n6XBXSiTLBwCC10G/lO6AwIaJDyOjoSeOCSvWr/8UJEyQh1HaWGKt46QQQIQ9J
	 R4kbQ7xHJULtSbMoxXH1kWQQEnhHsDXKUH15hLcQNLYzMEzqRqhoU00JFtEMg1gUsuSHf
	 4PI+sXwJ2TlCBXTC7UBIqy4D+4SBJk3zeJgZK59qF6Nhufdh4QTrjsqBtaiai0V1uGcjl
	 IS53a/Kkh3bJIbippK7QeCklNfc8/+GYdFbLLz8mDmZYRz2ctwGoJVLGYEc0VMO/7ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666441;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=FKMNMN5rdvidbrY4SXtR7sAuIBBYFYKVUVDdI1YTfpM=;
	b=L8x/5uVEYDxR73Xn8w9l8xB05sVxp2BnfkraC691i1mh34F/QgqTYIdRHgSEyPMkb78+
	 1gR20IFOdpvIW3eOTbJk+NsxQWjT3lX2IOeymfmFxS3QwFDUIU9f05cKxU/6eFUMtSp3D
	 XPsTAFHz6PyzO0meyUj8EROY0cWcJF9k1vzghvwY0OzYwoT/E2HqEEjmzoGnmmUG9hgIc
	 iSc3QwnBXciUUMkmzVnwD2VdZGqLgKYRoY+DKeUbkyaJaGqbp8lnebWLsEti6H74gjZG0
	 2e635fJ9rWYCyB5FK8d7k6oMdoQGnlQa0NqvOONcUEPTampVj3OFYGXpFqJGwehJPWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=X95bjr39;
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E18B606A33F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 18:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E18B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=X95bjr39
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f03920c477so32046435ad.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 10:00:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666437; x=1797271237;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FKMNMN5rdvidbrY4SXtR7sAuIBBYFYKVUVDdI1YTfpM=;
        b=uHLiwzkswEvJgN7lRYP37rSrHrmyeyxyQTKCpPlGPJIWXw4K71iSZUF/rzlKz0Zl9r
         cKK+LovgYb85ZpJ1MfudZkhUSva9VejKnBCSeQAhbT1BEpKvbD0uTZKIr5GW6YsYfbRQ
         z3bqWIcLbI5739hnoJrWnQt+9FKIZX/n6KypWCIfsSAZN+pS9/lb+4lnkfQO20pkT7fh
         cl3uV8cRgDvpKwc/W51mrahbpe1Q7a9ZACMw9GP7WoMIhIjK2sV16X5rBv+/KBUjx+TY
         vqQgn0x3SN/D7zgPQjYDDitffY0+ukeKzai77qQXzYjKIzQAKxsbqfBhYPvd5Wld5Ez+
         LI+A==
X-Gm-Message-State: AB4q+uHbR3Pr1IM/nqLXzEJPIz3v8dpqCbB947m+EvVQWBtgx7YJeXQC
	Gh+0XeHCgD+0yoBr52LA9wELMTPN6f3gftIeWdtG4uNT+0wSn3eAb/O2SxVwDnPXx+rjchOANrO
	Dzmwy00VZLdOIv55xvzTnXTrTFiuTidSgzgCeb8kInLYOuko1hFkk3Jjsh4emHfnvsg/agB610V
	9E6+FBgWqnxEvuDUmUjAhd7YYCKk4ou0TpLC6opwtos4JLf9tCmou0aR+rY2fXjkpdOTvFT/Jfj
	34Cb6OmVbvFM68E
X-Gm-Gg: AZFdTZcPhkxJD5xStWmNu3ccnl2blxMUbkzPuHw0bLRz2J9mKmYB2ifZDARX2fwDA/I
	/ydaV3nG9mXhsPsGgz6esvxDKzweRKYLGI3vf0v2ylXzXjrh8XYI2p6jjGRjPHd9VY2DdRvhj4+
	iOTtuN7AuFipT9sfw6s1bpa7J64SJ6g+5koNHePLL6MEV3jZZdluNskhHSFF9hlVjxivxR0ubc9
	6jm4sNizBdp9CYbNulTsRXahcdN1EzVPrM5btptkpcpbrK4N9jGtkNu6VIOjllXMJH+0KnDEu94
	ebmrpYEyzy4d4NT+8nXf1s/jVfXxcMA4p+m9HS5Px8GkIpoZzsG7Qyci4BtQGe/x1M5x+lLvB4t
	R2awqBp3fQAYKwGw/KV+aCGXJvp73PnbJwSgYYvUxhNEtAh0tqzwRFqA2ptmSQ/DDTWaRLKSCxY
	mN7PyjzbeNx4UP+hhFMsAEJydxpg==
X-Received: by 2002:a17:90b:1652:b0:3ac:9e76:aa97 with SMTP id 98e67ed59e1d1-3b5e05531d2mr10629257a91.6.1796666436337;
        Mon, 07 Dec 2026 10:00:36 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bcd7247sm69489a91.5.2026.12.07.10.00.35
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:00:36 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e386028a0bso201241b3a.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 10:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796666435; x=1797271235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FKMNMN5rdvidbrY4SXtR7sAuIBBYFYKVUVDdI1YTfpM=;
        b=X95bjr39pWIYQBB8NMhLkBYTol7Nc3qdRlqD5hfTBS1jpGbe0fRNlINIrT3/Hz0m2n
         Flf1pkyF5ekfmZe+8pbhY2PtQNuqKkE7ccSfgNUzMmMxAkVAOoBvhPPowBkjATVth3Fd
         dkMzkScJ5q2xQ3lLio3Vu3u4i5T3Z0dTEmUYE=
X-Received: by 2002:a05:6a00:2f0e:b0:8e0:5374:19a8 with SMTP id d2e1a72fcca58-8e053741ca3mr4769790b3a.9.1796666434697;
        Mon, 07 Dec 2026 10:00:34 -0800 (PST)
X-Received: by 2002:a05:6a00:2f0e:b0:8e0:5374:19a8 with SMTP id d2e1a72fcca58-8e053741ca3mr4769748b3a.9.1796666433992;
        Mon, 07 Dec 2026 10:00:33 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1397c685sm6457512b3a.55.2026.12.07.10.00.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:00:33 -0800 (PST)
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
Subject: [PATCH net-next v2 0/2] net: bcmgenet: Support for NETIF_F_RXFCS
Date: Mon,  7 Dec 2026 10:00:00 -0800
Message-ID: <20261207180003.1342136-1-florian.fainelli@broadcom.com>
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

