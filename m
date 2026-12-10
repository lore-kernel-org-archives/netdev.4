Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863024;
	b=XHUPqpZw6e0L4WWKcYR4S4EOrQ8iBB1ZvYcPp1qfCejVOWNvuRZwrYCAuocmuFbQ3STT
	 ZU3mzMXlaem3/0XLWhAOLsgBzhqZNzgF4drvi/w0uw9aKpeZ3dlYeZQgEsl9BC6C0l5GF
	 FoRPPCskGzqDyz2y9OKIGltIGLLsFNotA25+RFPmVpLlWJWGBHKEFIwnBAf2tLjJhM7LN
	 OYPQW3nE1vTsr28iVCq1mg9VbFfYC0lVtLw/IzFYtldl7fKbF6G3g6tFiLqTgW5qwZi/t
	 rkbRtC/tmBrdAJ3WQg6aUKo/nyL4swR2Uq4k1tJlSUY6HCuqMUPbzXQOxhHf0gVlW/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863024;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=wCcMxbdQKFqPDLnPQxsFWC4/pSrmiSuTeHJj8urvW+s=;
	b=tH37Ob4GP1faA4d0shL++TrBSmLFlAma4uy8+9p6HsTT3MLjYCRAYJpk/GgeqhW2bUex
	 Lqf2VTDGYSPRHg5fKynVJCmXbcQJwrWAayWbRotCUXdQ18T+1v7bne6EcZU2JX7oxRa7R
	 Emo8RN2VTOrm8v6xnrMAFXAVlQ6kuAnBPfbZ1wxUqDWvN4ZG3e/f5Feljq89yz4ys+ZSq
	 0irzvssw6mbKm+oMoFws8BxEBdhzuyxHBfouJtMmibppL6oMeVSxS8R7ZogsOlJh5hQaQ
	 rBpVRjvYCw2jy4+xxNDEZ09mNYsPHtpfka9il6RjyNfq2T49dB1pcumYN5ri5ZQluag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YOtFWJaK;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E189606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E189606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YOtFWJaK
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so929273b3a.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:37:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796863023; x=1797467823;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wCcMxbdQKFqPDLnPQxsFWC4/pSrmiSuTeHJj8urvW+s=;
        b=Fhzu8qOWyNIa+q/InEdEnAEJ15+x4YeCiETN7UwB7LJtOqHool7srM23PsdgGeezQK
         CD7OfbVK+IEYsOWAGqQ6gZaPXgECdzd3gOgMRyUHM13CMx1t30USd88pgtVAzps+v0ms
         D08jZp6+mVous0UsdI82H6OmaFhtyNqPh6mPqIakZhmGpguTLNOP73JPNiWfovsWF/lc
         3+QYzVBYJuGaNLqW5wM8ItvkYj2TWtuZ1XG7UphkEkEpGJ0Jbtj7HGpfL4Ajs1hXA4D/
         T7WIXFQlSQMqfSIpKbEI0wxmg1iUZGvGIINqrau5Sok/t2ZR7JXAvAOwL5c65g16iXOs
         k/5g==
X-Gm-Message-State: AB4q+uENxzMpbenG8QKEh/LIh5hUpWFcQp8r1OnTiHIJbcJvR2TaRMQa
	apouOgbAW0X8OQxBXVg/tvfNVKQWzLcPJJRsh7oUAAcvqzxls+2XHirKxxM7EB/ntYp4JyHc402
	UkdNj8eitCEfml2gyO8JFRVYu09BGx7ZUeYIpz4LPmGAyYu0so8GSi8XiNoKhXlUiIGYxCtfzx0
	r/xB8sIYUxZ4N04tlJ/4kZ9SuwHod7XfncbPVq0DL2PWIZ7vwVfcT8rDGx5WOCo8nk55lQObnqp
	HQpxeHkAIA=
X-Gm-Gg: AZFdTZdmBNPbL8isd6SXUtoA4HG6epV+CqkQwKkNA5KdHogFZNnZtV9syEo5hC+nBCJ
	QaRUHYR9dxmIS3erQ7fDlXUw8yOaGJVguEt14rk+1Mz5cYByrGmVJbddSOUHdH2G7iaYiMEVpsZ
	NYKYkGieegUGKsFiGro9BaprCA7qV6+CpES8sn1ma/gr607WGWtsrRLGwmLl97sYbeHMp3akKPJ
	7Z7Dq7xfix6EHvQDeFGnD0jw73vo5h1z21irH1YXn3B9qsfI7F5wX81DYsRdAKHgted7lqktSum
	j5ltp5R8AJ57hYAHgIoAIPwA1SN4jDVhucOWMx8HoIBkXvEA4d844YCPKF5lLZJoZ7nwIaP+s1Z
	hkjZNnRwieD0iu+D6KF01m/b1nxvkaKfVvhRcUe2Mh5ATIaWF/5IaO1oZDqk=
