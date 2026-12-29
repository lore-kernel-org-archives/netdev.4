Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537831;
	b=XqvwlEnkNaI5PD2qP07skmWYJmK9yDC+7EpL/XwvrUuAjlmI1sLzyU6MIwEdeIztyD4U
	 /nZUr3Wbip49lfWcqAgacuqA89c7Xi0k+ThHGjQGPWVBxDKCwgRwXS333BpqOMgCozcDs
	 r+rswJLUrcRQX38In4dW1FS7ST4e5Tkvgn2TbMBOupVpDnvfoK8KVKUVOPa2Eixxz+a3D
	 nW79oz3Pt/e4UjdMiXshHosMjEzvkBKez8EKDIaYJm8F/yM24Oz0ZahIz5ZFBnchmbg6w
	 KNCEl60XWKusULVRU4K3ZDabzst9heCxoLreMufmOH44gtsN1vGp/KJUH0PFsQuueEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537831;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=SUQ0iCe+3THbxvpSKiu7Diux4tiIBQjJASdIuzyNA1E=;
	b=qDM5EFMKEVJ1AuIsHXfX/mwjNF3jKWewi6oZhsx62eQqk6FivgyfdhyS4FimkDTP1fMP
	 61h8cvhueADJ4W0mkG8By6F/1nZl5VgbzpBco6lbKlNFK4llRmcAv6o/SEtCnVsEdIJfb
	 BUmPQ0OXRy6XEuKVmZDMmlJaaVHUh6tKmCEyOO9FyIMuQ3Coi6L3Qi1G/du/IMbCIrGWH
	 tzP9vnh8kmVPVO9illlkAl8cYx9tLhAMWPRfVchDS0dqJc2F9fgVTd7mig7xH+EcbqLss
	 k+gjf/dePtlLMgEbDJL/vtImju07hCbp4WTZ+BhdOTECcnxQpsn4zE4pqEpwzcYFe+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QW562KLS;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC461606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 09:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC461606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QW562KLS
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so3531954a12.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 01:50:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537830; x=1799142630;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SUQ0iCe+3THbxvpSKiu7Diux4tiIBQjJASdIuzyNA1E=;
        b=g2uhldsJT8UECazkfnT45kUW6x5u5NQnNTM1VAqxA9I0cJ8SO0ph4m7hSito09Jb5d
         LjALNXuBrBXIM3WZPjsEH0mkt/0bVKaxXyHJl13US1dTL9WDw5t0ZxsXBtzKpU7Gf4Ui
         1BO9tbnRyQubrhnLVGU14gnDo6wPzfNUhIod/9WvwvCwUPr8iwxdScPtMWhu/4t/neHG
         WGlMhhQ3muRSJuyFpqqoqFPye0ztkNu6di/5eVA340Nwk2Vnq3QiCQZOSYoJGPp/ku2j
         +Yb2GWWXYYzYLtR+8o0mcextw7EV0BKuDCVnOL1669JjHu3yoJvciyKa7G+13PKctI8I
         yF2w==
X-Forwarded-Encrypted: i=1; AL+hErFVYgjuuiiJB8BMwRZc5aH16+X9gSbGgG7PvkByU3AhJp77d5I+pLLYckUTXQylMI6fddnfUqE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJBgteORt9oJjHRLLZLtNSAy+ROJfRIVe7e8kCOcHsH6qq1K4c
	9agO1xszZBvYDErubI7fXeuh5oiXkfFxB3YbBNaAs/5YXDuaEX2alOqEdr8fi0xuCV9nojNYJfi
	pxUTThVQifrdgPwwoNg6z+S9H9/4GTbmUuOyQ/EaJdNTS9dtlXhfBp1KZl95ldrHVKnPe0RUR88
	wyfB+tmqTQTgD/NrcWJj2490FlFu0J5C3oq+OD7w74WklgoXHb8FNoftOo/bb6JwBw58R2BMNpQ
	0SQSim8MbM=
