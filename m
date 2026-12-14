Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247979;
	b=ns7d8ILBBTis0cvPBHFBWfJCZ5byIvPv5ooGSw0hNykz+cPsRfkB/PBwv+buBeaKqOUd
	 WZ7p0eTd+4plep95I1/qzQ1aVL3sD1nX3cht1PMTu57GsEynEzKXkp80M19AC0t+hNQm1
	 kkMhVvb//tc8KF8ckrTfrD27NaDlsu1cEqFqEchDbjFKejoDmS7vyBKFErVdNTsik9HIJ
	 R6j+Q97ROWtPCnKiQkU9KKQB9pYgOj/BgH1Ivg1SU+NYRvo5JU8HClv5E2LaH0pO9p2CC
	 tcBo3cuMjhr4kHXwIN2rJ2G8HrLGL/29imEV183xWi+6imKC7HBLWJ6gWKuZd2+12fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247979;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=mv8Nbc/19CuVZpReH0RJxeBhEWZFZRf5vdRgHRtqBCQ=;
	b=CHqOtCf5CacqJZSSCa71bH7rFRMFQ3BlJ6CrAXwkWv5vuU1dpgN7QDDVMZGY36tTRduZ
	 qM5IXj/w+95GQVC7BLwp5U66SiNbW3FkU4T+iAihzyEvFXpybq4PGD/qWAPW9xt9uaqSx
	 yARH2XK9buKP1RkCKlGQQMzIuMp54c1NX70iF5Puj5CXaGN37fQpfZCICp5PY/IYMGjyV
	 pwPoMuCPgkUR8S3aNc33zxOBIb1kNSw5OWs98va0TunEl2M9QpfbvJSJOfRh0H6VbPS1g
	 iaA7NDtyY7ymRxCbacM/yDudCMIea/mcGIQRMtb/qhww6VS8tZ/PPXAZxGFIpzxCkUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YJ50NRuM;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ABF7606A334
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ABF7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YJ50NRuM
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so484815a12.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:32:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247973; x=1797852773;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mv8Nbc/19CuVZpReH0RJxeBhEWZFZRf5vdRgHRtqBCQ=;
        b=fu0NdStXGYXMoqz7MCW+B7DeL/Qo9PnmMB9OcUcVmk9Sy4N+a375klsEl/XmCUL9o6
         2JD2Ee98X1/llTdpAZfSAVzUvImteO+peomxSzQ0qAKEetDwCyj+WAjnpvjcBA7qe93P
         N13IwuCtY7I6s6TIIA8/RmaVwTl8DeZDwi3CMLX0/tXXBHz7f0VnxHunrQWnObRSMrhd
         J5q8S7Q71y7oHmjwZU9be6V2WOKfBn+yoo1+FsClrMBoKi4V+iVaTMCdBQdZV/bfD0Jj
         n0Zy2UIKYCNb1xmWHp2ZDiIdDrAiuYmTE+3MXi6AanW7HjBudxHA3pTABzBSVlIzQ2ng
         MfNA==
X-Gm-Message-State: AB4q+uGMWRb86TwoDvEiH/xOWslnCSSxD+lQp1aPpJPnxKcOlr5gkMuR
	UMO0G67t0GJpRJ2G2WErG523IOk9/AoJ8forOljUFvr1Iwbo4ZzN+JpiLJCKrlGuLoOPP9r7UWl
	5xMfP9+7wAS0qkEhsJraUPRip++uwspCsZPbuGlbCw4sBAbtMkw2J/pUPpW8ihn0FoptMLukKnj
	ApvNrALImTUNXElrVt7M/8u+byCfBt5C+tJPeLHkxvu4QeFlmIYXIsG0Jjnj9YWO45ScQe0U2+R
	qbZwbshuS8=
X-Gm-Gg: AZFdTZfXYW/coRZf1usJY1Kgif81tFVAYUq8HCOPslCC/11yj3uZzj9vsaU66uCHtZG
	K6NsNCGJ/exa58VgUp3kLmEN2WMGdlnvWCUfbjZPDqHQlB/jLsSjmkdNvjM6851tNUHIH+w1JGe
	3hwlc/0cgbA3fwqw1QSiQL6DSHIQFiGNpHTdN6F4yvBFpJbA5RVaMw2QbQPdHdo5eMGRzjfbKf1
	AnAcjeQJVfGEp1igsbcGXVQVJWN4zRCbxtzL7VHNFYXftpJQQ/rRbmXnZynYbhi7eyiESyzW2Sz
	FKThTvWwb2ronXENS/oxM++D14Lb/trouP2LMGVZp3Z2GV8S2gm9bCp/srLIbAuxq0QOorindYJ
	GG1HVKc1KY/WR697EexQfo3V21to3W9Bv7nIz2ihvfffCHhVV81wD3YmJ63Q=
X-Received: by 2002:a17:90b:54cc:b0:3b4:1c0c:6863 with SMTP id 98e67ed59e1d1-3b8e9b93902mr4648550a91.0.1797247973447;
        Mon, 14 Dec 2026 03:32:53 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8dfbccb96sm3770277a91.7.2026.12.14.03.32.52
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:32:53 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso3747104eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:32:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797247971; x=1797852771; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mv8Nbc/19CuVZpReH0RJxeBhEWZFZRf5vdRgHRtqBCQ=;
        b=YJ50NRuMWgI07I9EdDQQP5bhJHEVo3GbTdYZHWeks8+ACHj4gchYjEjo2YjfA9Rak+
         DjZmjhrdxmtU9DaHcsRS5kfASAj01VliroigHhgjFPzfhpVW+DFPtp7ccYC/2cMkf/nT
         6FxGJkSJAaK9jmLs7F8HJ/tfHIW4TmN8zF0vw=
