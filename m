Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802615;
	b=DZiZx7dd6U1WtuiwmS2kNYI/G3Z3bwDXQkuMDT1be5VXVVw3+T4mlPOb9wXcGjbPBXyV
	 xx+1T2D+PaqvrYXVyHxwr2U64z9p5PLQVHCCYRgB7Q2Z7clo5tfmlBVl91BosBJwHO7HZ
	 vVtqHqeWyJWjOVGydb/5eXRKx5ISloGdHRswDzhFbOHn3C5p/IMA5hEsM0VTpmbCdY6p5
	 oHOp/xacadrc6UyyTpLNddn4pRPXzDGJG76bp8EqehqHlr7AO2VWBr/Tf63J1ry8tzq+Z
	 768BLKU4pwzKtiWr4ezAgyP4elAjcrl6R9YB1OSgDKgRiDNdPIBkU5xZ1+GxrNHKY2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=U1DAlKdIPq6WAxsTHzYR2pfx4b2b8TIPPrVefdpW/FQ=;
	b=kPjoUFCX3mI0o/yzDW5T40U9Jx+Tsd/gz2aSeHWalSc7HB8lKVXsPDeF4eYOZjcGRLod
	 i/1Xvs7ZNVrE77M3vrsr6GFsQQKFPJR+xYWeSczWY4H1RngAFwrWwjoanXVfFgc6mlKaA
	 4BwopOgnXYq3BdHp29oG7P0IJD4mrcOCRDlTyJ+Vo8t5mx0fQ9mzkC1XY21Vn3WLjoj9o
	 pJNjiiLm4SMJ0x1dLFg8MzTkl8+eUSgyFLociL9vIHskJMapOz5wwC47xfeZ91271vmR+
	 jnxikTqAYyXIsS5wjXv1WAihnAagaCqj5mR6MWRKImuEwwfN6xw38luTCTDhXxV1mOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=qtrX4Jhz;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CCF606A330
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 07:50:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26CCF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=qtrX4Jhz
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55e5a699464so5314791cf.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 23:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796802613; x=1797407413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U1DAlKdIPq6WAxsTHzYR2pfx4b2b8TIPPrVefdpW/FQ=;
        b=qtrX4JhzJbUKh7heCR4aYGNHYAGsOGdLi4aj68iMe1vskDKTFaJES+m+K9RbfFcaKY
         kn2Cw1BDLy2jXaKTdhzeoDAOV2LK2kV+5kuKpXkMitRDexUVgo2OSEgTvi/iYpCNJgYI
         ytD31G2M3eYt93Gg7G8UfdjAtgc/jx/Gi+LME=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802613; x=1797407413;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U1DAlKdIPq6WAxsTHzYR2pfx4b2b8TIPPrVefdpW/FQ=;
        b=HKbtxyX9bhw6ot7RvkbxJsvYoqoEh71uSAIJfM36FeALxnvmbxXtBHTuUJ9LLLadtp
         xa5YFjmJJqg/98QZthKMoOxU5Na0LpthW3Lr6Y0GjkM2y6NCr9jaPc0hSp4DgffJBYkE
         BUmNL7tqYviI/TtWfZ4Sd3oF+DzLAlPfmQAisAqlkC8PSGtYXNZp1nZK/6MzxHPj3UL4
         5EuX6ULy2v+CiZCeBdGiKw5pOL+pAStWzxFd1PBYZOys+AVpre4wE2+Vc7+bODW8XZe7
         a10y3KmdPsN98ANBGfGz5X6pO3Z0DTuMNCCS9dF/xyKi+X2cuvWdnC2QwTWFTC3Jmdbp
         9HkQ==
X-Gm-Message-State: APuU4Z9nEWNac8LQRIpSkGFuDhjIggZRj8TaUqfiLy78Zi88EczLlJ48
	JibVRLNf1JI5fkOq848xihBdyQEmlgsTxnyVtW7fTlM6ksSDpo+971lA4PSWQqzB7YYz7aUCXIO
	ypxUoTpjgzCM=
