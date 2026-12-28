Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466639;
	b=5WpGh5PB9it0CKoH+QNMJpEm9dnDFZt5ucQPbqpURSNkjz1WXeP6wX/I1UU7lJJBxo90
	 4X2k7eYB+R/CtFsI/+c6FLpR2Lcst+7Yq0fZ/XPikh/hbQ6wCAdYa7X7Ka4vkhuabjXkD
	 1JRpSeqtPCjLYPZa2gZxoXfZdclf/7cLeOBsjdCL7uHcaelPOM9Pjhaq87XxM0KkPfEcp
	 MaEQIVVhX0so71iY6mffwYCm67QP2TEpQOph/8SLaH/pw8aTjb/iZ4IMjrJtH5DQE1zCB
	 PTmU8tsmFLDpr/crZl7w8bZDMUm9TnZ7+CuJ16ztRaojPXDtU2FuQxtpeaLoyoRHC+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UliUyotl4O0PammrttktDIl5P+9L8dLp7tex4JMAAlg=;
	b=u7ru+2P4wyaq1k5qcnMLllGeGsR4Zb18eA4s7YjSX8sa2l4e8TkS5wmED8Lwo06Gxkju
	 UEoqiwvpF+Je4Cu3yzpycortr6+/sB9uik2sRItfyMmkkKLxLtMQ9wwU67wBUd9PWXgaQ
	 eDMIpq4OeU3bJFypcAZ+JD3D6GqFiOp/hpS1eJIstzwkGDPdJAqcGPNqGRQKcM+JhHPB3
	 CAqOdRx8XPZVySAqPsksm7DY/LVo6Ig+OEAh72UscCTk//vzVsuOosMmL5bz1T8rBglVV
	 xLAufgGU+YYCCs/qlwZuG2nz4BMS7DBUx7iV8nRYnmYI+Dj9pNXLL+Nx6B38qIF+J6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L38OCnQb;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718E9606A682
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 14:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 718E9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L38OCnQb
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so49234335e9.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 06:03:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466638; x=1799071438; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UliUyotl4O0PammrttktDIl5P+9L8dLp7tex4JMAAlg=;
        b=L38OCnQb+eXw9Xxdha1Sx2NAwlhX9PU7kRsHJj25aDaVmfwWaDHjHns8+jm00GTZit
         vT49i5bJ3eroU5RkrDhI4GGrUHvpdim/VSH1z6aoLrixaPlGkU7DJRLBYP8gkzTK2sS6
         Nuqk/w7+ELBE+CatgA5UB+k3nX0TVEh8PtGqm9ztbaj/7zI5G3+FqMskggOqBW2ZqPcC
         hp8zPVlvC04ENzPiDhoFPoOO70x/SJYqqavCLuoNJnbz62Nc2CdyhPDniEPIa/EkFODR
         YEBPVoSScDM2axgg6WgEVagWz23QwOLN+fsexapm50VqCnvw30SqVO5XrdmcTKIr69oU
         MSag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466638; x=1799071438;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UliUyotl4O0PammrttktDIl5P+9L8dLp7tex4JMAAlg=;
        b=kwEZq/oOWVszCJwljvIH469O6Yw+HOlk4LuC+WJr2RAK06uUMcqcicUtHYLuhn0wFC
         MdwfVJ/HVVtCh/DmA83kfK5Fm4z8g4JfloeKi5NVcoA3ti3waxwUiUJ0pTIFJ7qJSECj
         CMdLZ4YUNk/vLx9TJMO3xI/HF0ka+ndw+vSmBu87NMTItTQ9Wf+QBCFUjuft1qvj4eu2
         Tw1Ecudt5BHeoaeGZtW0dG/rt6i8/PqF/FVQFHvLGwdEskBrQyBKw496Hy93wF3O9751
         kfJIMcnGW4Q27VVGGOjNUYrl908IRLyJaFUodYu2QbQ5ErpEEF2d5Wcm5qBnEjGMcWIK
         sRDw==
X-Forwarded-Encrypted: i=1; AL+hErEi3k53xjCp2W93/IsoS+1rGMtrKahv0jiHja7fGGxkpCTFbf+JVfIsPHZ9CZZrniMagS78+zQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCxhfhwrsSL0KuNP1+UCJlDJXbimVzlopzbviHbYthb3qbBpDV
	oQi4fQCvA7ResPtRiNlkAwV+WxT81oTvAYKMQtJljI61dy1ht2UAExkt
X-Gm-Gg: AZFdTZctUdH/LU9ncEzQvVngVkynMH5KLrL9T2a20ReQglNLChOsknIFsZqvr3ZO6sI
	Eqev9hqJxnax4vlAnEws1V+MqfrJ3Q2EmzXEkoI1JrqIjdyWlfEdyt7ZpPvKz7hH+OC2u+6Ysaz
	sdaANmRTez9b5I1oAN8JABSpCVBSX+0/etEZMrDWzzs3ev9egX08opcsut3FbqciLnSndYb1P1k
	6yPLsvqTx5RrqSXpAfvZ5hzDb9rsk/rXB1zM4RJTj898vlTf710AzQHABf6cs6PBj8D2pugUPmA
	wDPEYMIt7f9wOxCrqdWHEu+qxdbAIYM5FlAhiciwiAmsrPjsrzly+OMBzkLjD4S5/H/g6qZNxPE
	IKXSZWHrApL2PeU5CiW/mdswiPOx1E6PJzdzsQOPlnaNZK8u7PCJQuKHwqpXO+CbMyhiLamRraw
	ymU54gDtlQUPIRCclYUhglhBf8P/Av5H873wantvl7OME/FNiDDBAx1/o5uLL7ALdFl+m3Oki2G
	6uhN8tGIe0gvuvKPYLs66jBnAjtDuPl8xxLARjA4B41PFcpvxNifp1yA8bOQ4DEWCmfKBQupr2K
	t5qygpi1G2AFJzevIP0UOX3XpeCvdCAELAPbbynCSgcGvC4b
X-Received: by 2002:a05:600c:a0a:b0:4bd:a2c5:1baa with SMTP id 5b1f17b1804b1-4bdcf8abc58mr328695165e9.14.1798466637628;
        Mon, 28 Dec 2026 06:03:57 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm320976525e9.2.2026.12.28.06.03.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:03:56 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [PATCH net] vhost_net: do not busy poll a virtqueue without a backend
Date: Mon, 28 Dec 2026 16:51:19 +0300
Message-ID: <20261228140258.290752-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vhost_net_busy_poll() disables and enables notifications on the paired
virtqueue without checking that it has a backend. The ring addresses are
only validated when a backend is set, so vhost can write to a ring that
is not in use or was never validated.

Skip busy polling if the paired virtqueue has no backend.

Found by Sashiko. Reproduced in QEMU with a backend on
the TX queue only: used->flags of the idle RX ring is overwritten without
this patch and stays untouched with it.

Fixes: 030881372460 ("vhost_net: basic polling support")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 drivers/vhost/net.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 2adfe3678f76..0be4981a344d 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -566,6 +566,11 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 	if (!mutex_trylock(&vq->mutex))
 		return;
 
+	if (!vhost_vq_get_backend(vq)) {
+		mutex_unlock(&vq->mutex);
+		return;
+	}
+
 	vhost_disable_notify(&net->dev, vq);
 	sock = vhost_vq_get_backend(rvq);
 
-- 
2.43.0

