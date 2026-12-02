Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179400;
	b=OK/2LEyMQknOj/cd2uBY8VCDzFOmFlCmkYXYsoVthoLHCVhNpa3CRvVSf9fsQ5YjJ68S
	 BZqHO51wY/uUJbPxyE7tMOb3fWan2N0chsYNDh4H1SC8wZJDKNLoEy3si9CxMZorsSqT5
	 cjOHd0aXWy2XqpyXInDvLAVjDyFEVyNqGhcjog7Ts3zMU50+g0TrAvEB+4EH6243GESVI
	 dWcxEYE4n6qdd7lZBURvHCgnB94lGdL6MrrvpbQWKb+N7KAGArgTauQP8yDDv5dnXqpvc
	 y14oM3i7C/5tFc9pqDJSdyMLKDsLUdhGuWHe8IqOvfTPtFftHxtAx0UjDGJVDxXT9QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VIMKdAo1VVD3UTco4FsuADsJTnAFZ3LOrXc1IhcZAIc=;
	b=zRwgT3LSRoKpHZretuIAhI79a9WsPRcRzPAWUxpry1lZ/YlkxRrizIRUrzWEKWmHSlJ5
	 Esv4tXslIFrHc3DVwtRb9miNbAwFnw8dPg87yUocG9g8jwGGamMCRaPNsda7S8dySCN47
	 ddFwVc6Cvr1Dizn7fZ+o/S3wnXPVXScGsu1mnV42bvtULkMuktolT1EsI05j4eOVurw2D
	 pK8Uj7mC4KaanA2tKQZRyixBHh/ZkiT+03lOSl+4wlZYIcZ4XwgP9NJp7K9RCw0+5V6nx
	 BMY44xmsutEbSKleRuVyOvjxVA0j+FCkmcY81xvCw4lCrAeC/F5IpXVQ2cC/pDm9UEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=T1020fD1;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF1CE606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 02:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF1CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=T1020fD1
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3869f03af6aso11852650eec.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 18:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796179399; x=1796784199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VIMKdAo1VVD3UTco4FsuADsJTnAFZ3LOrXc1IhcZAIc=;
        b=T1020fD1OgiwzqfsggrV42WpTRV37kz38SFJOT0BcsmAQ+7aKye/mB5wj/WDkYUe+Y
         YfYDPO9X41GkfSKyQ6rYjncJFq4SuMGxvrwigxLa3cxkJCBr6+N2DqwCajyzQs6Disxf
         r3OenNicsdEcQ9WOgO8LcuF5f4A/MnezWjOEAnoky2AOE1fMuNbqNAkmov7f867G5V81
         y0E9LM+BxTD5LWt4ny/Ywjx+/wT410yakQfRiSpMJQCOL76SyzHC2atA0RzzVAw4haDT
         z6WyGothJcWwH5iowG7WYXAtLHY63z3+S1VaJLyMJr3fK1pBqhd+9/8xAhYWq7nS4HDE
         vlKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179399; x=1796784199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VIMKdAo1VVD3UTco4FsuADsJTnAFZ3LOrXc1IhcZAIc=;
        b=lxRc3yp9aCSpCFkXp1Dn8Q4hxW3nG7Bq/F3OdnG1hw7bgq5N14ZgTXp3VqHeiHiKul
         Ze/SiyVTcBvTAs5PtrAWNuzvNTxGNFGphBl7PBTO1bSVSDoYBc7/HL8Pn6skIpCiWD0O
         q63xP+XUM/5kbX5AWNTEq0MdrL+j7SXnQmh1r2+Uwe4VGo/pVZEeLQVZNF2//r47JsUN
         sBs7KHfNj9hCYZAvCV74mrt2c7kGlsBjnDPNVYJvqt9WUer0EpBzDqHCw1a94GqjkPZ+
         LuebewAWxcsQ/nDZZmR/7MmNkzVy7b8ni6U59X/cQ+ax5Q/8iFOJ7Tiq6o8tEatYm1+P
         vyIg==
X-Forwarded-Encrypted: i=1; AL+hErHyurhRNTx8aRY9xAvU4IvCljjvsYV8+H87EnuKlnXj2t/FNF24htHXzM4npdi4MgxnmgRqjs0=@vger.kernel.org
X-Gm-Message-State: APuU4Z85f88GQ+60ET3ujHu8xIuHYKwTNmHMRaW6ddmVNkA6koplF5/n
	gt5NZQqtZ0RT6OB7kg8Qt1UW14C0RWBKHdoK5uUDb7+ycjQKSnTJPii7l/EiOfpKkg==