X-Gm-Gg: AZFdTZd+KgQRZZKqgTry4JJtr+FJ2FIy/DZ7n57srf2c1hf3Ub9G3eT6ar0MIiMo/kg
	dpe2LH4cgnoVbCKB77kcSm+tEppQXYqbyNJQSkOSfTVRq6cfy222f1dE0qF41WXQzLHqU/r7Xer
	a51hwsgFi6p02cvOCp7kCRmtPQPOrMCEh1qbm0bL8l1r2fft3k0iykzlBIqTVYssueUpvb071O5
	fHaq7InFKPfuWkWDqG5OL1AVQ/MIZhwMkxr62VpwV6hlksZSdtZ2H7M70D31NVBAwTaFAHICf5X
	BEiq4a4hOCK/giGCaybZLaZ4MyPJB7UzN4VHXlNmyAsaAIAe0GwRd/A6nlXwcX5DINKxNauBxFK
	XJYJcV59UPAMFGEXzlqjNqhCsp5AHmeZNtMLm7W6uvG5+cGtMA9UB51LsvLQU1iaTn2jri6ngBo
	eT7yS+dBp5epIcrLuCZkISisEmIfxajoc1ech0mhvWKhgB+csOSCK6VQZc7/aVuEDNRd/vl7SO6
	jiyU8a3w3XDIROYSg/Pv3I7/93oL8yGAbEYyuTN8m1bxZSrpWQXLKaWVPV1q81R4K10y2eMHhXB
	yJcTvgmDws/qpJPTWD66VSaK4J602U7FlhPg+qy+rLqOhDqFcTqBA7m2YS99q3yJA/PEHbFYIET
	dkOizsCoV4F6ViyBngFMoEbEZ/CQUbD37F382frCpcrV7JX6W7GaH0vn6Ym4tljzQ8zK4ZqOMts
	ao
X-Received: by 2002:ac8:5747:0:b0:536:e29:e774 with SMTP id d75a77b69052e-55e7da89f89mr23464231cf.77.1796802612772;
        Tue, 08 Dec 2026 23:50:12 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c4a1a34sm15460311cf.24.2026.12.08.23.50.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:50:12 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Eran Ben Elisha <eranbe@nvidia.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Adriano Cordova <adrianox@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: re-notify tx_queue_len when a qdisc resize is rolled back
Date: Wed,  9 Dec 2026 02:49:21 -0500
Message-ID: <CORE-ATNO.v2.r0.20261209023921-1@mojatatu.com>
X-Mailer: git-send-email 2.43.0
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

The issue:
netif_change_tx_queue_len() notifies NETDEV_CHANGE_TX_QUEUE_LEN with the
requested length, then calls dev_qdisc_change_tx_queue_len(). When the
per-queue resize fails, err_rollback() restores dev->tx_queue_len but
does not notify again, so listeners keep the rejected length while the
device reports the original one.

tun, macvtap and ipvtap resize their rings to the rejected value, and the
rtnetlink NEWLINK reports it too.

The Fix:
Re-fire NETDEV_CHANGE_TX_QUEUE_LEN after restoring the original length,
as netif_set_mtu_ext() already does for MTU rollbacks. The notifier's
return is ignored: the rollback cannot be undone.

Some context:
This regression was found while analyzing the per-queue partial-resize
rollback report (Link below); that per-queue rollback is a separate
net-next fix.

Conditions to recreate the bug:
- a multi-queue device whose per-queue qdisc is pfifo_fast (netdevsim
  with four queues works) brought up, and a process subscribed to
  RTNLGRP_LINK.
- a fault-injection kernel with CONFIG_FAILSLAB, CONFIG_FAULT_INJECTION,
  CONFIG_FAULT_INJECTION_DEBUG_FS and
  CONFIG_FAULT_INJECTION_STACKTRACE_FILTER; arm failslab over
  pfifo_fast_change_tx_queue_len() with ignore-gfp-wait=0.
- change txqueuelen: the resize fails with -ENOMEM, the listener sees
  one NEWLINK carrying the rejected value, and the device falls back to
  the original value without a second NEWLINK.
- CAP_NET_ADMIN in the device's network namespace (unshare -Urn).

Fixes: 7effaf06c3cd ("net: rollback orig value on failure of dev_qdisc_change_tx_queue_len")
Reported-by: Adriano Cordova <adrianox@gmail.com>
Link: https://lore.kernel.org/netdev/20260928142233.1131459-1-adrianox@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>

---
Note: this is a new fix for the device-level rollback, not a revision of
Adriano Cordova's earlier per-queue rollback proposal (Link above); the
per-queue revert remains a separate net-next item.
---
 net/core/dev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/core/dev.c b/net/core/dev.c
index c39a588d9c0a..89c0cc158167 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10232,6 +10232,7 @@ int netif_change_tx_queue_len(struct net_device *dev, unsigned long new_len)
 err_rollback:
 	netdev_err(dev, "refused to change device tx_queue_len\n");
 	WRITE_ONCE(dev->tx_queue_len, orig_len);
+	call_netdevice_notifiers(NETDEV_CHANGE_TX_QUEUE_LEN, dev);
 	return res;
 }
 
-- 
2.43.0

