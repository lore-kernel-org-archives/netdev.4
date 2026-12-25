Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194535;
	b=it/rZ/H8cq+OdJ5MDTQxQez7pPW1/B1KaSuYAMpo2W/iOqDoh0giuEjw+b1S4+S+wFTX
	 yzYMXgjgTRJqTJ2tyXnLdwNN2MMxNe3FXj9sxyiFmePYj1nq3FX5f5rRlpXt/o8vYjrmP
	 9WjRRjM2Nq0sUChvYt7aLhDuB0xLsYyFCgur8qhF13QrWG5qUySAwf3Vp5J2uhHM77cP9
	 4Nq+vb/e05+jzTMaGpQ1dHuQV6Rek44M2We348ufhzV5KObVMxyOQIURZmofIl7jSsfOk
	 gn64bfNbaGADNVk4YUBC3aL2vuLUmOputS1BOPdRSjMx/OEEO7aeiOUJwiMAbErq+ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194535;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=TgBUMW0A5vgSi/vNziJzG58w8ioOvV1X0eyvS40TGJI=;
	b=Tahzc3Zb/Cks67t+deETMZkbqbuLV3h9MJvcQKU6koV7Bj9BULLg5OHFuTAQ1I/hdJUI
	 0Bw4rnkBBC9VBQVHD3MI0mZQAB++vso6CWiAE+1mtg52GlNqK+3whXxn3Gtilm/dbNCOf
	 MpUicxrwn6V48o6f/ta27+MQNHFoNEmnhSISCv4Rbs9ljvzdGLg1qeqdOSC67nNocBJXM
	 OHTQPGe1hMhqLlUcHkIKiBDbsoSoUnPHQ8H8RRiHoDgrBA5hKyJZBwaIHHrrdTPUXDGoy
	 y0ajDhfNHnj+vM4fSAZqrtbCazcPxtL5ItV6ZTW7JX91Fk6RBhGmEE217aLyot6bcfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=amoVExJF;
	arc=none smtp.remote-ip=74.125.224.100
