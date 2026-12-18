Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567453;
	b=c9cpwURZ3CNScsXLP9aCgS8n2Hzb+qPjJNnPvoWnybWKq0rzw2TWgOzT7JbtIxURosfl
	 O4FeSA2dntzsa6DDlOFq6550atX61nky5Kfv6ORxmUiQQ5g/cWJ/uI9w/08VIVIc2tT/L
	 Tiyg1pQ44PeceNDTr7NVQuVEm4vUnWxUSsA0cUL2/QxoFn39JR1nBbWjpFwMWHglQo/F9
	 6h2kaORkTegBU2yXSbuoBOgUPrm3+pNkKZrQlrwUfq9Y+Om/9brcWmpjYWNNOHhXUxisZ
	 G9wSvu4JbW7kSUm57Xjr5u2X8ivbgFdppGKZtLeWmMolxyRUSx9pXvsLYGRqX6B0XCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567453;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=siHUj+IorNtqSpwCCc77wX7npHYNhOGGLrfhtVgPN3E=;
	b=r8fraC5s37Plp0t7ASZEkAHaMd3eK0y0Md5dwkrNNObCR8pNBsvi/1JGUASWAUcZew/q
	 BZu+DhtjqbyAOqljSMkEI9+12Z/YjR89I7KmiyHmcHC67jMuLhk+RHV9D2hWZfj2D9H/3
	 lPYquG4Sg1dhrtIYNfjv0n+CKjm23WaCkv9Mv5MFBfkbbA37vFQpQXVISQafYLNFD0Td4
	 IVDacAxDZ1w+AirTpvI1kZEbxEfDjeCyx/ZUXei0Hi9q9G4uEC9NCo3MJ+J2g5phL9VNf
	 MsDLCeVBE7y5thy6es7cQrpEppZYE0BsXWMfuVkdesxoH+9zPCCwi6VdrIAIuvVWvxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CWSNgW8W;
	arc=none smtp.remote-ip=74.125.224.99
