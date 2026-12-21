Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797824303;
	b=q1imxsJp3hHY+sBRg5kvh15q++EZtVGTvGMzMlaYu82c28YmVsJw/HU0+cws5BmXBsC4
	 JpseU0Axr+l+4VEt77BkoBqRhTM/A11lKyByvqxJkegypI1/2krcc/fz6tSTCwr4/bJh7
	 9mpH3M7RFUHxdRhatkN7PDWUKPoCknwSsHN6FPEy/Ps759D/nf1yIMmx8SHhn1pbmrXYk
	 sJjYw2ayFuWVpvKvzOc/x1MpD05giNpK71jpKZZIKKXxF6Wqon6OeKaj4xBVc3nZFoqVP
	 CkCJxu/mzOG89v+L0fVyV0bO+fqdgUIcI+iCZciqEG+Xj6Joo/5X26OVC025eel+SHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824303;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=TpNcqc2AYy7g4twxHHmYGG/G2f7Lv4KZJF+d2PhgOq4=;
	b=1WZr04NcsN8zjPQpMtv9iig+EcYsKuHPFzDWX0MPZe63tO6N63bVxJRwdcuzm7qG1HaY
	 acZofu+gO59JAhDGusb89FO0EYBNcRvI4d8L7sRySUB3Zzrcl/yGr7bI+GMjhRhxsHqmu
	 VE8U0aivq/UX+8t389yR0aLTS/YIdNV6kGebuSgAo27EMBe816+HPIJfUcLpnqb4zqcJw
	 kWir3GFIiCQsBwpThOxu0Ij/GVpDbHIRnKrg41CEDInec/ffT/xQUB/N7c0M9TCXkm989
	 6w6/nF17sQO/Y179HsERZDWVdDMj8qFkGOMINEzBhq9o0EFI3YoIfy4BNHQRUKoMA2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VLPeo9xf;
	arc=none smtp.remote-ip=209.85.210.99