Received: from mail-yx1-f100.google.com (mail-yx1-f100.google.com [74.125.224.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EAA6606A31F
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 10:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EAA6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=amoVExJF
Received: by mail-yx1-f100.google.com with SMTP id 956f58d0204a3-6820cdfc952so3160988d50.0
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 02:28:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798194533; x=1798799333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TgBUMW0A5vgSi/vNziJzG58w8ioOvV1X0eyvS40TGJI=;
        b=CHpoyhzed5jQS44xnBjxFCx0NBgFVUA+orJ6XD4OwixYEgQa2VLCamYzTyXOrj7Qx7
         utLSXJRmUcBesdfMVRqfPZvr/4nL1RU/u3tSj/t6OMdYQJqiCvLzR9+deFt2pDvPOfxB
         JgH/hSUsyzC47KEf1BiZdGGucxZ02mWnp/lBXzBLCGNh6favbJyfKMB3/K7mCG5s7j/8
         +mup8mRa3aeegAO5NqRqRNLtSQvDyr0ZZWidQZNOSgv2tt4raVqnGfT2KyPl9Ucs0Zx/
         fSqmEtEpPCERUpjbZHr77miDwVqHjX34IyQnxra/TQcHucoFDVy5H4OVO0HNDEoditlw
         THgQ==
X-Gm-Message-State: AB4q+uHCCgJSI+MW3tpWbyQImvMAU5Kp6U0VZ5NLpzI2oqNNeykTkvdk
	rIDNSfWVrPc+BMwIPXsgl+G0FOeyGacSeT8lujHJkLJkAhh16FDlyeNi4spOU61kHLIQZun5RzK
	y8DpzMnGDngFi5PT65R/qgTQkZC330K19fCeeynskwZi7yNxDUm8Nf5h3M+xKzDwj08S82Z2W9R
	v8EsaMBcv+NTqdY/GPcJrwa6rvhinEQO8nMCv2emXdKFoiN8C68QwEe+9VXBiPUqfqT3hPqvyxB
	eSt3ON1aQ==
X-Gm-Gg: AZFdTZdfZdaMdPNYZjGb1U+jSBSlE14I7fnLkqKV6YQkST1Q8o/dIyWy3k17zlOSeI8
	qWSGWl+hm+Ei8XFmOELgNAPgcfZx5U/8ZxGGlY1WR2xeak2Lcp9H/+R1lJQag5pM1QdiR3l+i9a
	ggA8DZOzHOzuVRXPPuk4Tuxi6vbL916+vjaZc5MeOZq6346V4yZvtPa6m+8BFQlUc4vwNRV1fIY
	9UiC5G5ZnH46IRASiaetPnDAqjg67TiIsSykG2EKxCmDv5avYPNHEHK2FFs7jHVlUJATySyvGWo
	oR76ou8ult0Sczl0lEUBXtEqktRNUQXkhxV2kIAmAXBvMnB05QqhdxZq1yQ9YEsGZojIsFiG0yK
	7GI8EQ1lYJoBNgzN4xRYYCPwHYNs72b/w10kZvNCF+6UhZ9BdTQBbUF0xp9OXD+yIxMUXLDMj0v
	1XGXRHmJU/JMN96hXD+hi83ZjVgyyKrhYVF6X5nmASouZlVs4=
X-Received: by 2002:a05:690e:458f:20b0:682:aad:b701 with SMTP id 956f58d0204a3-6820eb81f54mr2755632d50.60.1798194533373;
        Fri, 25 Dec 2026 02:28:53 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-681d94e5fd6sm618789d50.50.2026.12.25.02.28.53
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 25 Dec 2026 02:28:53 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aac41160eso8282912eec.1
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 02:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798194532; x=1798799332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TgBUMW0A5vgSi/vNziJzG58w8ioOvV1X0eyvS40TGJI=;
        b=amoVExJF7FWI5ftUuAlWDQV0voiHo3k+SZAbvn9CrPuvJ+1xmo/4mWFm1qQJUIF4fr
         DDFZXgCLCTBApvuxiC5fCIxbQeIdSfyDNx+FRRYA8mo5Y35du9UmgCqOGllkLYlW6wik
         93rhl0m1eY2R/cJiZlmuzlzzsnUsGF/EFTPBM=
X-Received: by 2002:a05:7301:4195:b0:38a:5951:97b7 with SMTP id 5a478bee46e88-38b148088d0mr18117230eec.2.1798194532148;
        Fri, 25 Dec 2026 02:28:52 -0800 (PST)
X-Received: by 2002:a05:7301:4195:b0:38a:5951:97b7 with SMTP id 5a478bee46e88-38b148088d0mr18117198eec.2.1798194531509;
        Fri, 25 Dec 2026 02:28:51 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm26233793eec.1.2026.12.25.02.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:28:51 -0800 (PST)
From: Vikas Gupta <vikas.gupta@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bhargava.marreddy@broadcom.com,
	rahul-rg.gupta@broadcom.com,
	vsrama-krishna.nemani@broadcom.com,
	rajashekar.hudumula@broadcom.com,
	dharmender.garg@broadcom.com,
	ajit.khaparde@broadcom.com,
	Vikas Gupta <vikas.gupta@broadcom.com>
Subject: [PATCH net 2/2] bnge: detach RoCE auxiliary state before releasing it
Date: Fri, 25 Dec 2026 15:58:30 +0530
Message-ID: <20261225102830.1689017-3-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261225102830.1689017-1-vikas.gupta@broadcom.com>
References: <20261225102830.1689017-1-vikas.gupta@broadcom.com>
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

From: Dharmender Garg <dharmender.garg@broadcom.com>

The auxiliary device release callback can run after the Ethernet device
has freed its private state. A delayed release can then write through
the obsolete bnge_dev pointer. The probe error paths can also leave
pointers to an auxiliary device that has already been put.

Clear the Ethernet driver's auxiliary pointers before dropping the
device reference. Route the auxiliary init and add failure paths
through the same helper and leave the release callback to free only
the auxiliary allocations.

The netdev is already registered when the add fails and open reads the
auxiliary device under its ops lock, so clear the pointers under the
same lock.

This issue was found during Sashiko review.

The fix has been tested on the Thor Ultra platform.

Fixes: 8ac050ec3b1c ("bng_en: Add RoCE aux device support")
Signed-off-by: Dharmender Garg <dharmender.garg@broadcom.com>
Reviewed-by: Vikas Gupta <vikas.gupta@broadcom.com>
---
 .../net/ethernet/broadcom/bnge/bnge_auxr.c    | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_auxr.c b/drivers/net/ethernet/broadcom/bnge/bnge_auxr.c
index 135ecde9b4f4..04a1376e7503 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_auxr.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_auxr.c
@@ -8,6 +8,7 @@
 #include <linux/interrupt.h>
 #include <linux/pci.h>
 #include <linux/netdevice.h>
+#include <net/netdev_lock.h>
 #include <linux/rtnetlink.h>
 #include <linux/bitops.h>
 #include <linux/irq.h>
@@ -134,6 +135,12 @@ void bnge_rdma_aux_device_uninit(struct bnge_dev *bd)
 
 	aux_priv = bd->aux_priv;
 	adev = &aux_priv->aux_dev;
+	/* The release callback may run later, e.g. with
+	 * CONFIG_DEBUG_KOBJECT_RELEASE. Forget the device now so that probe
+	 * does not add it or put it a second time.
+	 */
+	bd->aux_priv = NULL;
+	bd->auxr_dev = NULL;
 	auxiliary_device_uninit(adev);
 }
 
@@ -142,16 +149,13 @@ static void bnge_aux_dev_release(struct device *dev)
 	struct bnge_auxr_priv *aux_priv =
 			container_of(dev, struct bnge_auxr_priv, aux_dev.dev);
 	struct bnge_auxr_dev *auxr_dev = aux_priv->auxr_dev;
-	struct bnge_dev *bd = pci_get_drvdata(to_pci_dev(dev->parent));
 
 	ida_free(&bnge_aux_dev_ids, aux_priv->id);
 	if (auxr_dev) {
 		kfree(auxr_dev->auxr_info);
 		kfree(auxr_dev);
 	}
-	bd->auxr_dev = NULL;
 	kfree(aux_priv);
-	bd->aux_priv = NULL;
 }
 
 void bnge_rdma_aux_device_del(struct bnge_dev *bd)
@@ -199,8 +203,13 @@ void bnge_rdma_aux_device_add(struct bnge_dev *bd)
 	rc = auxiliary_device_add(aux_dev);
 	if (rc) {
 		dev_warn(bd->dev, "Failed to add auxiliary device for ROCE\n");
-		auxiliary_device_uninit(aux_dev);
+		/* The netdev is already registered: open reads the auxiliary
+		 * device under its ops lock, so forget it under the same lock.
+		 */
+		netdev_lock_ops(bd->netdev);
+		bnge_rdma_aux_device_uninit(bd);
 		bd->flags &= ~BNGE_EN_ROCE;
+		netdev_unlock_ops(bd->netdev);
 		return;
 	}
 
@@ -259,7 +268,7 @@ void bnge_rdma_aux_device_init(struct bnge_dev *bd)
 	return;
 
 aux_dev_uninit:
-	auxiliary_device_uninit(aux_dev);
+	bnge_rdma_aux_device_uninit(bd);
 exit:
 	bd->flags &= ~BNGE_EN_ROCE;
 }
-- 
2.52.0