Received: from mail-yx1-f99.google.com (mail-yx1-f99.google.com [74.125.224.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1296606A31D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1296606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CWSNgW8W
Received: by mail-yx1-f99.google.com with SMTP id 956f58d0204a3-680c8b8d529so743572d50.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567452; x=1798172252;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=siHUj+IorNtqSpwCCc77wX7npHYNhOGGLrfhtVgPN3E=;
        b=RFytZ/EjFqdBCIX/4qE0yVLuvcndvWpQWindJIk+JQXCCpusQJj5P3pUDOu4rBmW/I
         aOtZogYS5Xsa86/OATqbOYm6aXxh/chQvwfgxlZZjz6nG7CJWKNRINqdpyvv7jG45Uzi
         1kXM641la3QdojnlUi2T2gnNErY4nqgjJ6ctAutOJz3mWfqlzFFWiAvKsTdUStnbLKoz
         rMuW5fdICgc0ModT8G6Bw6UBGqOI+PNYOuVjTWFQY918793/OzOTfM1/XShPE3i+XfI9
         wOB/Le58bjBuMqAkT3w5UQwZhEZRMZySzhR8jHYQ2Ip44RlFEoB0C1APjtBeTChFBV6v
         pMOA==
X-Gm-Message-State: AB4q+uHZlR5OiUwNLtqdYnJe4lnR6EyFJBs7bhuDJOmARBYj4WJJLJEQ
	kw2P+QejpY0Ko6Nx2z1eId4ciZYSCawSOlA83d5eKXHt5yuYzgW1viRvRkR/B/Ld3P3DdEEhpEA
	QyPH3FYgJ/XihW2cXo7QGZ5H00kzZ5p/ZYqbikBKB8CgsAGpKp9zBjlmSnc0WxPzG+rR4PaJ9jt
	bcfEKciq/K0Tn2xLAFWSD87tRnXB8jKYzl1ukW0p0FzetTNUCcJWaw5srQ/SKQlxJt8T503j2V3
	fya/L/2hKQ=
X-Gm-Gg: AZFdTZcAyyr+ych0BH7fCHWJ1U7JRj0hyPrSkvjXRM4R3OP0H1vYnWh/LRwsYnqj6Nd
	ujc/Pka9WHXlJ/l7U1qOz3yAgJHJ0ookcT5Ebr1fR3ha33Xk6QU9DmD3yDMvv/Fn/xIuxisG53c
	UxKOuDMq4XhMPAy4Zza00eA/wKznsXj0yPLXvhjZ81VDOIgyPtpnezHc48uWw5x2gwqJxOISYIi
	9IaExVDALM6XmkqHSBLJKlhfFR3snsdmTUgzO+b/A7SR0+Atwkv/e3tlTNTQbs0RujF74yJ10kZ
	fNnSnTZSqggT8knR0RfUpmfZxowRrLEBNU7v3MgEc/YOBK6/Q6qZegVuUWvprLhBGbAljqBytTX
	yTS4xObrIhZDEJFDuZ9oAY8zDl1SvEm/iavo7hJwwTqOs0MEiHVbX8liqm3/AJTVYjMfmCK3Npj
	BNykZZNwpyldnkNxwVQTmwar8+Pqjy2OejvT/w6wjqntTGBQ==
X-Received: by 2002:a05:690e:168e:b0:680:490a:47b with SMTP id 956f58d0204a3-680bd375140mr1776871d50.15.1797567451490;
        Thu, 17 Dec 2026 20:17:31 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-680953624eesm268670d50.17.2026.12.17.20.17.30
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 20:17:31 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b6202bd4a2so2531658c88.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797567450; x=1798172250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=siHUj+IorNtqSpwCCc77wX7npHYNhOGGLrfhtVgPN3E=;
        b=CWSNgW8W2YC9J2Qv2K1xejeaDQBwDtkwQKUewPYcI1fjVzdZ6KEfBBV4mUgq++XfTY
         QEEHHnwlj8z9721EP+3pk+qH5EhcwPptWnQMP4JuFEjiN9XDUAQd003sS3GiEkMIIGXz
         7+AWh9QwpdtsUnUpf9lpA6THjhlFqyr9thJKc=
X-Received: by 2002:a05:701a:cc8b:20b0:1bc:def4:fd7e with SMTP id a92af1059eb24-1bcdef500b0mr3214602c88.23.1797567449611;
        Thu, 17 Dec 2026 20:17:29 -0800 (PST)
X-Received: by 2002:a05:701a:cc8b:20b0:1bc:def4:fd7e with SMTP id a92af1059eb24-1bcdef500b0mr3214569c88.23.1797567448732;
        Thu, 17 Dec 2026 20:17:28 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm22716571c88.1.2026.12.17.20.17.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:17:28 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v8 00/13] bnxt_en: Ring accounting fixes
Date: Thu, 17 Dec 2026 20:16:32 -0800
Message-ID: <20261218041645.3889945-1-michael.chan@broadcom.com>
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

To keep this patchset from growing further, pre-existing issues that
are not made worse by this patchset will be fixed in follow-up
patches.  These include:

- bnxt_fill_msix_vecs() does not check the ULP's requested vectors
  against the current IRQ table if the MSI-X count changes while the
  RDMA driver is registered.
- The ULP is not restarted when IRQ vectors become available again
  after bnxt_ulp_start() fails to get them, and bnxt_re does not
  unregister if it is removed while suspended.
- If the mqprio offload is rejected early with the device up,
  mqprio_destroy() resets dev->num_tc but the driver keeps its TCs.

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

v8:
Fixed patch #9 to keep the new user RSS table during the reopen in
bnxt_set_rxfh().
Fixed patch #11 to reset the TCs to 0 when the mqprio offload fails
and the device is down, matching mqprio_destroy().
Updated commit messages for patches #1, #2, #10, #12.

v7:
Added patches #6, #9, and #11.
Updated patches #1, #2, #12, #13 with fixes.

https://lore.kernel.org/netdev/20261214113203.3711275-1-michael.chan@broadcom.com/#t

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

 drivers/net/ethernet/broadcom/bnxt/bnxt.c     | 661 ++++++++++--------
 drivers/net/ethernet/broadcom/bnxt/bnxt.h     |  21 +-
 .../net/ethernet/broadcom/bnxt/bnxt_ethtool.c |  28 +-
 drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c |  30 +-
 drivers/net/ethernet/broadcom/bnxt/bnxt_xdp.c |   6 +-
 5 files changed, 408 insertions(+), 338 deletions(-)

-- 
2.51.0

