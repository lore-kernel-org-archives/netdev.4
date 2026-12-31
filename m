Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736753;
	b=EInkt43dWlRWVRJuYwytpMjSZNCaK3bPwnP8O1rtr5VIUY7wa7GMeFuyHj+HRLB7a6L/
	 iL2y+G5wKRPjrU15GtpZQgZeIUlLtd/P2H5gZ6djcV80sBXjNR4LlzOCrYnIk8gpr40NV
	 xCTw04w2gjtgsK+km4qQIYsKKgejbrZWzFydYaAH6rSypVFzQQwLAaIz7M8XNC9tX6y0V
	 shPkfVf3rfbpLoil0k3njp2RMPCi5rNNnbDNDu+q/aDtpXkKlzeOMsz5LsITqZ/yL5W0H
	 gvv9JyRsI2PHc70BBcwMAAK7K+4IOPk/falK6p2vAq3lNjJbIB39QqOSmvi54IwxXLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zFSJx9p5ejfth5EMuSiG2nTuhEncm+DljzCV34ttKC0=;
	b=lYFmurSjmsvWNfsO8QtEFCM5QTTrS/p38OJiVOTWUTxRZGPAdZoh7YDOBbIKFUZFiTj3
	 sMYa9LphLFj+64YleWoPhG4X0t4TlpoFOp3EtaOAOaKv1oWEfz/oxik/oGCofWSitG+Wq
	 BK3r2GSGLhvC8yckVUdPCN3ueFY6/0SfYR8kgDf02eqWoGkyhOAsron7iswQ9vqhIp49r
	 h/uYrZ2MZy9JqTAWzTXUWdhO5L+ASmIsQVVw3kO9cn5inYZmN2c+Vzn9puZLtaAAikfLo
	 2e2R01/xGmGe65N1vrAnkZlXQj0eHYjWTMFKl2WXKUGQkA4Nuq8B6cnrqPOkyq3VjLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mDnfZHmJ;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23628606A685
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 17:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23628606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mDnfZHmJ
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a2761c69fbso16507759c88.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798736752; x=1799341552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zFSJx9p5ejfth5EMuSiG2nTuhEncm+DljzCV34ttKC0=;
        b=mDnfZHmJL1jYswo63K5Vr1Fl1UFaOK3DVSIIGbyxUVvTcKp6Vi9PwZfKki4qm4QiK4
         7ZEznePuIQtsne3+QuXegNBLZ9ihmJtFM78/hmIDJG18ez+L6s9TU7nTm71bE6s/5i5Z
         8oESP+I+7gy6lDu6+aEvRnEtCg2P/X8jDlh6nGt3Dqwuf/IIRssCD0C9h+z6WspoLFQ+
         9JH5Z4OmBx1PhLN+iE6dFTZRFFgTdGiuKj0CFHR7m4yfDLLIER8Q+e7vX+NniA516N+O
         jKhv0pq8QaEQCYyifvoALl5L85QnzULAZ7Sdb6yZ6AZY3gE2GsGK26lVcv3HO0Uzjcfp
         dl+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798736752; x=1799341552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zFSJx9p5ejfth5EMuSiG2nTuhEncm+DljzCV34ttKC0=;
        b=HnklyrlkB9cpBHV/hEvlWXzc36LFVwhX39st1nLn7izp/kNCyyg/G4qZuGocIli5lA
         aY0uLnoiqKgtqLnV4BdFABikxG2vnoxqnPSDrNisVO4kAHijNyd7wwm9At96km+OZVNQ
         Qd689kckuADAABje48k8pZ8v9hThlifdAg8umB9m2RHo4eKj/fDj5xpfwWiacwQh4hJw
         5UeyA08zLCig22XVax0E/qu1lfSDkumoCwLfvZxKLL/uHAtokxsR0ZuAO5gnZpih8hxL
         Bwsa39CGYRgY0f7OOaA1ZBeVkPRGw7PTJ/RCulalCAg61hiYrAxiU8M4swYu9YR7zBi/
         uG0Q==
X-Gm-Message-State: AB4q+uHm82qDQv3KvWPXRHSxJqgkf9pl0fVkQqTqld0NIiqvJb+wBXPK
	tYogdNmR6xqsuEDwSeGKmy1T0S5Nu1c0kxuJ2I1FEkX5CUqAcpV3UQrokaeTUik4OrM=
