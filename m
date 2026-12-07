Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635837;
	b=ziVZt1fO7LWslAbM3MoCtoMx57tXSRP0odvzJWpJ1IiTYawJ2Tf8dxDMiIah3maTYvL7
	 LLzQDJBla21Hc+o+/zbmkBUqo+C54NFR/a3XfWdICZ+0W7H7La6UbeccKqsF+dBxmEGxp
	 KyAUJkpe1S1TFMQA5hA4hgaTfFjNJLbMb0NdcD1RTy/slPznDoEk3rWyodrhOI8nRMpET
	 24seo/9abJnfIMW0NtsPVl4vt9Q8k02p+TpGduLlqG4y+biQ2GraGBsWNkj/HVE1bgmTe
	 oROnBfP4znpbLdZYKdeIa/7GxT8WCYJp2wpJja98de/6INP5isQAyfSgkN+V5TqHQEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635837;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=uGFPzUq/0LbTn9C525ryF1nZezq2SDayKUCi2eJ+Wyw=;
	b=xV4hr3WAjMfS6EE27h4brJuUBQBVJfWnfXn2gDZN+Sku0+O0yqbAXxetyewsrW150kJr
	 H8M/SEiH1c0cRqDBznSxMmeCZHSZFC7WZUp3fUhyTGLjOJHXl8CFWqIXc1Bm2/2mcgArC
	 kCHNU26oVHXQ5vZhwqpARef840DQtk8mJUg/kil2Szko4Lataa7Mt0++Dmd6ZRwkEXL7N
	 2SmVwezWzAcShtwlgo0W5+GaWYx+5ts5kIpwO6tun4+NUSB3aU87Os8VVeUPD44fPwuXp
	 MTsCRHnqPhw+S4a8+ZCrYf5pdRZ0cvqI6rPAAVvW1gSVdSt6ZZGaDz105UNDK90CacQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WUVORgEg;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB85606A697
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 09:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBB85606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WUVORgEg
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso1538027a91.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 01:30:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635836; x=1797240636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uGFPzUq/0LbTn9C525ryF1nZezq2SDayKUCi2eJ+Wyw=;
        b=yP9uV6epkZq07kX5gVc2cngINDlhGcOaSGhI/p0VfcxzLrcoGLtKPURd04Jii6sVWE
         +j/LhbdZhIxKFYnzpuCj37kkQcZ2bpEq8DChHoR3n5feNkQwh/x/LEKNI1HSF6aB5xVL
         Sg3uPcyxZhDKYxNTS0XpftHsO4kZ2YwR5hGj8lGDa20ePsbKPnL1PVI/yKjgm9b6S4sE
         i5kjUx9tuLaoNejaemsNavtXTZzCYG659XNTpN7zfosAjdmaBy4nP33ML9pZR8Sad2QE
         +pB3HbXj3WV6y8s4Klxe+0r/EmOmmyzEkbpUqUv7fozlKnU4351tu0Hh6Bv6PFoAhzS6
         LU9Q==
X-Forwarded-Encrypted: i=1; AL+hErFnkYDvM2SkE9A7PEIZID2EbArY9ga63yuAK+zIRsqnwTpXd6ujc+q1yibO0zJ/xP9id3jcpRA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5YjBOTx7uARNzX3fhSVV6coff59CZTAZe1JIt50b/w1bbnzQr
	Q0TfwK85itw4RG4X91NiLixgGm24FUpm9lkI2HoM1hEv0hXsTEkV5cs4TnFEgA16h45F7PZvwGM
	R7FW1OvnWbjfJ3NoTY5tKk+bL31hRbS03s2nzvv2OMiwvaqDhTTy3O1DY6fnD2hekIHuYMP1Szt
	+rfZMsxZ4P/aRFVb8CRxZyUsWFWjYdG4V68lJJCtk1xNk6V30/qMlIs7ieNd4PSK7VD7pXuqqfq
	tWAyHlfaVE=
