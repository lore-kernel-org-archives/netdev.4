Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927398;
	b=nuZwarwoZn3m3l/VWjDjCYD6icYHVPuBk7YQ9NWtrEr4EGxxlIa/jG/7eLbCHNYYDvK5
	 nRbNmcrTgUbXUJ6WbMdRgI4Yvq0JDbwE4B0YvrPPbtaKkOZKmwOrHYMAtIVj+UKHeGSL5
	 kYGcNA0wM+roOIi8+XposA66Kwilfx9s/zwO070wF4/jNzhua2XKzwnJh2rj12jLkH1qN
	 htdVsWv0+FR7Iljre3i8bMAzoFIN97vXrioDtBQGzWrkTgp8tWxViHY4mbNh3TuI97cjg
	 0pY7exw5dS0QhCX+gxur1cMYU6ARRvGi7Ojwxe0Kkeyr5GjoWtm+KAbjGBPIFj+UkxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927398;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=wkKLcFctOAM+2GPikirXCcjZKHEmUcac3cVR1BNiMV8=;
	b=U7v4laSu6Z5h3jw3K/srJidKs5DPg4MMoVBSWMYIiCWpsNVnsPNsqRj9hkbqzJ8XnQhT
	 X0185UyQecr+Q7kmCu4MW3DWxBScxAmy/P5nGg5FaEY+DBuhzaydzJ5aCNCeedaick5Vk
	 FgMFfvPKDCkHCcjnN+bINwmkOdQDoRdWFlD95+H22twIPYVGAbhWxuVSMMR+0hi+l2Y8o
	 mBpRXQKzvHrRrvuHYKOJ3/bGoBAJBA8/ZaBmTSH5iHnSaQwZcl6oxtyTMUkunlLbzqpuR
	 P7CMO2HmZXEXa4fg0UulCHeqy5Vpo9mEE40uZ/HtzRe0qNl1g6uKtleYZ0Fd1LKyW4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=PhnPAKuX;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA9E6606A687
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 08:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA9E6606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=PhnPAKuX
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so516622a91.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 00:16:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797927396; x=1798532196;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wkKLcFctOAM+2GPikirXCcjZKHEmUcac3cVR1BNiMV8=;
        b=bqHjjVxDCE1LMt/Q9mZUaKA4NsCPO6JV7uTWVdS5pnaaXDALaZxsdnBan0eoX+B+YC
         FZDwBiJDJPxa94lWpojcRXmPcE1Trq0WALpkOHK+4eREnN6W6LwUCFZmKhUStvr5JVTI
         f1nqOyxa8NOQNGideCX3hxNaxEqJZHYFC9qNi/deK4jnshqk+gILjPh4KxrVnswVI+Gy
         59UY8Vk/RLKwqVRSqb5DNeLt++hX5TGoMfgdHQy/YHrRmk7hu4TOWsaFMm87LrKr/CxR
         z/AdJZ3lEqKAoaPzWEvcshMxcMnjUXt9I+fzznOezoR2Y66GshyAwPQmX3lHAFvrE2SE
         Y4nQ==
X-Forwarded-Encrypted: i=1; AL+hErEi8dvVVtE2ADly7JROKZSxJfuGzyOSj0bwrUbRzN5rOAyAJIJuJMGBEIPHoiX2AmhwSFMiVwI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbaKpnfa8HZMvJulw9U4ezgvOVvO9wcBqweIvFsQSX+RDOs3IY
	0yCi1Et8s8sG6dZWeVecQxrHw0RyRPwScf3BfkO2uaLaqME2Wh9O5J9yUt3bfrWhUDWH2pa31gl
	F5hsjPSbvNPN4CmuoM9nJOQWXdDO0j3SkQwu5obCrJQwGCI3Hj0qCpFHUAqVz1cRdlbBpMNi5d7
	03pLfxB7OQrraYzCOrwab6tbfYaeGYP742aA9AkazxQQC5o4meTrn5S5ObSUgcQb/R327EUaSUJ
	IQFgZAI+rG+Iw==
X-Gm-Gg: AZFdTZduknmP6aiCs6oEDFFozMgtCoC4TTU4t+8ZcthM42fcZFrmdAAQFbGk5utdqFj
	+elLNEchuFCoaziJhmD0C18RJdhj8cULPCS85UF6fJCTZvac5sJ+aKNsSpETkCCW6SCJlC9dman
	5PZxUXEW3D4/hITpASjm+LDOw+nF4MjuQyW+4rZgqErdhFwmJVEAK0MIVEJRLJghMZLhaErgK0a
	Ao5sKUqJj6guearBHJvOucMg5yB4xvtAufe9s2s5/CZeSYRtBFZh5ksi/JQt2D158/9oDCLKI76
	rPFPDL4Xo10aXquNFHCAvaRyfhkSgN9/2I1Jir+B7jilTP0Z0Q/lKEZyoh//51AfPtcdP1UDXf8
	T+cTUWuF+bb0MXMiatevGtX3SihtSucIiQTyct1ON/q5Ooca4z9sVfa+bpUWTHJPks+RpOQlhJb
	ltSEkhR40cdDfeLx4wPK2RrDKSYKSUGUcySb4eafR9QUzQ4TGd
