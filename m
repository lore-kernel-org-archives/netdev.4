Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798177465;
	b=k7Jr0XCsQ3aDXlbEiU9G20bre38CAypfL+WbHelv7Ct5fYzFppUFlTvmsTNgTikThrDf
	 ttbQWx9Z52Z7vElyKWMwMasEILxrIwUeRe9AjB8fyOcKFdyib/CXo0hzdqDV4Ns/MJx9Y
	 3Sl5mGBX0zaByZgBWA9BDk1OC67h3RXlD9xpSLWCnfCGGJkqOlHiq9my8ShmrucrDnJSP
	 plj/rDSjyDzsrUXPWGTENa34jvCN/BG6VxKlFcayQCv6ejCH2kvIyjZlSLRYq6IjQOuH3
	 sd+idE2UVQK82wpksNZe4mepCVEgNg+cjcTmuT/0H6UQxYMOsXzz4UwWIbuT9EA93fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798177465;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=5C23vg+yHbhRdbtqq1GQMLa+PQVyNdNIgAIeQL3DP3U=;
	b=DmKWZWP9vC/UOHu3VljrTPIp8WQmAeM6JQEZBw4733YHqtHVUiSUWchzR/G6f1ZHoOeA
	 IM82PM5qT48Ovg8M3ve4w6GXLmatAJMvWhyJyGudZzRsjnHHdMnaYv8P20uRSUVLOb9r7
	 1YoV49E1E8MMQ7HH+lRVBKo6ey+o8JJ1+Dzrbsg2ojFax+xhDkXUuRWH/Cozr5+og/7GX
	 lIzGM+ZEOHV10HpGh9oavYjgglk3mSWxdLyy/yZuu7TdKXDhwHlr++Fg55Xn8qAXLjVtm
	 kzpLklAOKrQHutl+H8GeM38teUxWuc8SAJ2r3JJaSPXFDPGzc/hO0m+RGoQLASWEpQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="BaSMd/aL";
	arc=none smtp.remote-ip=74.125.224.98