Received: from mail-ot1-f99.google.com (mail-ot1-f99.google.com [209.85.210.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE8D606A693
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 03:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AE8D606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VLPeo9xf
Received: by mail-ot1-f99.google.com with SMTP id 46e09a7af769-86662cef137so217722a34.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 19:38:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797824301; x=1798429101;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TpNcqc2AYy7g4twxHHmYGG/G2f7Lv4KZJF+d2PhgOq4=;
        b=F5h5E269ENJC/cS8Jg5MVKhPC3HYWAGKZv/t8bNzsZkO/CrLswOAWuviSuSPrM91L9
         ANqDIttfhholqmxMupG++w+XAiNrEMJ2z6Cq/nXUN59ccydqtVZQEvKxB8REFuIP5FKm
         zbFewN9pPkEU+KG7KSqqlyrgvH8H+12ygHpyoecNn2EEli6DMj4ehBidYEJLgnWzjqjQ
         XHTGtXmSMHeotsV807ub18AS6Xr1XkfZtJO/hqYW2ybYpX5n0W57ZG/YiF0Sjvn0o8A4
         SzcGAZCR4gnJoVuvgawdaLITKsk1DQRS1jZfr+2vgJbeePqoirlO0nws650yTqqYvdjX
         KRdw==
X-Gm-Message-State: AB4q+uEG2QvnS9gIV1wQOJu1OadZzIilVWrl6rflswg+9ms+vDx2tS9l
	MNYRlUVrDJuj3RTB+87P4cam208f6PVXjvX9v0xPHB4SSpfGBtyRZLdL7vxFR1WN/u9Zi1voWI1
	3lseL8vqWkv4HeLgsO7Bfd3W14byj9q21QVZ+Hc4K5V5lqOZOn/N5pzMzuDig19c0EXjUDi2sjP
	sbr+x49IhXlDTTQsKhpVkuvmi+xbwHzR8qYjkQAh1HVSxEFriz2s2QtANjeVBZRqqCQiS0o1E5P
	heuHL2KJ3QymbqqQwD2G2AoUaA=
X-Gm-Gg: AZFdTZcVfFpjWnwvZBkjtVinRmYdJaReJbzxgtEgi20XiCwEN28pHCR9pXy9Flg0+iW
	WAOJP0GpgLPMVzvn4Q8yArGECDYurvB+YhxNjcN/Il7/5obz3CvMUReuwtTFGEc2AsG0pjSaA+l
	iPKgac4rXr1aN+mssG9/Eip5/+Do/JNhluCpA/xML/CL5o1n0qkoz5rHmeTXK8BnHWbimTKLiW4
	nf7sd2qUr3JCcb+vfS44Yvy52I5BEWoHqhbXe02L+GBBEHWjvTc2IUvJfpgV5sCTKSUgflUi4ew
	llN1jeaN6SdIYwrOOGRH5v69zKx9VgKpwk6tK1maKX9hF5WTcArhJxNoHa5hKEap9uEFaXbu9PV
	g4Z0Jii9gnzirJH5w9KhjWLvtTYNRQFIoFs7EHoiDYq0xTOz2j3GhQpo0Wgo/tgIrF/rqHIIGYC
	iO1oiFb7ddgdnhZxKaC5XWxQdnKt8qMCEHfSwpaNr8YfdiGujSjJChiukcwwUtQA==
X-Received: by 2002:a05:6830:3e05:b0:862:b109:249d with SMTP id 46e09a7af769-8664e8dc147mr4148610a34.31.1797824301339;
        Sun, 20 Dec 2026 19:38:21 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 46e09a7af769-8664d1bfea6sm243848a34.12.2026.12.20.19.38.21
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 19:38:21 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5e0a8cdso1964380c88.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 19:38:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797824300; x=1798429100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TpNcqc2AYy7g4twxHHmYGG/G2f7Lv4KZJF+d2PhgOq4=;
        b=VLPeo9xfBdcKAtPc7nqvzdn8xKIM+CxIGTjLKs7hJ+KpeXVxf8fGegFfzfGlZG0ogn
         r/Xsq6b73r9Cy554Nt2urf/8bNqAu9cgulG1PWUHjfHT1WbSM1yrWwbfNXrSxw5+nnHv
         8A447mxCa6NjwPQjccZSkbK0Ts3qqk4zSFxL8=
X-Received: by 2002:a05:701a:cb86:10b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1c1c1fd9e01mr4760544c88.6.1797824300054;
        Sun, 20 Dec 2026 19:38:20 -0800 (PST)
X-Received: by 2002:a05:701a:cb86:10b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1c1c1fd9e01mr4760512c88.6.1797824299263;
        Sun, 20 Dec 2026 19:38:19 -0800 (PST)
Received: from sankartest7x-virtual-machine.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm22057273c88.10.2026.12.20.19.38.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:38:18 -0800 (PST)
From: Sankararaman Jayaraman <sankararaman.jayaraman@broadcom.com>
To: netdev@vger.kernel.org
Cc: ronak.doshi@broadcom.com,
	sankararaman.jayaraman@broadcom.com,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shreyas Bhatewara <sbhatewara@vmware.com>,
	Ronghua Zhang <ronghua@vmware.com>,
	Bhavesh Davda <bhavesh@vmware.com>
Subject: [PATCH net] vmxnet3: wake TX queues on link-up to reschedule the qdisc
Date: Mon, 21 Dec 2026 09:07:40 +0530
Message-Id: <20261221033740.61793-1-sankararaman.jayaraman@broadcom.com>
X-Mailer: git-send-email 2.25.1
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

An skb requeued by the qdisc while the TX queues are stopped
can stay in the qdisc after the queues are restarted, until
another packet is enqueued on the same TX queue. A TCP flow
then stalls as TCP does not retransmit an skb that is still
in the host queue. This is reproduced by changing the MTU
during an iperf3 run.

Currently, vmxnet3_check_link() restarts the TX queues with
netif_start_subqueue(), which does not reschedule the qdisc.

Use vmxnet3_tq_wake() instead and remove the now unused
vmxnet3_tq_start().

Fixes: d1a890fa37f2 ("net: VMware virtual Ethernet NIC driver: vmxnet3")
Reviewed-by: Ronak Doshi <ronak.doshi@broadcom.com>
Signed-off-by: Sankararaman Jayaraman <sankararaman.jayaraman@broadcom.com>
---
 drivers/net/vmxnet3/vmxnet3_drv.c | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/drivers/net/vmxnet3/vmxnet3_drv.c b/drivers/net/vmxnet3/vmxnet3_drv.c
index f8df83f9965d..6bde110f74c4 100644
--- a/drivers/net/vmxnet3/vmxnet3_drv.c
+++ b/drivers/net/vmxnet3/vmxnet3_drv.c
@@ -123,14 +123,6 @@ vmxnet3_tq_stopped(struct vmxnet3_tx_queue *tq, struct vmxnet3_adapter *adapter)
 }
 
 
-static void
-vmxnet3_tq_start(struct vmxnet3_tx_queue *tq, struct vmxnet3_adapter *adapter)
-{
-	tq->stopped = false;
-	netif_start_subqueue(adapter->netdev, tq - adapter->tx_queue);
-}
-
-
 static void
 vmxnet3_tq_wake(struct vmxnet3_tx_queue *tq, struct vmxnet3_adapter *adapter)
 {
@@ -219,8 +211,8 @@ vmxnet3_check_link(struct vmxnet3_adapter *adapter, bool affectTxQueue)
 
 		if (affectTxQueue) {
 			for (i = 0; i < adapter->num_tx_queues; i++)
-				vmxnet3_tq_start(&adapter->tx_queue[i],
-						 adapter);
+				vmxnet3_tq_wake(&adapter->tx_queue[i],
+						adapter);
 		}
 	} else {
 		netdev_info(adapter->netdev, "NIC Link is Down\n");
-- 
2.25.1