X-Gm-Gg: AZFdTZdYdrPSS0FR9EzNOc7grrhzmC/Lr5Wv+x0iCIUnV+dIk4pH/bZtqzD59j+9See
	75gJ2M1tEMuIeE+8j5Vtw1tgl9SYY5dmpRsNNZ+wSExb5tOjbo8D5rklOEaSLQZONVvYjVa690G
	ygKSUXmpAmEqgUlhSaIYvR6zOHab+mSWPwT/TKWYKW2MWiFdn15WiYxlXDJzaPWxZWYwoCGOayD
	MotyTxjgtoitoN/bfgRiDZw2FOztJGOfCvNR6b0fuWMFxJXEmWrCYJ+/pmgejhCRrdFwT2Lt+Ew
	tOWs0hqF2nESgNz4BVLBiiEm9JnqPCnzivdNgMV8nZ/fI2y/fchMGTNeq0L7dmKiwndW00JECkT
	5mzqfTzYwL7p4vbBda9mvgS4fCTJuidaqRytZ5nA5uTtRjpQMcFHhN67cgJJycJtmwlWfsWek+X
	+DbhTY0cMMQ51RHsyrDpX44FZ05CN8tJkL0dy6flytunXKb4urLdlhGVNiKW36cCUM5CHL94EXh
	9oyCNXAQ0yAkMp8FG1edn6UGqFanG1JaqoH2bHQs1M9syGjaaCxKT+OquGa9G0MrRJs1X59D8Vf
	TiBuW93GVMJxJZHOa7M4UaJkbskZoyb4+/Zq3/zcgaGdncglQ0lqWpd8x44RuxfU2/LyKnk0CZp
	ggHe0Zjyyhr7Q9hqrng==
X-Received: by 2002:a05:7300:7b26:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-3856f25f8f2mr42512170eec.3.1796179398799;
        Tue, 01 Dec 2026 18:43:18 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7fc3sm100925531eec.8.2026.12.01.18.43.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:43:18 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Siddharth Vadapalli <s-vadapalli@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	Rahul Sharma <r-sharma3@ti.com>,
	Robert Nelson <robertcnelson@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Nishanth Menon <nm@ti.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next v3 2/3] net: ethernet: ti: am65-cpts: wait after each event FIFO pop
Date: Wed,  2 Dec 2026 09:42:57 +0700
Message-ID: <11860c23c6bf9e54dfb10715615641aab8415ee1.1796179313.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796179313.git.jjc@jclark.com>
References: <cover.1796179313.git.jjc@jclark.com>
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

The TRM's procedure for reading the CPTS event FIFO says that after a
write to EVENT_POP, TS_PEND is not valid until four CPTS_RFT_CLK periods
plus four CPPI_ICLK periods have passed. am65_cpts_fifo_pop_event() does
not wait, so the next read of TS_PEND in __am65_cpts_fifo_read() can
come before it is valid.

After each pop, read a register so that the pop has reached the CPTS,
then wait 100 ns, which is enough for clocks of 80 MHz or more. This
adds about 300 ns per event, with cpts->lock held.

Signed-off-by: James Clark <jjc@jclark.com>
---
 drivers/net/ethernet/ti/am65-cpts.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/ethernet/ti/am65-cpts.c b/drivers/net/ethernet/ti/am65-cpts.c
index 3ce3b2245efb..d5c0a6a07965 100644
--- a/drivers/net/ethernet/ti/am65-cpts.c
+++ b/drivers/net/ethernet/ti/am65-cpts.c
@@ -7,6 +7,7 @@
 
 #include <linux/clk.h>
 #include <linux/clk-provider.h>
+#include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/if_vlan.h>
 #include <linux/interrupt.h>
@@ -285,6 +286,14 @@ static bool am65_cpts_fifo_pop_event(struct am65_cpts *cpts,
 		event->event2 = am65_cpts_read32(cpts, event_2);
 		event->timestamp |= (u64)am65_cpts_read32(cpts, event_3) << 32;
 		am65_cpts_write32(cpts, AM65_CPTS_EVENT_POP, event_pop);
+		/*
+		 * TS_PEND is valid only once four CPTS_RFT_CLK periods plus
+		 * four CPPI_ICLK periods have passed since a pop. Read a
+		 * register so that the pop has reached the CPTS, then wait.
+		 * 100 ns is enough for clocks of 80 MHz or more.
+		 */
+		am65_cpts_read32(cpts, intstat_raw);
+		ndelay(100);
 		return false;
 	}
 	return true;
-- 
2.56.1