X-Received: by 2002:a17:90b:56cd:b0:3b7:e5f4:2321 with SMTP id 98e67ed59e1d1-3b86f2f23b8mr4586052a91.19.1796863023155;
        Wed, 09 Dec 2026 16:37:03 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8a04b66c6sm353950a91.4.2026.12.09.16.37.02
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 16:37:03 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so2668103eec.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796863021; x=1797467821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wCcMxbdQKFqPDLnPQxsFWC4/pSrmiSuTeHJj8urvW+s=;
        b=YOtFWJaKJRsNx5UuR60npzkCP1zmyRN5z2b83ImpCjVx8vCwqccW2k5J5NAhIUlvYI
         MKNhFSDvsT7JdhZQC+uGQQGJjiiOlthB4HcTtmzl8apa6dcsjrv0df53/YJznzP87Jq9
         5AQbOzIJMo2QDYUzofi/1E3ZFbUO6RZ7lmX/Y=
X-Received: by 2002:a05:7301:1446:b0:384:6487:b155 with SMTP id 5a478bee46e88-389bc37b382mr4330771eec.29.1796863021267;
        Wed, 09 Dec 2026 16:37:01 -0800 (PST)
X-Received: by 2002:a05:7301:1446:b0:384:6487:b155 with SMTP id 5a478bee46e88-389bc37b382mr4330752eec.29.1796863020610;
        Wed, 09 Dec 2026 16:37:00 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm13042708eec.21.2026.12.09.16.36.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:37:00 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v6 00/10] bnxt_en: Ring accounting fixes
Date: Wed,  9 Dec 2026 16:35:42 -0800
Message-ID: <20261210003552.3501459-1-michael.chan@broadcom.com>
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
default RSS context is also reset if the RX rings have been
reduced if needed.  Note that additional RSS contexts and
n-tuple filters have similar problems if the RX rings are
reduced and the fixes are deferred to a future patchset.

Patch #7 is new and removes support for the obsolete NITRO A0,
to make the fixes in patch #9 and #10 simpler.

Patch #8 is new in v4 to refactor 2 helpers.

Patch #10 is new in v5 to separate the MSI-X logic to a separate
patch after this commit landed that modified the dynamic MSI-X
logic:

af449230bd8d ("bnxt_en: Don't keep MSI-X vectors added before FW reserves them")

Patch #1 is new in v6 to address the high Sashiko issue:

https://lore.kernel.org/netdev/179548624915.3135.3359343024461356242@kernel.org

The patches were tested on 5750X and 5760X chips using production FW
version 237.x.x.x.

v6:
Added a new patch #1 to address the lockless read of bp->irq_tbl in
bnxt_ulp_start().
Keep the existing behavior of returning -ENOSPC when dynamic MSI-X
vectors cannot grow.

v5:
Added a new patch #10 to handle MSI-X separately.
Fixed 2 Sashiko reported issues in patch #2 and #9 (fixed in #10)

https://lore.kernel.org/netdev/20261120012921.2537903-1-michael.chan@broadcom.com/

v4:
Improved patch #2 to fix a possible NULL bp->irq_tbl issue reported
by Sashiko.
Added a new patch #8 to fix the ring trimming issue in patch #9
reported by Sashiko.

https://lore.kernel.org/netdev/20261016064427.496944-1-michael.chan@broadcom.com/

v3:
Split from the original -net patchset (patchs 1 to 6)
Updated to address some more Sashiko comments.
Added the new patch #7 to remove NITRO A0.

https://lore.kernel.org/netdev/20261012220827.340998-1-michael.chan@broadcom.com/

v2:
Updated to address some Sashiko comments.

https://lore.kernel.org/netdev/20260928041712.3467803-1-michael.chan@broadcom.com/

v1:
https://lore.kernel.org/netdev/20260831024342.2161156-1-michael.chan@broadcom.com/

Michael Chan (10):
  bnxt_en: Fix lockless read of bp->irq_tbl in bnxt_ulp_start()
  bnxt_en: Clear bp->total_irqs when disabling IRQs
  bnxt_en: Fix bnxt_reinit_features() when irq_re_init is true
  bnxt_en: Refactor RSS table check logic
  bnxt_en: Refactor IRQs required logic
  bnxt_en: Reinit IRQ when configuring LRO/GRO/HDS
  bnxt_en: Remove support for the old NITRO A0 chip
  bnxt_en: Refactor bnxt_num_cp_to_tx()/bnxt_num_tx_to_cp() helpers
  bnxt_en: Fix ring accounting/validation when rings are constrained by
    FW
  bnxt_en: Fix ring accounting/validation when IRQs are constrained

 drivers/net/ethernet/broadcom/bnxt/bnxt.c     | 547 +++++++++---------
 drivers/net/ethernet/broadcom/bnxt/bnxt.h     |  20 +-
 .../net/ethernet/broadcom/bnxt/bnxt_ethtool.c |  22 +-
 drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c |  26 +-
 4 files changed, 316 insertions(+), 299 deletions(-)

-- 
2.51.0

