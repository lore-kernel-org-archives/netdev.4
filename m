Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361070;
	b=q2IxBIaAsD1mo8PrckFLjCocRbZk7Bg5a6TD0ZOMo0V6J+/ogRU8/Vg+l1Yql4DK+hav
	 +61J2GKFaqgC15kFEJ8QYSKdpn3x7v40dRa7oI++UP7fsw+MrERqj65JQqVz6lqBh2KKy
	 jMx3xHa+jvhuCV/b5S9dRrId6les0ZTlCtiFpBk8aqqH7K19poIdehRRr27CU8YITw2xq
	 mOOfpubGDv6y6hoQK11rEGD4k2GUZdXeRVfR/+3DoVqcMccSBPKkRfKruLtMzqh9zMiZ0
	 qkRFhdJN8xapzUzdQvfHefRr80zZq0XnogQh3DvopSZx1Jg9mkMblMn9Ghswk9Jysiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361070;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=fQB+jnd8dtMiUwk7BQQgHQZrXTPRb0VSOs1CcvQF1hY=;
	b=HAYE5OSuLNwFg1K6P0vqTaJJ36aXJQx742HOsE2cSkJwxHnfo50Oex/N8/STtqFt586Q
	 d/lER7O1q3kK4RLP7dssRZiqXDQn5ngVjTT/4Ih8N3eY0Ji/OBR28tIHzwRUq1SCAtSe3
	 0KG6RCcCVfwNf1WtiW1xfNHJVleDK+/bm801ZsOsNQKlW3hP7xF11gEEqwFyvPxdFsBcQ
	 h0gbGboPt5rtIRRMoSq2tU91xF1xnriCzGd2YGeWKEGyl3DrbGGgcvN+/vXUUUzcft0QN
	 JW8IBhj4IkVC7TYJbsR/T8vdJxfK1w1f901ifcB+iHtG8zX/yJcUTBKns2FR6iyyAgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Ecqd6x7Q;
	arc=none smtp.remote-ip=209.85.217.100