X-Gm-Gg: AZFdTZfwr3aujrLmlw8vW983SvNk+uJi1xP00EytL+JHVAettVs1ro8uEwl4mBAoPAv
	DMNujHtghJmmM2yDI3+YVlFU18IAFRcHcNNbme/9tvYLbCisslxoK5qiiGrd81T+bazwPMkpprH
	U19NWMkJENRylUI47k/ytCD4SGq6xWrd8yq4mqe6oJ5Ayiwe1yHfDw3UI9mtPScfUukMZWTSWCC
	uzWqQxnrIb1Zpp7uqDVZ7VowHw/eH3bAjApO7gnvKA/YO9cg9ttOe519VIcSPG48a2R3IL/j6cT
	rn7q7Ayp0AAOjepKzNplRKEORdLKwRlyAx62gqzjWnxGXo2t+jKMJi5seVuHkVc7W41eGjxZhHH
	JOpveymQ4crqMu3wSVfhAziJaU7TW2QUduhviPULDrfvt418LZ1Em4HdmGTvAf5gy4XBgtOthZ2
	ENo9oR1s2jKeR02tZ5EWoah/7JDuA/TP14QYI9aV8TAXNzCt595KeIfmSLeaTG0hTVfiBqPWEHn
	cr9uo2qMRiM55pd0x2cilMjmlPZbhzu6qHrAj5QmK00BAFAvTOS5zWQ1QYOb/tC88dK4fP6SJOs
	FBJYChPDetGp5Drbwgse9jMqAoqwuAFXze0OOYQ1V0pN8nPdI8TIPaqjsqTxDMajqfbcBKKS8WX
	xOk05v+4ZM7iqVEUSGH++baIqJLzG8AldKdbaXk9S/HPnQDH3Ha4IPXmb1VobegdDbZc7a8EzEC
	qL4KhmMIosLuUfK/1eGjNBNnWvoOtcAu5PVzneAh4=
X-Received: by 2002:a05:7022:170f:b0:1dc:adab:7e61 with SMTP id a92af1059eb24-1dcadab8036mr11036400c88.20.1798736752076;
        Thu, 31 Dec 2026 09:05:52 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm105634290c88.12.2026.12.31.09.05.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 09:05:51 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	vadim.fedorenko@linux.dev,
	andrew+netdev@lunn.ch,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	jiri@resnulli.us,
	arkadiusz.kubalewski@intel.com,
	jonathan.lemon@gmail.com,
	milena.olech@intel.com
Subject: [PATCH net v11 2/6] ptp: ocp: hide direction changes for fixed-direction SMA pins
Date: Thu, 31 Dec 2026 09:05:42 -0800
Message-ID: <20261231-timecard-ocp-v11-2-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261231-timecard-ocp-v11-0-ahmadexp@gmail.com>
References: <20261231-timecard-ocp-v11-0-ahmadexp@gmail.com>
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

On firmware with a missing SMA2 GPIO output map, the driver marks
all four connectors fixed-direction but advertises direction changes
over DPLL. Requests are then rejected with -EOPNOTSUPP.

Clear the direction-change capability in that branch, as on boards
that have no SMA map at all. Leave fixed functions, frequency lists
and configurable connectors unchanged. This mismatch was flagged by
the v10 Sashiko review.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index b13703a..e724c30 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -3014,8 +3014,11 @@ ptp_ocp_sma_fb_init(struct ptp_ocp *bp)
 	 */
 	reg = ioread32(&bp->sma_map2->gpio2);
 	if (reg == 0xffffffff) {
-		for (i = 0; i < OCP_SMA_NUM; i++)
+		for (i = 0; i < OCP_SMA_NUM; i++) {
 			bp->sma[i].fixed_dir = true;
+			bp->sma[i].dpll_prop.capabilities &=
+				~DPLL_PIN_CAPABILITIES_DIRECTION_CAN_CHANGE;
+		}
 	} else {
 		reg = ioread32(&bp->sma_map1->gpio1);
 		bp->sma[0].mode = reg & BIT(15) ? SMA_MODE_IN : SMA_MODE_OUT;

