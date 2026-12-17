Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470304;
	b=joBU+/CH+niMki+bfXTgbBnHb5//ZQwLa8kvoQuj+bzmG5/VzipNwU+WtudANUjKWX9e
	 NTAz4tryoBI6q2+0VdRDCfd7KLiML/J69RKWeGRCpOzUHkPzJ5WbQ6Xlrm+Nt5Tx2OPSu
	 aes4PtA5fDPUMBTIug3w8ooRY72KoqxHgqD64GjcbvLl4fzJroogh4/+E10ddYApNQxWA
	 YMK5NaesMI/DOdEbPl1awWjpqEHh8JzO2IbqT/JMnY39dIf+KT9PByR3QyKUHs2oJ+Ewt
	 JTxS5eYl1miR1GcT3ckJwhPqiWvDPHgdPcGFHwBqStDlAeJRcmQPsoDgUSVeUUDz3Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470304;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=puQrKb1u9piF2RyocWgA4LsEVMbF75m1F4zWyKZ6Hi8=;
	b=iyVsIBClrV0YZsjRjX32mcJby3dwiiWRjRqmWd7L5rOKdDAGfoxTsFSJ5cmAWc8GlBNM
	 rUS4ehYgqvAE0eVA2eG3BCUz5tRIc1F/ny+Milo9Dn6qGueJy2f/c270PehhQJoiZ2ckD
	 gLnGV2OTSqsukRokdRQO3+9FJ7tKtg0e41Bzdykw9bPbUljBvF3FEjIK5ti/B8s/y43EM
	 xR/MYLt19H5I9CxVPOGP++r+zSmm3nsOxN8FLOfBT/ocBMIVI5ATl05D9RUyVIwPRJjRo
	 AAmsIUB5m3yUaUzf1btGwhhlO2Al4PgQCbotbHGzOla+rAM6FBEb7v3a5IY58Kv2syQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LIspfX3L;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D019606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D019606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LIspfX3L
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so57816a12.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:18:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470303; x=1798075103;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=puQrKb1u9piF2RyocWgA4LsEVMbF75m1F4zWyKZ6Hi8=;
        b=Hr2CMQeRMn7cMSF2sIrIfrzKNQ/MpdDjobEix7s9OSpirwDFCllnChi/nhqfLu8eYt
         vk/yiiSA5xVYiEtmqMJ/sUeRDV4iuG2CNyPAqT7MXF3enzQV2z/KPbT1NHBv+ILN7Mhj
         YhwiQ7zF0a6AjY+SD1tZ86B8Z8hPOZw02zjaWcdr5mqG34ZgGisQSOOsDqhJ4OO72jy1
         M4kRxdwkZuP8VOw4xY7gnOqddJ8yIR3Qz3JnxE9XHPNF/Z7jQyOxZY/KxNxGr6zP+pHO
         Uxo8glPLheGH/t8A99CbhOLzQiuZivkzUTYkZPnvPd9ISEwQbwpa/9o2L813o9Z/VWem
         evpA==
X-Forwarded-Encrypted: i=1; AL+hErFBiKzSEwd47FxA8tvwgTqlEG3xXNt7iKe08Hemrs1p7tftcYEIIqVKYmNifwZqYQ8/lp5peGE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEY9ZoEkevbyKBEsavA9JC3Ae46oo6+Xbha5mjEI4iNmw8Rx3az
	s7DhvtqJgG5G73mgwRtaG1gkZk93tXEepv6RCpilM58mI5qULEK6vTE9ybv3XY3tag0USaDEVuG
	lsWjGeAWia8aEgZvUyJFSE3MFWJn2+/TtinQ1CwLEyavlonBJKlpupo6us5Lek+T4sXDTaRbmOH
	8rInaJa4FEp1bpvwpBsU2HDbyHgqxRSHleX2MEzaTwhYb7YOVAH2t7QjyzlN8axjpeB2DemfqHR
	t+Cz52RBYBH8Tfh