X-Gm-Gg: AZFdTZceeg9xeMqT3WCHeewBC9TlP6IeZMYG7FYnNOoHGSQDVzHrm1v4CCZw4v4XhOM
	gOBkPwxCPBS1DXjwlrDO7Aq2k51ypCk8fS3/J9Tyg9CCK9PSZFNOTfgriBcy2arGAoM/FV/GGK+
	wP+1GTkVZTHcmHW2WIPbPf4V1cEDSJfG5Q6/RH+hpWJLgQ0OyEH3Y8l37f4cMDgHDk5RSie9xfD
	8E9PEbn4vrZ1BOn2K7nsb1/mhFCIo5yQSWVtzaIwXJp8IcWPhT8hIcTa009FdvXRGVbY1bf3Rz9
	IbIDS+hV8+vvcyu53Zz8ZAt0+TJyIBHoBo4R1bz7I1npcKdLc6awMIBBUliG3FO+HtxsiTnfiH3
	6Wyo+/mUx1fzMEJHhO/XyDp783c6ad9qmt1M6MjwWhu8Tucr9xazVLdlAjsA6qXc+8IJaq2083O
	IESDEgfLGV3AxuMFH4EQhiGBZ0bPBjli4uCE9ao6EMVOdxGA==
X-Received: by 2002:a17:90b:3a43:b0:3bb:7853:57e7 with SMTP id 98e67ed59e1d1-3bbbb443edfmr12251507a91.9.1798537829854;
        Tue, 29 Dec 2026 01:50:29 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bbb7532720sm7048887a91.1.2026.12.29.01.50.29
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 01:50:29 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aa9241cf0so4282351eec.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 01:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798537828; x=1799142628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SUQ0iCe+3THbxvpSKiu7Diux4tiIBQjJASdIuzyNA1E=;
        b=QW562KLSgDWbF7tlbsdAnQpTAWC5YFdomsnl3LILQivOjymmfhoflpo+Xqr9ARsCJw
         PAawTfrcnw6WuibW0mv3QfEpIEN/JiojyzLfB3K2+/goYk1MHnBWgpzPcHrOborO5Wqj
         PIsA5tGtZym672XeT+CfplA0P6BthVFnHTjwQ=
X-Forwarded-Encrypted: i=1; AL+hErFRaE1OFiPfPihIWD0QLMTsvkjItpSfWkwhm/a/sylzUZH3bYFS8nJ9fmoGom60L4/vqYNtUcU=@vger.kernel.org
X-Received: by 2002:a05:7301:1484:b0:38a:4653:4fd5 with SMTP id 5a478bee46e88-38b27ad3efamr38418596eec.14.1798537828163;
        Tue, 29 Dec 2026 01:50:28 -0800 (PST)
X-Received: by 2002:a05:7301:1484:b0:38a:4653:4fd5 with SMTP id 5a478bee46e88-38b27ad3efamr38418535eec.14.1798537827475;
        Tue, 29 Dec 2026 01:50:27 -0800 (PST)
Received: from pc-hpe-top-git-sendmail-server.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm44806292eec.14.2026.12.29.01.50.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:50:27 -0800 (PST)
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
Subject: [PATCH net v5 0/4] bnxt_en: Bug fixes
Date: Tue, 29 Dec 2026 15:23:11 +0530
Message-ID: <20261229095315.2367916-1-pavan.chebbi@broadcom.com>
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

Patch #1 unwinds a failed queue start instead of closing the device
without RTNL held, which also covers bnxt_tph_update().  Patch #2 stops
DMA when a ring free times out in queue stop.  Patch #3 propagates MRU
update errors that were silently ignored.  Patch #4 restarts DIM after
its work is cancelled.

An AI coding assistant was used for help in preparing the patches.

Changes in v5:
- Swap patches #1 and #2, so that the DMA stop never reaches the old
  netif_close() path in queue start at any commit.
- Correct commit messages and comments wording in all the patches
  that were highlighted in v3 and v4 reviews.
- Drop the Fixes: fe96d717d38e tag from patch #4.
- No functional changes.

Changes in v4:
- In patch #2, move the RX ring buffer reset shared with
  bnxt_rx_ring_reset() into a helper and restructure the commit
  message (Joe).
- In patch #3, stop at the first failed MRU update when clamping too,
  as a hung firmware would otherwise cost one command timeout per VNIC,
  and explain the READ_ONCE()/WRITE_ONCE() annotations (Joe).
- Collect Joe's Rb tag for patch #1 and Ack for patch #2.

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
  bnxt_en: Unwind queue start instead of closing the device
  bnxt_en: Stop DMA if a ring free times out in queue stop
  bnxt_en: Propagate MRU update errors in queue stop and start
  bnxt_en: Restart DIM after cancelling its work

 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 162 ++++++++++++++++------
 drivers/net/ethernet/broadcom/bnxt/bnxt.h |   2 +
 2 files changed, 121 insertions(+), 43 deletions(-)

-- 
2.52.0

