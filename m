Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131226;
	b=Tyw+dzuC+ok1Ow21gw/kierWPvD6IJW+54Bz5Hqbs0CKG2Wzvqgj2KtYcDrww32rJ/b3
	 XkYpsO/6vZNGuxE2f0fkCUVvt0hBrsxzhnl87Xe97xEG4ChMK3yzQrFCbYT1Hp8HOWGUI
	 5zXOE6eQOjOzQPB8DdSjTBGUqbfJGUoTTvKvaxUi0p+sJHGD4x4eqaPQKjklYaf5nj8Pg
	 IqGXlcGXqfBli1AkTu40jATtc0jy1srVgOzHABUtN7wiGd4dnoi6KDCLnKbEX+XmxemJ+
	 Uj0Ot3X9NkTHmfguuaF84H0yY8wArYklS/yo1HbnpBmdjSSUK4/PYzU1b0oBLLeWZuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131226;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=JQCCnSsJ8ozjNbU92aOKTZJBgPyPMUy4PjHMVJZZ47k=;
	b=K5DoWgTIH14KMXtNqHt9U7m7nDoza3qe1/agEO8PYPI7jSaobSuqAQyzLBN5oCybpRfg
	 3X0Fh97UHd8OwZ2xAyDXQMNxg3NQT/EiaY+9gyq3BvSGP7/6p6FOA6LPfeGOq8KRqK2gC
	 v3hXAdJ7n4dTd/POUFKCB8rwcRP/Cn1qsPs7MSoh5/baHE8Rt9KFtKuGjOO6uvRbA2r9j
	 89JA3WI0Z8qSucku+rrCpND/j99p6/rc7soeCTuN8QvLwk9GDq4ocF0S6r6BBvNoEGtDn
	 WS2Yk12MC7gn8CcKg7wNTkkj8gWuxas9oTbB64GlGyo024k6cqU4M/lmC2XpXSp4x0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UXh1WDY1;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73567606A327
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 13:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73567606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UXh1WDY1
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso8237272a91.2
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 05:20:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131226; x=1796736026;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JQCCnSsJ8ozjNbU92aOKTZJBgPyPMUy4PjHMVJZZ47k=;
        b=IL7n6IgV7DDyJE3bYwWHPjoWatJ9AF0Kp0rW0Igi3wsuien8WGBcFOx4VuAH+9Oebg
         aoP9k6tfYK4URGteioTDXbgFIYQe0qSxcmmOpKjifbWX9HTkAcuN1VvnJe7Kibl/Ypv0
         pMJ/i073AkJsG1Av/5SvUEY+YJaRf4/9RMGXinZ++UFG0dLjuG4uZk831fOE3p6kX/AQ
         aExHjE9tDfJ0Q1i4gKKZ09UKUQBSIY6jl/TcnKBAYAZRMsYemog/N91epKvma7zEm+dT
         3oCKa9sOP/MS1J9kJyimz56geRjzUjycinMgQPdt4kjMWVowBfU1RAGKbnlKXTjodf/M
         nv8A==
X-Gm-Message-State: APuU4Z9MdVjb4b/iz0xb1dYLbdwZVSS8U4qGG8uVnUpzt53W7eUGFpVl
	kBgDdb4MoDyLEDc+sjtRSmPgJ50RqhfPapP5P6JtCOsW/vi+w1uORzElaVmrtycnKgRuVPpxHvu
	rXAorShA6jLapYO3QVFNQVh7a+7LcZMfgYKcnh8ScEFTvN/Eix7AgtN5SMXsSE6kx6JqsbUKcKr
	wgarZDjroNIVn8wXhz0vS3BD7q7JcQOb6tO9DcJ9NpS6Jd8WZbspj2DGiMFMf+imN+q6ACtULMG
	ewB9l72Sg==
