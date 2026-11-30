Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018270;
	b=Kgj4TvAq6r67ZbtD5UClsbNsFn1OLbTXfW65KN1+G/Nh3ZIXNn9ZVKkROlmL8uVrSivj
	 0YV+8nwsyBBRZT96RCnr9NM2WKy05RkCOayaYlEGpiLeyuPBbhgykADTs42bf5FXc7jqf
	 mfErnQCi4P7yKeRq7UyH5rHG8XjjZ3PcsY93PafZTJJJaLFwhZDpzd1WUp1rzxajfWZgR
	 jMjefjJVYBxPryE+T2t9KcUxdrps9u58PWMLi/FizHRO5xcdYVbv5C7FOLTGk21QmR2gY
	 wvuUx3Lym6x7Rtg0FGvYnc2z9HHuSnrho0GIP5dzvlt3truPujt5sPfBK6a498VhY4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018270;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=n9mp2lqxznJfgJX3/GWUU38n9KKclpaZdoaSv9NrBfw=;
	b=LMztslBMwy9lgUyOJF0+Ctq7nmbPLhqQUdWT7ExU1FNUuafEzWhKquywJ7QrQy6XWQ9s
	 FuMVX06zNBLvnlThyGUB1HeEt1GhsqPytllyVFVzYdxi+/wQV9leQ6hcSsB7NULJZ5oRa
	 OM1RmFg+d9z0kx7IvQokJH4Wv8OPA+hKXewEV9UbqXSyMmNlSfktrvVwEHkhCVqs2FDlB
	 ih0jOIePaHUuJimc31VEodtQW2pLtKn5rgZd8l4rKgcpU2MTD7S+PJ22R9Qte2xY5Ns0j
	 8jpjLRC6PXFtJ/xoFESKk7Q3V0yRGLxOqx1B85xRtfqyqMAQHvoGKG4EFuE6y/HSyzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ahqJuEjy;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB58606A325
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 05:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB58606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ahqJuEjy
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so3713874a91.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 21:57:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796018269; x=1796623069;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n9mp2lqxznJfgJX3/GWUU38n9KKclpaZdoaSv9NrBfw=;
        b=bDCLUtfBNhx+KQHWTl+Fe4V6oVh+24e4dUF8b81fMG9wqXBuWnNvspM7GU2ZRzfhiM
         pNMZjUeRo21VCMfFqviWuQYGf8ygrYill2/R7rzWzFGpiIBfezfmDdpQDIaUob30BgE/
         myQkmyhI88nQuXr7w+xB7QdOgB7+dQzqHzaYAOlUsGG92rbLBOoQF0CQu91ljua2s33A
         CiOoSwQ34CXc4kWP5TyYZaouW8pFskQXn25b/OYcBkSmUrIfD4a7QjAgb2o/tQA7nH1s
         KLAVT1Ff1xex7SoeCldC9yYjBappMBBJEqHK6v9NDu1EPb9yuk6QX5RCYrSnjSouDGV7
         /LZA==
X-Gm-Message-State: APuU4Z83DXdBpntFd5Lsb/eUG7622/9QIosMw5RM5GCgJgIPuEkaDtCg
	8+Rr6Ls/rlWwEQpIRKJ/+XX3jjfZMjzT4lKYOz3WQJST4L4ieSxLbPOocFfvh5C3ObpZ4njxQw5
	dZxUqDz5qY+ZvJYJscd6D/7xodVahAA+JRnsoow3pP8dBZP/2JOfohJ7HCe4N1IN+eKhP+hYh7y
	yX4/bEo0hICHDL3mHdvBnAr9UphB9fPbDxhm08CsoEc6AlTlkyiXM8qvFzD2YiIBDsoRUckwIHs
	rRUEuZeAw==
X-Gm-Gg: AZFdTZdubupu0ZZ4h25MdOrjlGW67Cfk22gp3Syditcgg9h2n8CTgbbYUQPFnhVRDqB
	RcuX7bWsb0S9IBYOPmPp+8/dVk5X1lbdkmp2Cn+Uupk2rUA/lWQUVrZ6X8XJUdBcpgJUcify7AX
	+neSWcNeKh0kSzJZmc837B1NHaSPYu2pREr/Q5ecGlcubkWQmSsiI64ykqPcZkNxocW/vClMr/B
	yWetSKIEQzr5r+wMIoKKb+7D0FnXaPkIsvqCjlPKQ2NRhLrkfMgd4/ts30zZ8b0JUN7MJSfsk56
	BtFcsTR4g3yx+iXY8HPPnEDeWiNoT3f2q5q7Ve/2A4dHj8BYeQJTKspvYaCuik5czYC9j9tH5Nm
	Cm3oXgDoBIr/j61oqx8cXbl4aIMXwnnqyQfSVGBS1zPYY+5NMLa+SyTgpfiHyua0hJmoqOVW56t
	5fERdHdjLCmuK89VcBBENVkrt5SQfE3t3TXPkt
X-Received: by 2002:a17:90b:1c08:b0:3b3:b632:7f2b with SMTP id 98e67ed59e1d1-3b41c98a3fdmr28838660a91.51.1796018269339;
        Sun, 29 Nov 2026 21:57:49 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b4062eb7cdsm21703670a91.8.2026.11.29.21.57.48
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 21:57:49 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5b37993ecso692738c88.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 21:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796018268; x=1796623068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n9mp2lqxznJfgJX3/GWUU38n9KKclpaZdoaSv9NrBfw=;
        b=ahqJuEjybskoL1MyfM6sknmUgYGjLn/vvG6ROE6N+HCuyw/SeP/Pei70J43l51RAdm
         4SKBFJPF/LZpK4qrayMOfOxSSfhX+/KdDTwpEKZ6O3FUfKsD1rbErsGK4DWf9lJ0+6+b
         7ahIjNVmddaPrkwaz1XbK0JpzUaqree810rGg=
X-Received: by 2002:a05:701b:2616:b0:1b3:ba92:145a with SMTP id a92af1059eb24-1b5568e0a27mr28365272c88.19.1796018267721;
        Sun, 29 Nov 2026 21:57:47 -0800 (PST)
X-Received: by 2002:a05:701b:2616:b0:1b3:ba92:145a with SMTP id a92af1059eb24-1b5568e0a27mr28365250c88.19.1796018267014;
        Sun, 29 Nov 2026 21:57:47 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm111911159c88.14.2026.11.29.21.57.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:57:46 -0800 (PST)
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
Subject: [PATCH net-next v11 00/10] add features to bnge
Date: Mon, 30 Nov 2026 11:27:26 +0530
Message-ID: <20261130055736.2306367-1-vikas.gupta@broadcom.com>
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
 .../net/ethernet/broadcom/bnge/bnge_netdev.c  |  689 +++++++---
 .../net/ethernet/broadcom/bnge/bnge_netdev.h  |  102 +-
 .../net/ethernet/broadcom/bnge/bnge_resc.c    |  164 ++-
 .../net/ethernet/broadcom/bnge/bnge_resc.h    |   11 +-
 .../net/ethernet/broadcom/bnge/bnge_vnic.c    |  379 ++++++
 .../net/ethernet/broadcom/bnge/bnge_vnic.h    |   96 ++
 13 files changed, 3423 insertions(+), 367 deletions(-)
 create mode 100644 drivers/net/ethernet/broadcom/bnge/bnge_filter.c
 create mode 100644 drivers/net/ethernet/broadcom/bnge/bnge_filter.h
 create mode 100644 drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
 create mode 100644 drivers/net/ethernet/broadcom/bnge/bnge_vnic.h

-- 
2.52.0

