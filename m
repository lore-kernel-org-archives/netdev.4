Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231895;
	b=Z6VHR/Mwy9Xiqzcb0viA3eBklm013xCgS/49TrtPdciL9/yvVrU3laFay3a7M3664BvI
	 kEAbKOl2I8c5vIBO2Xy07SwnX4YToV1u9S84dKxlOxIwjLDcBM08tIHuNTR9xiklG2DMU
	 s2AGGx+bgUOsFRmIpeyRY84xACxLq2Ls2u+/3StUC3ECsgAxnKHHNlOekcpoVPnlScNQl
	 GzqNltATt70P6OPLhxFhwuNgIIv05pBIhaJjIIfRYVAE18saSzpXBVIli84/YA0dsjKYS
	 FvrS2oZnj8E11f9Kwx1ItdxfxPSCyH14jOtPPcK6E6BKt946lgufQWwZJX552vsZgvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hT9sThw+AIJadd4+vuegSqoJ6jchB8itQ+nyZBvPxYk=;
	b=aMMABK3EHzbjXDswlHyjDisjnf7agH0hVk5y/WDSS1aA4aeS6x9nOaAkK2QTbtEEnZ+B
	 YWQ2YqnRBgE4vpuHA9zMboucX5k8VCAaqAYVj44/vPrEXjwW3oLfp3q+8ffbk3eIwp1/3
	 WAqqq6LLWkPiU7H3qjWGhYS4NH338yRk1+7/I/DgaXHKKwzjFYUyk9fLoVmmk88L9CFr3
	 kWtTYGKK3LqFwujZcwLKRlJQ1/f8cUWgOIg5FZLoo4W4TULsC2GoftJGsiWUWB8owaDcG
	 mX3KB0M/sz7XFiZyz642stgexhDphtOxzRvJD/HjCKqCetjBD/gpz7mUyBuyRCrosvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bh+3OIxy;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE01606A327
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 07:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EE01606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bh+3OIxy
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1360656b3a.2
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:04:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231895; x=1797836695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hT9sThw+AIJadd4+vuegSqoJ6jchB8itQ+nyZBvPxYk=;
        b=Bh+3OIxyJMMt5Bm/Q47J0BZ1KyxE4tKLfv3JUnJYsJkxBLm8Qui/dG1JKXAB8CwOVW
         yWEGIJlCUwPQC5YSREUAhoRrY7iqFI70jvVl0VtJsrZ4g6f1zV7X6oZXQUXmgBMboqqD
         uuZny5CEzzJ4fFV1z016lbgykqkzLv0kX6s+yFsu73NdNrycrO1guipI4Mt4zDVMvkFx
         h8RfhWONAKC7afWV4fvqApTMVBrqwJtdXn2yAEik/U+k7CMuOFI/SkwWl3qfcwfqtl3V
         TVJ5h9gMUDfdzcC1GlKWgbYqmbeSMAuHw04LjJBf8ysNToia/GJQnaCM2IAaKjHWhEAG
         X69Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231895; x=1797836695;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hT9sThw+AIJadd4+vuegSqoJ6jchB8itQ+nyZBvPxYk=;
        b=wYhiko3njclERW0TK/AJMI75ssVCa2lo6dQiQMH5m3Np6sfnMERtBuk4lWoQ+lLMKN
         DgS+YpE/vvOM4v2a56uYPuT/Gi8KNt2W4GNtffoZdrMyPDxmA5LKeL3hHxc6bc12hXSC
         mgFAfADtczGzbnLL6r9uA22POiLB/RjhX/HwN+psaEEYBi9X1YUGoSOjiw/W1OK7DJaE
         iTzJmOoiSInhgVPpGozFaSbTwKgd1jxo4gsivgalGMPvAaNPx0zMVxH+Y1XFqaS4COqh
         hpEMR3+uFRYf6rvzecCOeZ8YrkHrUcIPdSWbKzJGRk5pWaeMIlpS+Ht1SrTGz8j5zeVw
         9Xww==
X-Forwarded-Encrypted: i=1; AL+hErH47mmfVhk/X3F8Ai3aR3GBfqqpxYBE+jdsFlYPWJWBpHN4NylOjdA+QNM2wPX76Y3Aqss++9A=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7NBXZjMaT8LT8bOaC1dqSzMM7yRrZ9XpKvaAFSmGGpN7mYyQv
	wLCoz/CsvoaVoChtvU39bi7SKcg2B1zkrS/8oJoshpw1RWz59Xm6tdctCgiDEUAu