Received: from mail-yx1-f98.google.com (mail-yx1-f98.google.com [74.125.224.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DFA7606A31F
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 05:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DFA7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BaSMd/aL
Received: by mail-yx1-f98.google.com with SMTP id 956f58d0204a3-6820c83584cso2899058d50.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 21:44:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798177464; x=1798782264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5C23vg+yHbhRdbtqq1GQMLa+PQVyNdNIgAIeQL3DP3U=;
        b=s9ILsuPtRJAqURg99Iz0gUKMlquJbghmR/wV87N/A+a6wn4rq3mZM6bIBSyfY9KOzP
         GZievgdhO5vbKHfAzrlneBsBXYfh7SsRd+9xY9ptr4qzuz3p44gbodEwCKHCVMIA8MIx
         aoQ3Z5h9FCb8QfJvrkY6KpP5rEIGqhrYqUfba25ZT+9W4S3pkfgaku5/ExFUmWgJUzFq
         /GQNP10n6KIj3R77vyvEyjg5Cpsx3xaU83/Vd6dMUjJwuR6bf3yt8cvVEqaL5qDDyhLv
         riXfja4CvHrnh6VzUNo48PnI5sY37ur1/ovdcr/oC4OnFDCvtTkwuKQ+yg8Hck//5Y2z
         QdiQ==
X-Forwarded-Encrypted: i=1; AL+hErEiwXwRDunBU4g3AnfKuCKdKU1xWrbmRXzO3kLr4dvQF+qOWU6+YTZfGeEuSqm1nB1txFmRVuA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoBQbP7i8goySeBedzfWEjeNVojZd2wcqs1SbMxFX58fjgJ1f+
	LtDCFfXTQ9yKMh2Ujtoc5j4r0eW7Xsg8zu6DzZDHpfxWsf33S5YAkq+1pTW9s/9qMLPmQ15TyMF
	twtGGaMkM17cuEX5jH3aP6mH7f1AK0bsR/0+mxbvsQGlQy7i/SUmXaya6tgvoQaEjuHHbGAI619
	Lnq0DMwS3ZGdRp8CATaarYt2wHnGfCDUzJ/7BpNRuM4fgoTFbeZRL9l4LpEQDqJYGdp+FYEniUW
	faIeTap42A=
X-Gm-Gg: AZFdTZelEPl5UmTT+T2ZFaLSqbOcWmDfLTKd+oisZnIBikCbgoqxVf2LUFZjZmfVJiN
	XcULXooZxUihSdG2qBviBSzm8/at6zGDfXcs8lHDoG7BEmfdz+TMfnATRrQIudK0X8bIGeyWZZV
	Ggbz0HlR4DTmghVBULURj0IU78XvO83ry02hmOLO2YLzF9aO828jD0yOxE0xNO4X0yc7RFAn7Hx
	dbBj3sxE3+ainod7HDEWa11BxAqEGolVpuylPawBnTQ3iIMvkGhAecWL43ETnTQryEpgpr30jdY
	L9n8ORonZHA/xbSdmSKgfHx1ROoBQ5QdXyOIO1zhHZYDtDgMoXr+2XoJ8orhSgsAS5sz9SmoTiR
	PmcgA2FBhLvRnq/zZgMMpgptkBQkGuVMTaBomBI/qEXdqunCrOISknVQSUJSqzhT1PfDlceJDLm
	EKzhhfRB5uAiz3Chrc8UpMpudMjLjYAK+rdlOiblgQKmG11w==
X-Received: by 2002:a05:690e:1386:b0:681:fb37:ee29 with SMTP id 956f58d0204a3-6820eb77332mr2964098d50.112.1798177463927;
        Thu, 24 Dec 2026 21:44:23 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-681d94d5f49sm632718d50.37.2026.12.24.21.44.23
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 24 Dec 2026 21:44:23 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso4379611eec.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 21:44:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798177462; x=1798782262; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5C23vg+yHbhRdbtqq1GQMLa+PQVyNdNIgAIeQL3DP3U=;
        b=BaSMd/aLHTcLOCZSbgPoayK7TsxD0CJMosAKSs7QOZnffyE91YJNVmfIVGpmhLIpIN
         PnmPZWDwmpaMuIuig2luUcEBUEwxzoU1iJ/PY2vnS8oILE7jIxuAHGE/r9uuYLMlwzdl
         gIZWVttOtXKn6qgwzYZNJTeeSYbLhjgO0Kv80=
X-Forwarded-Encrypted: i=1; AL+hErGXbk1mKMNhhNJ3Bj6BQkv4ndx2eDycZQc6poeCPnhcjbKTp/kkEApOMRnEQVyYc2USr1Iit7s=@vger.kernel.org
X-Received: by 2002:a05:7300:8b2c:b0:38a:b5cc:97f7 with SMTP id 5a478bee46e88-38b2787bab6mr14336341eec.28.1798177462127;
        Thu, 24 Dec 2026 21:44:22 -0800 (PST)
X-Received: by 2002:a05:7300:8b2c:b0:38a:b5cc:97f7 with SMTP id 5a478bee46e88-38b2787bab6mr14336308eec.28.1798177461496;
        Thu, 24 Dec 2026 21:44:21 -0800 (PST)
Received: from pc-hpe-top-git-sendmail-server.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm55916335eec.21.2026.12.24.21.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:44:21 -0800 (PST)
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
Subject: [PATCH net v4 4/4] bnxt_en: Restart DIM after cancelling its work
Date: Fri, 25 Dec 2026 11:16:47 +0530
Message-ID: <20261225054647.2304552-5-pavan.chebbi@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261225054647.2304552-1-pavan.chebbi@broadcom.com>
References: <20261225054647.2304552-1-pavan.chebbi@broadcom.com>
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

net_dim() sets DIM_APPLY_NEW_PROFILE before it queues the DIM work, and
does nothing while in that state. Only bnxt_dim_work() leaves it, by
setting DIM_START_MEASURE once it has applied the new profile.

bnxt_cancel_dim() and bnxt_queue_stop() cancel that work.
cancel_work_sync() waits for a work that has started, but drops one that
is only queued, so the state can stay at DIM_APPLY_NEW_PROFILE with
nothing left to clear it. Neither bnxt_queue_start() nor
bnxt_enable_napi() touches dim.state, and the ring keeps its NAPI
structures, which bnxt_free_mem() frees only when irq_re_init is set.
Adaptive RX moderation then stays frozen on that ring. A queue restart
leaves it frozen until the device is closed, and a close that keeps the
interrupts, as ethtool -G, a DCB change or a MAC address change does,
leaves it frozen across the reopen.

Set the state back once the work can no longer run. In
bnxt_cancel_dim() the VNIC is already freed and synchronize_net() has
run, so NAPI no longer calls net_dim(), and in bnxt_queue_stop() NAPI is
disabled by then.

A dropped work also leaves profile_ix one step ahead of the coalescing
settings the ring is using, as only bnxt_dim_work() programs them. DIM
applies the profile again the next time it moves the index.

Fixes: 40452969a506 ("bnxt_en: Fix DIM shutdown")
Fixes: fe96d717d38e ("bnxt_en: Extend queue stop/start for TX rings")
Signed-off-by: Pavan Chebbi <pavan.chebbi@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index d7bd136366a9..02e6893627f9 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -7658,6 +7658,7 @@ static void bnxt_cancel_dim(struct bnxt *bp)
 		struct bnxt_napi *bnapi = rxr->bnapi;
 
 		cancel_work_sync(&bnapi->cp_ring.dim.work);
+		bnapi->cp_ring.dim.state = DIM_START_MEASURE;
 	}
 }
 
@@ -17083,6 +17084,7 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 	 * scheduled the DIM work after the first cancel.
 	 */
 	cancel_work_sync(&cpr->dim.work);
+	cpr->dim.state = DIM_START_MEASURE;
 
 	if (bp->tph_mode) {
 		/* With the NAPI disabled, nothing else uses the TX rings
-- 
2.52.0