X-Gm-Gg: AZFdTZdzh96mksT2AD7rfSehZrLvFAYc2GKmnCT3RTzdZHukGT4vjy4eQ3HxkhODoa0
	IPe448bdP5PMfNiJLgMdPbTCGewA+xsTJb4iWvQoUuQYQw/qJHibZPRG2c+jfO3GY+k9yyxSi2I
	Mhk4P3pAIXl7RnRJtviQJuCqslgboQ+dBNwuV3I5znv/9B4Ra7B/HTPMAOHMQag/vaUbupcRJzJ
	CW4DtMEpav97Klw//KSVrf2Z/6gsMEE50EvGP1Hib6wYUnSmcLvdhYQ0qQwjwRIQK/q/KJVqGs2
	H+UuDn4BcCSTY3Ghk7ZHHdCgxSLnUCsaAStYcKXSN1QLl9WAeuLhgkeOkzelWt9z/Q8N9s11hxp
	0ihSoJ4VSXLgBRxX5MTQ3U/WLOe148FyBb1DLxltAo2A7DXeZa6ObggfPziEbcv9gDm8UiTP19O
	9LTMWo7hZT2ZXWSGv2VCdba7nr0cllH+Q4R6FAb8QlAM6jM1vn
X-Received: by 2002:a17:90b:1fc8:b0:3b4:e3e:647 with SMTP id 98e67ed59e1d1-3b96f52d54emr120532a91.0.1797470302727;
        Wed, 16 Dec 2026 17:18:22 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b934ba364bsm2813118a91.6.2026.12.16.17.18.22
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:18:22 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536720195ebso5500241cf.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797470301; x=1798075101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=puQrKb1u9piF2RyocWgA4LsEVMbF75m1F4zWyKZ6Hi8=;
        b=LIspfX3LRle/NAGXpmurGIWMD3HfCMmdGNJdKDpQJIRLCttab5c0ygNwTo47By37gM
         lCAOW/ABDuSu9Bz6pd3QLoCRlIduWQgUZUBlF5iv+5LJwpJ1kdmuMYlBJIGAnON6Oxpx
         07Ni4PRLVj/cGMNT/GsH6sj3h2AkNOKxliMCY=
X-Forwarded-Encrypted: i=1; AL+hErEjX6Cdp5kPHj2fVDMr4r+00/ZXw/KGLjWTeg190FECruCaP1FiTEZJjCbJFMqfwWkcvwUju3Y=@vger.kernel.org
X-Received: by 2002:ac8:5dd4:0:b0:55f:2515:4a48 with SMTP id d75a77b69052e-56050ae52eemr1090181cf.63.1797470301077;
        Wed, 16 Dec 2026 17:18:21 -0800 (PST)
X-Received: by 2002:ac8:5dd4:0:b0:55f:2515:4a48 with SMTP id d75a77b69052e-56050ae52eemr1089761cf.63.1797470300455;
        Wed, 16 Dec 2026 17:18:20 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd8a8dsm33078501cf.2.2026.12.16.17.18.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:18:20 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: stable@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	netdev@vger.kernel.org (open list:NETWORKING [GENERAL])
Subject: [PATCH stable 6.12 0/3] tcp: fix __reqsk_free link failure with CONFIG_INET=n
Date: Wed, 16 Dec 2026 17:18:14 -0800
Message-ID: <20261217011817.3157695-1-florian.fainelli@broadcom.com>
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

Please apply these three backports to 6.12.y.

Commit b6e268224cff ("tcp: move __reqsk_free() out of line") moved
__reqsk_free() into the IPv4 stack in 6.12.121. With CONFIG_NET=y
and CONFIG_INET=n, reqsk_fastopen_remove() still calls it through
reqsk_put(), so vmlinux fails to link.

6.12.123-rc1 already includes the reqsk_queue_alloc() move. Patch 1
removes a stale comment so patch 2 applies cleanly. Patch 2 moves
reqsk_fastopen_remove() under CONFIG_INET and patch 3 removes the
now empty net/core/request_sock.c.

With these patches, the failing UML configuration linked and KUnit
reported 360 passes, 43 skips and no failures.

Eric Dumazet (2):
  tcp: move reqsk_fastopen_remove to net/ipv4/tcp_fastopen.c
  net: get rid of net/core/request_sock.c

Kuniyuki Iwashima (1):
  tcp: Remove stale locking comment for TFO.

 net/core/Makefile       |   2 +-
 net/core/request_sock.c | 105 ----------------------------------------
 net/ipv4/tcp_fastopen.c |  86 ++++++++++++++++++++++++++++++++
 3 files changed, 87 insertions(+), 106 deletions(-)
 delete mode 100644 net/core/request_sock.c


base-commit: 8b07409ae2fc334d1930d5c50e72176882a8865a
-- 
2.56.1