X-Gm-Gg: AZFdTZfTiwHGdYfSP1PS+7+454Pb/H3cvNd1AZplIX7BO2YGvPc/CVZFjUD5xgYi7N+
	d0xxYRXE+0Wtw7P0imWqPX/F5tq1wrhadnkFiFXATcGAlvipEKHiKj9+meMCwalH4HZZP+J1pk9
	783fAReLqlEkjcxOc5Yi+XKKsxU/MbLDuSN6s9quDzafCYh1akIU6N3kCa8iCawbxzPIKqBaEja
	aHWe8DP6j2+z1MIoJ0HN1AMebcejO1W47cN0XCynCdidclYuipPt7sD70G38B7aliBrrNSQrwWT
	tE4VWNBUs3P71KrQ1TMe0rkYeC7VmmF0lr0ObrzPzxN7TygpFB/bSq0LcUqB21qHJYvxfEfJp7d
	e8GgD+sM2RONN+QHe7y16PJdNo7e05wNK9yfuCBR//HF97qbleSdXm0YTk4H+7qXhg64eMVAO1J
	fLy/YDnZt5EZOwL7cnVcxGWDeR8RALqiiZbgG3XtnAtPueNXmcbX2yQgUlO4vm4/e8gMw/cn5VD
	frZHfguqEmYa+Eod4G0qH4yhCJGEE2T8+IP+TLr8n8yx2mXEu1yIyl46+cpvI9tdxzHHGzA08Mj
	06SVyqx2bnkMBwmLs6qhjEOrU0+HaL6MHMJOFbtvut1I2wA=
X-Received: by 2002:a05:6a00:b47:b0:8e1:8f12:314d with SMTP id d2e1a72fcca58-8e984bdcbdamr3985028b3a.20.1797231894173;
        Sun, 13 Dec 2026 23:04:54 -0800 (PST)
Received: from dbg-srv ([188.253.12.39])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44d93828sm2708449b3a.31.2026.12.13.23.04.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:04:53 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Mike Christie <michael.christie@oracle.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Asias He <asias@redhat.com>,
	Nicholas Bellinger <nab@linux-iscsi.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost-scsi: reject duplicate tpgt entries
Date: Mon, 14 Dec 2026 07:04:10 +0000
Message-ID: <20261214070410.14505-1-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Different configfs TPG names, such as tpgt_1 and tpgt_01, can resolve
to the same target ID. When both match an endpoint,
vhost_scsi_set_endpoint() overwrites the first TPG in vs_tpg[]. Cleanup
then misses that TPG, leaking its configfs dependency and leaving its
vhost_scsi pointer dangling after the device is released. A later LUN
link or unlink can access the freed device.

Creating tpgt_1 and tpgt_01, setting the endpoint, closing the vhost fd,
and linking a LUN to tpgt_1 reports:

  BUG: KASAN: slab-use-after-free in vhost_scsi_do_plug+0x44/0xf0
    vhost_scsi_port_link
    target_fabric_port_link
    configfs_symlink

The object was allocated by vhost_scsi_open() and freed by
vhost_scsi_release().

Reject an occupied slot before taking the new TPG's configfs dependency,
and use the existing rollback path to undo earlier bindings.

Fixes: 4f7f46d32c98 ("tcm_vhost: Use vq->private_data to indicate if the endpoint is setup")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 drivers/vhost/scsi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a7a7..d2548a7f2f7a 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -2121,6 +2121,14 @@ vhost_scsi_set_endpoint(struct vhost_scs
 		tv_tport = tpg->tport;
 
 		if (!strcmp(tv_tport->tport_name, t->vhost_wwpn)) {
+			if (vs_tpg[tpg->tport_tpgt]) {
+				pr_warn("Duplicate vhost-scsi tpgt %u for %s\n",
+					tpg->tport_tpgt, tv_tport->tport_name);
+				mutex_unlock(&tpg->tv_tpg_mutex);
+				mutex_unlock(&vhost_scsi_mutex);
+				ret = -EEXIST;
+				goto undepend;
+			}
 			/*
 			 * In order to ensure individual vhost-scsi configfs
 			 * groups cannot be removed while in use by vhost ioctl,
-- 
2.34.1