Received: from mail-vs1-f100.google.com (mail-vs1-f100.google.com [209.85.217.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C7D606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 18:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C7D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Ecqd6x7Q
Received: by mail-vs1-f100.google.com with SMTP id ada2fe7eead31-7cc013095d4so371818137.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:57:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361069; x=1797965869;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fQB+jnd8dtMiUwk7BQQgHQZrXTPRb0VSOs1CcvQF1hY=;
        b=bHSAs0N90zlnNkyFgN+2k7fNPRASqgRKGI5SySdK+khR9DXT+IeCf/4CVQDlRQrRLx
         UGGedwqhsJMpReLOlL1SOKqVPCVx+/Pxr5qwcxyMAuHrpUC/t9svqHM+5UOZeLsce3px
         i7aTg8MNnkj8I8HISsRMKiYud7kjOJakavMAYatH/iMhPITe3Er1NZA+7QXJVJTTyAFY
         sRG7Mp1PArs+TI5wFT04BzayWKuV0IEW2IECQFkyvxe4pYXK+UevZwuyAeX/59ykR0wx
         l5QVQOVPkD6wwTuk32NG3DSXVKsjMj5BS9ROy6ksNx++20IslMsNEsvVG104zXnCLJDa
         2mdw==
X-Gm-Message-State: AB4q+uGMJdoMzktidA78tNBeCGfK8XLLAi4GJCP5HMQS1qt5M/5a0owZ
	F2Bncj9Y6nLttlGSkI0Hm18JU8iApQRR9i/sdC91xe3KgWHXgbDFOxm1ExHmXqcY6iUqFUwMJo+
	BL0umPJIijC0Qm7PF4CnI6sFGX/dEYTRfXMqn343BwYrDuIw+lMuLdSVZSsTeyy30v9QEMA3BzR
	jO941+H0t2xLtH8dztVfTHv6syMFEMTGIu5uBG2dIZMvaBDhJ/+/OhVcz3WMHgMKK/FzN/GY4Am
	O21RwvCHjS1ut8C
X-Gm-Gg: AZFdTZcPfwQtPZx8xKPvDP0d9Jh9fOW/Ym/Z3UixNRuTlm217fgkOiejh9UV5eXV8CM
	kAUd0363A2y14dz46hLVtYTw1tLePlAXjVKGR5U6N7H+q4gGEmNwfRBMYiOMaQPWtnIZWgNmQQV
	Laa7pm/ZFJmjyUyTPNznyR/IzpkfuFcXIaCoLKoJAJuQXLoxD1TO5sTdTL2d3JxIDIb8llxolem
	+GvNOYlKSKNdvUYzQT18inHLaMyDKapKC/rtzEVBvjDoUfgEXtln7SXCi8QtCVUJv5NK7Mq7OHx
	36pY0dF8YFHkwq34RwO2K4FWReSgphAOZrdbKrjSsUSnSfyTUR47etR4FfzijStYopBlHT5CR3J
	A9/nOyV0NJWTNoNEZSI82KTppiu9IhuNZmoOQG1CijPzMXwGKhXMXD48V/WbR+oaTY0uvEm4sx9
	DLlz/3ZiJiZd1EG1REnl8GgxhJiF33bkYQXI6P4EnGelAPJzoGrak=
X-Received: by 2002:a67:e70d:0:b0:7db:32a8:63bc with SMTP id ada2fe7eead31-7dbcfe53452mr323302137.3.1797361068529;
        Tue, 15 Dec 2026 10:57:48 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-9a170042a78sm147407241.19.2026.12.15.10.57.48
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 10:57:48 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38355b03cb8so1122267eec.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797361067; x=1797965867; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fQB+jnd8dtMiUwk7BQQgHQZrXTPRb0VSOs1CcvQF1hY=;
        b=Ecqd6x7QA17HzBELiveVfzRsQRsz24R7Iz4OJFAcRqkwyQQG/LkZcI6m+9kSGrhLOQ
         Smv0yusN2qQ62ZtFbL1W5ueuJiJlxI30Mm5PwKw9sgsonOGSGWhVInaMuTEsn/WBQp03
         IPWwpouMlGVwQjV/klAPCrMtElVHEEYVoVTLw=
X-Received: by 2002:a05:7300:7488:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a5437ae9bmr293045eec.30.1797361067200;
        Tue, 15 Dec 2026 10:57:47 -0800 (PST)
X-Received: by 2002:a05:7300:7488:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a5437ae9bmr292989eec.30.1797361066301;
        Tue, 15 Dec 2026 10:57:46 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a9308esm5975826eec.28.2026.12.15.10.57.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:57:45 -0800 (PST)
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
Subject: [PATCH net-next v6 0/2] net: bcmgenet: Support for NETIF_F_RXFCS
Date: Tue, 15 Dec 2026 10:57:41 -0800
Message-ID: <20261215185743.1166547-1-florian.fainelli@broadcom.com>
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

Changes in v6:
- Rebased on top of the merged MTU series, which reworked
  bcmgenet_desc_rx()
- Patch 1: added back Nicolai's Reviewed-by tag
- Patch 2:
  - do not program RBUF_SKIP_FCS in init_umac(), both of its callers
    call bcmgenet_set_features() right after it (Nicolai)
  - added Nicolai's Reviewed-by tag

Changes in v5:
- Patch 1: unchanged
- Patch 2: dropped stray Change-Id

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

v2: https://lore.kernel.org/all/20261207180003.1342136-1-florian.fainelli@broadcom.com/
v1: https://lore.kernel.org/all/20261204230048.3554713-1-florian.fainelli@broadcom.com/

Florian Fainelli (2):
  net: bcmgenet: keep FCS forwarding when exiting Wake-on-LAN
  net: bcmgenet: add support for NETIF_F_RXFCS

 .../net/ethernet/broadcom/genet/bcmgenet.c    | 70 ++++++++++++++-----
 .../net/ethernet/broadcom/genet/bcmgenet.h    |  3 -
 .../ethernet/broadcom/genet/bcmgenet_wol.c    |  7 +-
 3 files changed, 55 insertions(+), 25 deletions(-)

-- 
2.56.1

