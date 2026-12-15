Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293924;
	b=qdo/cNIaldQWkEUa7U1sXmxXg7rnePTFxbmwbOpogdwsiEvEm71AHznr4gimLjQE2JQy
	 5uaNc+4T6LCosKZndLVlRB4LwysHyy0E5xb1BYajBm888TFAabHvs+r5bVz/o6OwlD22s
	 VoxtoOTf8OoXgOajtZP+XSEELuEhojgoG+1Pl5TfGqalYnfGkdNmoW5F+0QJhabddjs6k
	 UPOy8VvqgitzParyox8gF/lxWuRnvxbK9yTjFyBElQC8cphsXg8guDm07/E9ESCZCkCfp
	 w14/UfoF6e882pf+Yituy4ws6Gz2QSMzOBNk0S7U3SDGfwj80q8tIIIA8sZVS0To0tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293924;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=HAkIsQ/DUTjzO1Macxq33TQMhdBuj4eHaPokHUfQ5y8=;
	b=zF6M4NllSWHU8Gzk7428GIr41GjCDN6BUcCp8CGeASum//uAXh0mDS7Qef76PABVA5+I
	 Aa7gxwSXYaN28jpimlt1gyKIlbeOzihURZXCF8RYb74hM51UF4DsT55n8YrzhYY6lir0l
	 EWHGgzzZ/CKvqIijnLCjmPJbvSDwmxcBp+i33seIJu1m7yb4ySfAfPSzFppzNmv7blelW
	 eQTqeZKmgJ5Ve+93USEmtfaZvOkOWU+OcpqJ/P1wIE6bktHzI1K/jH8KwYkXK5kLomEx1
	 bXOIpGRbxFwPq/+wlUqsTKPWHS9gdeXR34a35vq/L5/YHK0rTlDxeX5NXxXZ3gYuoUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AeK2h5w1;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904A0606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 904A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AeK2h5w1
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f01f296937so1305495ad.3
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:18:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797293923; x=1797898723;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HAkIsQ/DUTjzO1Macxq33TQMhdBuj4eHaPokHUfQ5y8=;
        b=B4tMKfS0ytX4mejsR5a/UPLycYyHs+MpgiCFWVp35KT9yepA2j8WidQb+W6w5ytFf1
         wuFLuNDtEX/Fv/xba77pUH050I+ZR9a1nZvJo/dyFcr+QodL05E4tDCq0TJ0lrT4kXTg
         mBwwuOSIBLjLm0EApIfdJBBSHfj3MGd9MbpWc+Vs5nwvvkb4cndTLxV03J79urKD0kYa
         WyHfRAOnfH7g++OkBtX6erYKp+Ot3uvzWgFv3egb4/EvGffvJtJMuXv/g/7iW6kwN+am
         beUsTZU5IUa79hVPkh5z8uITV577cX4AC/9lBO2+ihVu3itpOlNkLRyL7+kruNsRru7Y
         WHEw==
X-Gm-Message-State: AB4q+uH6hRclWv4a704w0NMl+/n2SRZCSD51gs8T8ENtDs2EPkES8N3B
	G6PxPSie7yVgZmOMuys1g32DEFvi2fPYQLWher2Ju7TX6zh5zqj1BMt8l3B5sZQCaTdW/o7lKs1
	/g1mXNLZLQP2o675SvNSfMj1x+Z0LptdQYwO2ekL6CvQSG7zhWHX2INqTlBf4e4wobxmzLPqXx5
	vD2oluT3OWV6rUZkyUtySkwgnLNZL4I1tq1jst44MnnSDdZrgi/icmDB+ssVG837/d4hFotRbjM
	EQAPNuJTs+6wkCO
X-Gm-Gg: AZFdTZf7vsQiiagqEPp6Ke+L2ARDsOCvUs3iET5o8+cCCJ2Frwf07rGwR9y04SJS2o/
	1fQB1fQ9Y2WtmwhipT9/pjMDfmMAvwWmLNyUtSaOvwWnUczZLDBXscXSXJC+OStBG9n7B52fOPW
	slERPBuQI0sMteJNzTw+uEpHbpWf6K/JI0C31av56UwaXEo02IKgw/vAgdU2VEedWE5T9zi8gMi
	hPbhkHX7oFpj7sBRtmwvdSf/9OCoBv3P6jLwb2WWimjdrJTr1HxmpFtFZqcN5syXArK2eDdvtWf
	l31YtgJPMIq7KepAWb8zVP6kOfmar1MjQRnwzdp9ygOZ7YOB6U0sQ1glIlgcqN2kuy0BQRlzSyb
	bCqOkK5UGKl83nQHN1xFnvFD+aiNdqCOKcX3bKXm5lEyEoEzGUNWBSULQ3eeNfKv9k3hS4nbZ1X
	uR5YmcrBD7dnfHQzNTkS+l7sf0WtojH8yeG7ZQWA==
X-Received: by 2002:a17:90b:28c4:b0:3b3:b5b8:1f43 with SMTP id 98e67ed59e1d1-3b9313751b5mr538194a91.62.1797293922628;
        Mon, 14 Dec 2026 16:18:42 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bc437c35sm3012825a91.4.2026.12.14.16.18.41
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 16:18:42 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso160464eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797293920; x=1797898720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HAkIsQ/DUTjzO1Macxq33TQMhdBuj4eHaPokHUfQ5y8=;
        b=AeK2h5w1l2DHk/La6/8RJfKt5ryspqTV7lZ17fCVwW05kV/ud1JcyLn88cT+bUGus5
         MJdjiNHAw+ruO6oNvLzauyNgQLlDf+uPfbNFSsMQLjnsaCd+lqyZOa6c0+EhSGqU/+77
         5cOBZj70BM3lQrFYeAJKowj9ruJTZ0xDJtzsI=
X-Received: by 2002:a05:7300:d09:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-38a40ba4a28mr507652eec.27.1797293919603;
        Mon, 14 Dec 2026 16:18:39 -0800 (PST)
X-Received: by 2002:a05:7300:d09:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-38a40ba4a28mr507596eec.27.1797293918768;
        Mon, 14 Dec 2026 16:18:38 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a34425sm702769eec.18.2026.12.14.16.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:18:38 -0800 (PST)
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
Subject: [PATCH net-next v5 0/2] net: bcmgenet: Support for NETIF_F_RXFCS
Date: Mon, 14 Dec 2026 16:18:33 -0800
Message-ID: <20261215001835.3649787-1-florian.fainelli@broadcom.com>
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

Changes in v5:
- Patch 1: uncahnged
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