X-Gm-Gg: AZFdTZd5eVejPyn72sXq/zxUv7PMVX65JZIeRPvjFtzytotOfXFeIJ0+F7B/buyfEb1
	qsG9I98W+Td4rwxQL4ArpRHsAKxaAtKOV4eqLQfMnvC8SCoAki/1EY/IpOzzm+pl7m9keshwKTg
	jwOjCX9juUC8SJspd5ru3BnuqGG9W3jrH2z9CmKbihyk6YX/eJ8B8qCi8V7VlVzhV5G1wckdApL
	V7Mqx/0T5W38j7FqF+b9N9qNBKiO4OKEm/JXLbBDsIsLX23utrUkEyeJs1PTC/NsI7UDEu72A0d
	fMzoOVm7t/4mz667FlkB91OM7D4b+aDxUODDVn0lKHtASmh5SbUdFTIDeDl6HlN2ijwLTQ21yXT
	TyAhq3aVS+3yHXJhL+G2ZDPHV+mX/1E7TI3xvlZbgic91PdEdSPZS/LCr/jPQWuzFQ859/ZuJn9
	NpJUBpG8cLtRMrc8nrkgf8h+G64ZlFVR/D/pA=
X-Received: by 2002:a17:90b:4c4c:b0:3b0:d35d:bb86 with SMTP id 98e67ed59e1d1-3b5e05d76e6mr9138827a91.15.1796635835916;
        Mon, 07 Dec 2026 01:30:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id d2e1a72fcca58-8de12eb14fesm54396b3a.16.2026.12.07.01.30.35
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:30:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38531c1a566so9115721eec.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 01:30:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796635834; x=1797240634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uGFPzUq/0LbTn9C525ryF1nZezq2SDayKUCi2eJ+Wyw=;
        b=WUVORgEg/knepY/YZ2ddKuMH3PjGmsg7/9A2GjevuJHJy6o6d/Ob4hNafYLTv6afAJ
         UQDBSO2KcvlVoQ0OgeZzpr+RPaDC7uNbfD0tcw7ctmOhGZ2b3oHtvFyV9CtYIhm/cK21
         MeV9lT8YOvzTkGuBfZo4sxqJIdkzM+oAGmzV4=
X-Forwarded-Encrypted: i=1; AL+hErHASeQoZW+/tjqmSSSfjyyqGDAKmDFlKF3Qsp8cL+bHCQBiaeWoPFeISdMYeOem601Q5DNB62A=@vger.kernel.org
X-Received: by 2002:a05:7301:d805:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-38751fc94b6mr10438378eec.3.1796635833938;
        Mon, 07 Dec 2026 01:30:33 -0800 (PST)
X-Received: by 2002:a05:7301:d805:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-38751fc94b6mr10438336eec.3.1796635833156;
        Mon, 07 Dec 2026 01:30:33 -0800 (PST)
Received: from pc-hpe-top-git-sendmail-server.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm36773876eec.16.2026.12.07.01.30.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:30:32 -0800 (PST)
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
Subject: [PATCH net 1/3] bnxt_en: Take RTNL in bnxt_tph_update() before restarting queues
Date: Mon,  7 Dec 2026 15:03:05 +0530
Message-ID: <20261207093307.1598229-2-pavan.chebbi@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261207093307.1598229-1-pavan.chebbi@broadcom.com>
References: <20261207093307.1598229-1-pavan.chebbi@broadcom.com>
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

bnxt_tph_update() runs from bnxt_sp_task() and holds only the netdev
instance lock, taken by bnxt_lock_sp(). It calls
netdev_rx_queue_restart(), and if the restart fails after the new ring
memory is installed, bnxt_queue_start() closes the device with
netif_close(). netif_close() requires RTNL.

Take RTNL first, then the instance lock, with bnxt_rtnl_lock_sp(), as
the firmware reset abort paths already do since commit bf83b257423b
("bnxt_en: Take RTNL before netif_close() when aborting FW reset").
Other callers of the queue restart path hold only the instance lock and
are not changed here.

Fixes: 325eb217e41f ("bnxt_en: bring back rtnl_lock() in the bnxt_open() path")
Fixes: b6197b386677 ("Reapply "bnxt_en: bring back rtnl_lock() in the bnxt_open() path"")
Signed-off-by: Pavan Chebbi <pavan.chebbi@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 85ce4b2e297e..52525c03c7d2 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -14655,7 +14655,7 @@ static void bnxt_tph_update(struct bnxt *bp)
 	struct net_device *dev = bp->dev;
 	int i;
 
-	bnxt_lock_sp(bp);
+	bnxt_rtnl_lock_sp(bp);
 	if (!test_bit(BNXT_STATE_OPEN, &bp->state))
 		goto unlock;
 
@@ -14684,7 +14684,7 @@ static void bnxt_tph_update(struct bnxt *bp)
 	}
 
 unlock:
-	bnxt_unlock_sp(bp);
+	bnxt_rtnl_unlock_sp(bp);
 }
 
 /* Only called from bnxt_sp_task() */
-- 
2.52.0