X-Received: by 2002:a05:7301:d86:b0:386:b4a1:d92a with SMTP id 5a478bee46e88-389fc7ffa47mr7680265eec.1.1797247970980;
        Mon, 14 Dec 2026 03:32:50 -0800 (PST)
X-Received: by 2002:a05:7301:d86:b0:386:b4a1:d92a with SMTP id 5a478bee46e88-389fc7ffa47mr7680232eec.1.1797247970276;
        Mon, 14 Dec 2026 03:32:50 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm28512116eec.25.2026.12.14.03.32.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:32:49 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v7 00/13] bnxt_en: Ring accounting fixes
Date: Mon, 14 Dec 2026 03:31:50 -0800
Message-ID: <20261214113203.3711275-1-michael.chan@broadcom.com>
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

The main purpose of this patchset is to fix ring accounting bugs
specifically when FW is unable to reserve all the rings requested
by the driver or when there are not enough MSI-X vectors.  This
issue was first reported by Sashiko when reviewing the driver
patches to support kTLS (patch #3 of 15):

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260810051358.1244418-7-michael.chan@broadcom.com

kTLS support requires the new MPC rings, so the patches touch
the existing ring reservation logic and exposed the issues to
Sashiko.  The issues are real but only likely to be hit with a
large number of VFs, stressing the ring resources to the limit.
These issues were not found in the lab or by users, so Jakub
suggested splitting these out and posting them to net-next.

The patchset includes some refactoring and some related fixes
in this code path.  The driver will now scale down the rings
properly when FW is unable to reserve all the rings requested
by the driver or when there are not enough MSI-X vectors.  The
default RSS context is also reset if needed when the RX rings
have been reduced.  Note that additional RSS contexts and
n-tuple filters have similar problems if the RX rings are
reduced and the fixes are deferred to a future patchset.

Patch #8 is new and removes support for the obsolete NITRO A0,
to make the fixes in patch #12 and #13 simpler.

Patch #10 is new in v4 to refactor 2 helpers.

Patch #13 is new in v5 to separate the MSI-X logic to a separate
patch after this commit landed that modified the dynamic MSI-X
logic:

af449230bd8d ("bnxt_en: Don't keep MSI-X vectors added before FW reserves them")

Patch #1 is new in v6 to address the high Sashiko issue:

https://lore.kernel.org/netdev/179548624915.3135.3359343024461356242@kernel.org

Patches #6, #9, #11 are new in v7 to fix Sashiko reported issues on v6.

The patches were tested on 5750X and 5760X chips using production FW
version 237.x.x.x.

v7:
Added patches #6, #9, and #11.
Updated patches #1, #2, #12, #13 with fixes.

v6:
Added a new patch #1 to address the lockless read of bp->irq_tbl in
bnxt_ulp_start().
Keep the existing behavior of returning -ENOSPC when dynamic MSI-X
vectors cannot grow.

https://lore.kernel.org/netdev/20261210003552.3501459-1-michael.chan@broadcom.com/

v5:
Added a new patch #13 to handle MSI-X separately.
Fixed 2 Sashiko reported issues in patch #2 and #12 (fixed in #13)

https://lore.kernel.org/netdev/20261120012921.2537903-1-michael.chan@broadcom.com/

v4:
Improved patch #2 to fix a possible NULL bp->irq_tbl issue reported
by Sashiko.
Added a new patch #10 to fix the ring trimming issue in patch #13
reported by Sashiko.

https://lore.kernel.org/netdev/20261016064427.496944-1-michael.chan@broadcom.com/

v3:
Split from the original -net patchset (patches 1 to 6)
Updated to address some more Sashiko comments.
Added the new patch #8 to remove NITRO A0.

https://lore.kernel.org/netdev/20261012220827.340998-1-michael.chan@broadcom.com/

v2:
Updated to address some Sashiko comments.

https://lore.kernel.org/netdev/20260928041712.3467803-1-michael.chan@broadcom.com/

v1:
https://lore.kernel.org/netdev/20260831024342.2161156-1-michael.chan@broadcom.com/

Michael Chan (13):
  bnxt_en: Fix lockless read of bp->irq_tbl in bnxt_ulp_start()
  bnxt_en: Clear bp->total_irqs when disabling IRQs
  bnxt_en: Fix bnxt_reinit_features() when irq_re_init is true
  bnxt_en: Refactor RSS table check logic
  bnxt_en: Refactor IRQs required logic
  bnxt_en: Don't move the ULP MSI-X base when irq_re_init is false
  bnxt_en: Reinit IRQ when configuring LRO/GRO/HDS
  bnxt_en: Remove support for the old NITRO A0 chip
  bnxt_en: Rebuild the default RSS table in the reservation path
  bnxt_en: Refactor bnxt_num_cp_to_tx()/bnxt_num_tx_to_cp() helpers
  bnxt_en: Restore the TC configuration if the reopen fails
  bnxt_en: Fix ring accounting/validation when rings are constrained by
    FW
  bnxt_en: Fix ring accounting/validation when IRQs are constrained

 drivers/net/ethernet/broadcom/bnxt/bnxt.c     | 640 +++++++++---------
 drivers/net/ethernet/broadcom/bnxt/bnxt.h     |  20 +-
 .../net/ethernet/broadcom/bnxt/bnxt_ethtool.c |  22 +-
 drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c |  30 +-
 drivers/net/ethernet/broadcom/bnxt/bnxt_xdp.c |   6 +-
 5 files changed, 380 insertions(+), 338 deletions(-)

-- 
2.51.0