X-Received: by 2002:a17:90b:3e82:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3bbbb4ba86fmr725969a91.25.1797927395858;
        Tue, 22 Dec 2026 00:16:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b75826ddsm2206701a91.1.2026.12.22.00.16.35
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 22 Dec 2026 00:16:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-375bac6bd21so617625eec.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 00:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797927394; x=1798532194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wkKLcFctOAM+2GPikirXCcjZKHEmUcac3cVR1BNiMV8=;
        b=PhnPAKuXaoAXt1ogtMHqkEKjrdRSVHWo/HfAuZz55uS/ekaaCDYrGdgi72zdktSAux
         C3KlFdx66hInfbvYKHf3CCGOif7i7am8Gv8UsR7hWXlPEJsjiO1iSJwFAuVVO5gFbWVe
         50ZOQ2eXaAy3GtVZZJKRJ81hJNK70AM2S4RuA=
X-Forwarded-Encrypted: i=1; AL+hErHIIijhjB64tIT7KrLLO9ZBM62ZaNIYxWJ7O3IDP/Hv78Bw/Wft7PPryY2o+bEBOzFKTrDsq0Q=@vger.kernel.org
X-Received: by 2002:a05:7300:56a8:b0:38a:a7b2:5ee5 with SMTP id 5a478bee46e88-38ad4a6ed1dmr2982550eec.6.1797927393851;
        Tue, 22 Dec 2026 00:16:33 -0800 (PST)
X-Received: by 2002:a05:7300:56a8:b0:38a:a7b2:5ee5 with SMTP id 5a478bee46e88-38ad4a6ed1dmr2982512eec.6.1797927393034;
        Tue, 22 Dec 2026 00:16:33 -0800 (PST)
Received: from pc-hpe-top-git-sendmail-server.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a392856sm30022379eec.23.2026.12.22.00.16.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:16:32 -0800 (PST)
From: Pavan Chebbi <pavan.chebbi@broadcom.com>
To: michael.chan@broadcom.com,
	kuba@kernel.org
Cc: andrew+netdev@lunn.ch,
	andrew.gospodarek@broadcom.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	Pavan Chebbi <pavan.chebbi@broadcom.com>
Subject: [PATCH net v3 0/4] bnxt_en: Bug fixes
Date: Tue, 22 Dec 2026 13:49:17 +0530
Message-ID: <20261222081921.2190218-1-pavan.chebbi@broadcom.com>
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

This series fixes error handling in bnxt's ndo_queue_stop/start
path.  The bugs were found by code inspection while preparing RSS
re-flush support for net-next, which will follow once these fixes
are merged.  With RSS re-flush, a queue restart updates the RSS
table instead of clamping the VNIC's MRU, so traffic on the other
queues is not paused.

Patch #1 stops DMA when a ring free times out in queue stop.  Patch #2
unwinds a failed queue start instead of closing the device without RTNL
held, which also covers bnxt_tph_update().  Patch #3 propagates MRU
update errors that were silently ignored.  Patch #4 restarts DIM after
its work is cancelled.

An AI coding assistant was used for help in preparing the patches.

Changes in v3:
- New patch #1.  Stop DMA when a ring free in bnxt_queue_stop()
  returns -EBUSY to match the improved logic of bnxt_hwrm_ring_free()
  since commit a21be382802e, as the path is reachable on start failures.
- New patch #4.  Set the DIM state back to DIM_START_MEASURE after
  cancelling the DIM work in bnxt_cancel_dim() and bnxt_queue_stop(),
  as the cancel can drop the work before it ran and leave DIM frozen
  in DIM_APPLY_NEW_PROFILE.
- In patch #2, release the buffers and discard the pending
  completions when the saved queue also fails to start, as a memory
  provider unmaps them as soon as ndo_queue_start() returns.
- In patch #2, stop bnxt_tph_update() at the first failed restart, so
  that restarting another queue does not program a ring without a
  hardware ring into the VNICs.
- Patches #1 and #2 of v2 are now #2 and #3.
- The series was tested on BCM575xx under traffic, with injected
  firmware command failures, RX ring allocation failures and an
  injected ring free timeout.

Changes in v2:
- Drop the RTNL patch. Callers such as devmem bind and io_uring zcrx
  already hold the instance lock and cannot take RTNL.
- In patch #1 (previously #2), unwind queue start instead of calling
  netif_close(), and schedule a reset only if the saved queue also
  fails to restart.
- In patch #2, (previously #3) mark the cached MRU accesses and cancel
  the DIM work again after NAPI is disabled.
- Both patches were tested on BCM575xx with injected firmware command
  failures and RX ring allocation failures, under traffic.

v1: https://lore.kernel.org/all/20261207093307.1598229-1-pavan.chebbi@broadcom.com/

Pavan Chebbi (4):
  bnxt_en: Stop DMA if a ring free times out in queue stop
  bnxt_en: Unwind queue start instead of closing the device
  bnxt_en: Propagate MRU update errors in queue stop and start
  bnxt_en: Restart DIM after cancelling its work

 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 160 ++++++++++++++++------
 drivers/net/ethernet/broadcom/bnxt/bnxt.h |   2 +
 2 files changed, 122 insertions(+), 40 deletions(-)

-- 
2.52.0