X-Gm-Gg: AZFdTZeiKSC+qzvH20oRvIvgRjjNekuyKJ0J9nm2Ggj/CsFJnsJ7uSsRnfFW8DfEp1N
	0vbUBWYj6m0jjXWMHcl8PLFjK2bQU71SHQFfmQ5ead/4i8UXrrmwP3WJ6UhYCYkHx9W5NlbBQVv
	8Tqk+MCc9SXSYC4dm88nUe/1ijkhwDkjrzXP503OAuL6eNQiMNjmzExHnZMjkL1rPjKclOPbLd3
	FFt4jmjrC07YF/6LUXY0Oljo3OHVIp+OODYqWjR5MlLi32il96fw3bc0ly44mBzp1Yg4iW1O7uQ
	xapn45QCAVhBkeh+Q0p3x67lWyzi18wkEesI47zZhoeU+IYPVQ+c+igg5/2wNE5jPWKtafKcktm
	IjmpuYmuq+5+DeisW+hl51FUYVvWt9taNrs51QrfVFBz6/XF5/UHDQjJ75lVFYKQyFzZOTj/6T7
	DbYGMCPnH5fGUkpeSO7KxvHGgj/jtV+/geV8+c
X-Received: by 2002:a17:90b:4a47:b0:3a8:9d0d:ca50 with SMTP id 98e67ed59e1d1-3b41c8fe84amr39541618a91.10.1796131225319;
        Tue, 01 Dec 2026 05:20:25 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b58e943653sm2661624a91.7.2026.12.01.05.20.24
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:20:25 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b4d09fefd7so104804877b3.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 05:20:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796131224; x=1796736024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JQCCnSsJ8ozjNbU92aOKTZJBgPyPMUy4PjHMVJZZ47k=;
        b=UXh1WDY1myJA1puowsUTyUP+smkNcR/02g5L+AuOkQ/VBqLnroEB9xXdtmpxL1IiH9
         9uUnzbiTiWmNyD6CuRKxN2YaNy5Cpym8vRjW7mCViW3kDcMIC4/6z4lFfuXXFPWoco2G
         cgtgTEh2tleA5xIV5o581WH+hFTTzEwQFpmcs=
X-Received: by 2002:a05:690c:31e:b0:8b4:cd7c:fac9 with SMTP id 00721157ae682-8b5204f112fmr154295387b3.54.1796131223700;
        Tue, 01 Dec 2026 05:20:23 -0800 (PST)
X-Received: by 2002:a05:690c:31e:b0:8b4:cd7c:fac9 with SMTP id 00721157ae682-8b5204f112fmr154295247b3.54.1796131223063;
        Tue, 01 Dec 2026 05:20:23 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5203325adsm143419527b3.37.2026.12.01.05.20.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:20:22 -0800 (PST)
From: Vikas Gupta <vikas.gupta@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bhargava.marreddy@broadcom.com,
	rahul-rg.gupta@broadcom.com,
	vsrama-krishna.nemani@broadcom.com,
	rajashekar.hudumula@broadcom.com,
	dharmender.garg@broadcom.com,
	ajit.khaparde@broadcom.com,
	Vikas Gupta <vikas.gupta@broadcom.com>
Subject: [PATCH net-next v12 00/10] add features to bnge
Date: Tue,  1 Dec 2026 18:50:01 +0530
Message-ID: <20261201132011.2705569-1-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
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

Hi,

This series adds ntuple filter, RSS context, and flow steering
support to bnge driver.
Patch 1 is a pure refactor (no functional change) that relocates the
filter and VNIC related code into the appropriate files. Patch 7 drops
the refcount usage from L2 filters, also with no functional change.
The subsequent patches then add the ethtool commands for configuring 
ntuple flows and RSS contexts.

Thanks,
Vikas

v11-v12:
    - Addressed valid comments from Sashiko
      https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130055736.2306367-1-vikas.gupta%40broadcom.com
      The fix is in patch 10. The other medium/low findings in the
      remaining patches need no changes from v11.

v10-v11:
    - Addressed valid comments from Sashiko
      https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261125115434.2080590-1-vikas.gupta%40broadcom.com
      The fix is in patch 10. The other medium/low findings in the
      remaining patches need no changes from v10.

v9-v10:
    - Addressed valid comments from Sashiko
      https://sashiko.dev/#/patchset/20261123100746.1975030-1-vikas.gupta%40broadcom.com
      https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261123100746.1975030-1-vikas.gupta%40broadcom.com

v8-v9:
    - Addressed valid comments from Sashiko
      https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261116140653.1685797-1-vikas.gupta%40broadcom.com
      https://sashiko.dev/#/patchset/20261116140653.1685797-1-vikas.gupta%40broadcom.com

v7-v8:
    - Addressed valid comments from Sashiko
      https://sashiko.dev/#/patchset/20261114074742.1484603-1-vikas.gupta%40broadcom.com	

