Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749112;
	b=G71G54KxwQzF6g4tFq3DPyFYEz/i5RwFf7H7B9dS2TazYoBrTaqipyLfImFMmLLzZk2L
	 gj1PdG6F34vqeyxUy3kZomryG57797SBqfx/KJ7llwbM0U945+dG6YwZaW39soDoEPkSN
	 OSI4i9HZRzn11XOfc8HLUpalEX3kaxCaucIvuHL0RVkK3CBGoRIoN2lpLdXRJ/nQ0NXIl
	 FU/9uqOum5OjHpLZm0ln+UT1dnLv2bUNzkQAgddV4TvYyk0sSoXh0dLuOr8UkJYFib14i
	 COyAbZt0+w+f9ZSetjyvYBYbVxLmRR856bhavJV5k2cU6sRrYo7X8gJpwBu/N1ttLvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8Gf6343huZk51XZNX/qWnzZir9Ic1XoIr3GwjNCkm3c=;
	b=cX/pv4TGCxhwRBLlKbiZHopkNDedFika4/DKYd9qjLTkZVWrB6NWO1ceOaA8AeuJoxkZ
	 sKEcr9PvIn/e8fxgaITWree4rGTNnbLWwM0JUdhQbpdDas6UPxSWfuoXmFNjSi9ipSnZl
	 hgbcY144NuHN7yT+pscXf8fSMRy3jwX4JjQjLW6VLgMkIRCwqOoyHLJ9Dfg2qkVx2RyeV
	 JAPyznPYbLgobfl+ZTX6FgQkQzz6pl7RNrwgYbnpGuigGLWebhHdyJ8YGjeLrOvMVp8OV
	 gGGC+X2TvXtzYjU2MaX5oj6/XlcZcVFJLKVUe22zm2h9z8T0tX5jcsLECBM58kxdRkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddxTrYEe;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCDC606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 20:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBCDC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddxTrYEe
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so3674437b3a.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 12:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749111; x=1799353911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Gf6343huZk51XZNX/qWnzZir9Ic1XoIr3GwjNCkm3c=;
        b=ddxTrYEeiDHorTqfHZXsToftaDvBgTH5p01yozrMUKc/opWWoPanxAOO4mIUFRnPKh
         +EOWRGHT2T89t087tcsBHiAwAwSmK8ssA44Tiw6IlV9sWr4sVWSBU+eitMvW68hamEm6
         MF3lD4K1tODWdUxDB6N81GA+VJGlBsoNQy7dy11eDPSpuwsgROw3ZcFKymQLGYjaMmmb
         U6d+tis2OQVTxd/CNSRxTy0xgpqPCm/Kl971di3d5J77psKu6vKxHFNboQvw+FfBY5MC
         CEk9+6EY1VQDcP7S/Mom+HG985W701LjB4QjyYMTeRd7dfRvzYoqvrbz5GDMjwhPrNUW
         1L6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749111; x=1799353911;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Gf6343huZk51XZNX/qWnzZir9Ic1XoIr3GwjNCkm3c=;
        b=tRWCu44dNB+6XRrDHCJT5EGIK7QAi/SBOb1WBCISI5A4ut5/9Uqq6MmWU6MQUcoLlx
         4N1u80aR2LbAFAgU6lPa0RQks+12hezhSRkZhiEdaM7flEVAf3aoZYzkUzBIJSKAKbgd
         nRXeUrx1lj4Du+g4SKdSpokg9suhXuxjrCmxYhkuy7QDnhomPdgAXtsbIje9LpEOD4wB
         YKrvkVAlPUsafBprrx4jnptwFDHs/OzjxegrBHPuWNlW3naWGg8518HREbXr7r7n8L4G
         sZ4dNARitzn/5aRdAgqHSsBRiLdlsubzmWEuugtF20FKDV52h5vY5tzrCGfA3MNUZviw
         RLhA==
X-Forwarded-Encrypted: i=1; AL+hErE6ij4YMeD0KLuLkwqOIJPaD7Va8QsxQDYmtP7EzWcVHqg98SsvBG/dI/OcM9n71kVBiCEzr+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpL6TjbY7vMsKOVC68XtLtj4KXeIho5+lb9nSjgNMhn3+yzuZQ
	SZ2AeMraPMQX8QII/an/PoCEjEYr5KNtRgZ14njfI9joB9LybhFqlyQS
X-Gm-Gg: AZFdTZdOW/slQvFNVQT9JViEMgQ3Z6xYaPgZfffmGfsY+cAZeaigdkmSeuroT/MApe3
	VIf9lIyI/IW5vpsTiygZZKZ/fzX23VJD4gAoLVxOygBQYIuexNYkkm3b4BlxgEDkqUtlOwdo8sc
	hoq4pEernEusPDM+GL2zBjHv8NQZO2ZrcPZbjgxHrNS8ZSUI9QbPdQE5uhcYE0DpMh3nvJV1vNF
	om538TYkh6vk/04WhaAeDZZR6Yi16ZQF6vV/sHSTMBeDCOb09Tm1Wl7TqM6db8FhYiNjeg5IDfP
	62AJa9n6hzSMwOE2oynswbJh0bD5QgW1zbJV56mFIETT2GGh21VzxuvXreMqEnLW4CW/DGg6/75
	efVENHrLIYjJzexjCyMjGN72XvXkoCIJcHfqrclN+MPezsOJ/LTC1vdeI4E3YrxQ3Wo9ZHEVL1A
	irWjidsfAP9gZRXDnox1QxU2WaJqLo2N9HrNfFzzgrM/wT0lwYkGa4mKy8bD7y0xaZOtS6hpcyv
	LtTMb7avw+HSttvtFhcweZ5xb8l6Rbibnd0LOtNvkKnUf6bmwkL8mr0Oy0w9FW1ffjV8sSM2h8p
	rHjqwxJngGebA0Cb9Bc24tC5qwQh9NtH0kM=
X-Received: by 2002:a17:90b:4c81:b0:3bc:787b:30bb with SMTP id 98e67ed59e1d1-3bc787b3225mr11428575a91.42.1798749111055;
        Thu, 31 Dec 2026 12:31:51 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm26516102a91.6.2026.12.31.12.31.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:31:50 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Mike Christie <michael.christie@oracle.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] vhost-scsi: sync RCU readers when freeing workers
Date: Fri,  1 Jan 2027 04:31:45 +0800
Message-ID: <20261231203145.3228893-1-0xbeac@gmail.com>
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

vhost_scsi_release() calls vhost_dev_cleanup(&vs->dev, false), which
skips synchronize_rcu() before vhost_workers_free() destroys the vhost
workers.  A concurrent lockless vhost_vq_work_queue() caller can have
already fetched vq->worker under rcu_read_lock() and then queue work on
the freed worker.

Pass sync=true so workers are only freed after RCU readers complete.

Fixes: 5efd97e6f0c7 ("vhost: synchronize with RCU readers when freeing workers")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/vhost/scsi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff0..62c4a0e 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -2448,7 +2448,7 @@ static int vhost_scsi_release(struct inode *inode, struct file *f)
 	mutex_unlock(&vs->dev.mutex);
 	vhost_scsi_clear_endpoint(vs, &t);
 	vhost_dev_stop(&vs->dev);
-	vhost_dev_cleanup(&vs->dev, false);
+	vhost_dev_cleanup(&vs->dev, true);
 	kfree(vs->dev.vqs);
 	kvfree(vs->vqs);
 	kfree(vs->old_inflight);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