v6-v7:
    - Addressed valid comments from Sashiko
      https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261106093524.838341-1-vikas.gupta%40broadcom.com
      https://sashiko.dev/#/patchset/20261106093524.838341-1-vikas.gupta%40broadcom.com

v5->v6:
    - Addressed comments from Sashiko
      https://sashiko.dev/#/patchset/20261103123651.442893-1-vikas.gupta%40broadcom.com
    - Fix inline keyword use in C file.

v4->v5:
    - Addressed comments from Sashiko
      https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260928061307.1172344-1-vikas.gupta%40broadcom.com

v3->v4:
    - Addressed comments from Sashiko
      https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260917064548.773334-1-vikas.gupta%40broadcom.com
      https://sashiko.dev/#/patchset/20260917064548.773334-1-vikas.gupta%40broadcom.com
    - The patch count drops to 10 now that the HSI patches have been merged.

v2->v3:
   - Build fix.
   - Addressed comments from Sashiko
    https://sashiko.dev/#/patchset/20260908093053.2596020-1-vikas.gupta%40broadcom.com
    Below Sashiko comments are not valid:
     Patch-8: 
                Comment under bnge_toeplitz().
                 Explanation: bnge_toeplitz() is not used for aRFS.
     Patch-9:
                Comment regarding bnge_clear_usr_fltrs().
                 Explanation:
                  Both bnge_clear_usr_fltrs() (only invoked while the
                  interface is down) and bnge_grxclsrule() execute
                  under the netdev instance lock, so they are
                  serialized and never touch the filter list at the 
                  same time.
      Patch-10: 
                Comment "Does this direct dereference of the MAC
                header need a linearization ...".
                 Explanation: ndo_rx_flow_steer runs on the RX path
                after eth_type_trans(), which already accesses and
                pulls the Ethernet header.

                Comment Related to bnge_cfg_ntp_filters().
                 Explanation:
                   bnge_cfg_ntp_filters() runs from bnge_sp_task(),
                   which holds the netdev instance lock while executing.
v1->v2:
   - Build fixes.
   - Addressed comments from Sashiko
   https://sashiko.dev/#/patchset/20260814011435.194631-1-vikas.gupta%40broadcom.com



Vikas Gupta (10):
  bnge: restructure VNIC and filter code
  bnge: add NTUPLE/ARFS VNIC
  bnge: add helper functions for multi RSS contexts
  bnge: add RXFH ethtool support
  bnge: add ethtool support to manage RSS contexts
  bnge: remove refcount from L2 filter
  bnge: add NTUPLE filter infrastructure
  bnge: add NTUPLE filter support in ethtool
  bnge: add aRFS flow steering ndo support
  bnge: add cpu_rmap support for IRQ affinity

 drivers/net/ethernet/broadcom/bnge/Makefile   |    4 +-
 drivers/net/ethernet/broadcom/bnge/bnge.h     |   28 +-
 .../net/ethernet/broadcom/bnge/bnge_ethtool.c | 1140 +++++++++++++++++
 .../net/ethernet/broadcom/bnge/bnge_filter.c  |  839 ++++++++++++
 .../net/ethernet/broadcom/bnge/bnge_filter.h  |  137 ++
 .../ethernet/broadcom/bnge/bnge_hwrm_lib.c    |  192 ++-
 .../ethernet/broadcom/bnge/bnge_hwrm_lib.h    |    9 +-
 .../net/ethernet/broadcom/bnge/bnge_netdev.c  |  704 +++++++---
 .../net/ethernet/broadcom/bnge/bnge_netdev.h  |  113 +-
 .../net/ethernet/broadcom/bnge/bnge_resc.c    |  164 ++-
 .../net/ethernet/broadcom/bnge/bnge_resc.h    |   11 +-
 .../net/ethernet/broadcom/bnge/bnge_vnic.c    |  379 ++++++
 .../net/ethernet/broadcom/bnge/bnge_vnic.h    |   96 ++
 13 files changed, 3449 insertions(+), 367 deletions(-)
 create mode 100644 drivers/net/ethernet/broadcom/bnge/bnge_filter.c
 create mode 100644 drivers/net/ethernet/broadcom/bnge/bnge_filter.h
 create mode 100644 drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
 create mode 100644 drivers/net/ethernet/broadcom/bnge/bnge_vnic.h

-- 
2.52.0

