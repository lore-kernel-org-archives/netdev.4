Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232288;
	b=Tj5j08uMr2Ue6ee9jQsYU4Gu8saea8BkWjxg9ZOSFQDjD8+tTNns00b9XBM0a8TDzXEJ
	 AgnR3CGV2iWCn8Eednf6tLqcQY5j+fEqVGY2Qrsue7iP6OojASOSXL+gsS0NNQnOqeKWO
	 qZeHo2elHhRfcul3RT2QrBDaJZnNumMxnnRQiXEPa4YY9Sdm7jKVo6xXOWbqtrBKTc7Cq
	 HWY5bJWNC1v4NWyXCfGbLSNqmPUKa/IqLPVGG8+I0CH2WK5W5EEjSVWUYrUvRuhUAgur6
	 k/4sWajmXE40BZtI1atW0DrwT9wYtsp3QAhxjZa+9up49Fdc3+eyJTa7P69Lx61usZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YkaInh53hULRj5E819F8vqupIOAnZSqShqrHwn+pFIg=;
	b=Ip0+cGD8p7A4tnKde7uoUxNzIhcfh0Nnik08okPTAmDy810z9RhIF6cnBLJm3BEhrHGn
	 3QC8gRWJKyrT8pEJYEVOJR+Lw2UlzeBlfRmtqp4RviZqIEiZuJ1cXWgq2CrlLQq0OVmID
	 oN31hsJdbuAojV42PvR+srwQsMW2EgkzCIW8p+3eW4u/7PAbY4TFkCfYIZ+Q2tONij4SW
	 NypOs6daXyGP+kwtezH08joOm4I2XHrLNPBzFF9RIKeSTytK9Sq3fbEl6nYBhKH7cVYmC
	 xH70MMKd819Fnt/UeD/emmfgyc75syYg+BDwEFp5YHF2vYnOam9CheoOgy1Q3FdTdmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OaDpOJgf;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A64606A327
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 07:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03A64606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OaDpOJgf
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so1771047a91.2
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797232286; x=1797837086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YkaInh53hULRj5E819F8vqupIOAnZSqShqrHwn+pFIg=;
        b=OaDpOJgfk+TaIsNSWmc+rJR3+bXbtg3ko8usRw9gyc5daLUvkifDoz2eDtOWHZoRyS
         w83WJkYiNicXNeAzgpZxeWHxE/OYDvXBLRUvzVRrlQ32i/A3i5c3QhtjSWx2E9nYduGH
         eDm6qQZKHCgzExo/22wU7zKs5e1WAx/VF69trmpbzGC8Cv/zoBvripszUZs9/uv/J+XI
         kWjJStwd41b0VlMGlyjdcOM1Ns5hudVExCqYMuJ5xXHLcgKlu6DXmnO5Q9nCWBuJ3JCv
         gxZ02MpEvgZ8MuJQoiqOz2OqWoNrbP+huuV9s4sro556VGsqrY+MTimKGNa+YmQ1YyBm
         byrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232286; x=1797837086;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YkaInh53hULRj5E819F8vqupIOAnZSqShqrHwn+pFIg=;
        b=dYZ9l7EzLMC7eDKIuums9X/taisFG5fF3PkTzGxGEDiXzf1CGWCZaKw2pG1YBJTR9O
         c0QzssAT2DtOG6hAC29J/rOv7s/MrwGGMiD+wFQYKmC+sNwGzm0HT9bH4YfjfiJMi3ry
         N+3ozhWHn+2AvGseVcF0sMmdYXZUmRYKJG+t2ZH00G11WVAfTX9uheIRtnmQ9lBApXOF
         91hlLVvPBKIPKU+JNAseGlXvNK6W244mQbfXMsAPWWey3/6+SVHlC9YuuulFOk/ryjtp
         g62hDlI6zzkI4eeyi7/Y7jNVm3CczwVJJpRY0G5KyFkuxNByM3ofSCQABc7zgI8fDDYh
         j3Vw==
X-Forwarded-Encrypted: i=1; AL+hErG3ooy80GcTgD08hG71iNgj06X0yeVGVJQqZh+Ki92RxxjzLZDltfA+dk8kes68jruFGzrKtWQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAJctuUG1Ya+fvFxjqtFdw2mjGMCWS6eMMjRPXDuVWFiTChqFL
	qVuuUB0ZitipUVTHp3aiOSSwIQyE0Y6oI3R3uCBe+NQVyift1tN347Pp
X-Gm-Gg: AZFdTZe0phgs7+snWWMZX176tl1lipbycJX+q2OxpBfyKnp9f+7SAponWlOf7GOH+Z+
	oZsjQ0RJ0bpYg1BYg20z4NHP2RyGxnKCrVjOKXZ3azAzx1j2BUFxPR8KHCsJDFNyXuf3hWMbyqD
	KN428/k8Zp+Na8HLG7AoaurzHAmCafrqDM7zXgIgZWDcFTooTSECxkncQ3au/JV1+4t9Ott3SN3
	cfZEFLtzIWIYIoTSfQl7NlCkLkd7fo/QMKiNzSu9Lh7PfcP3Di9GcRzSxZKRyaermqdZJyVZpvw
	G16o0okZh6b+f9JVOjOaZ+nRf7Ffj1u0LJMxG0qDLZaumdWk9RIrReEnFTJJzSaHc4PpdG8CjHX
	WFmOIhF+UHOoqfXhFslQ0likB22L3bZ6SuUwaeNl+mRtYZdr4Adm1ElNWWH8gmCkaAUW0PTcOhR
	NxByfoUM42AOjzzcMmr0lNJiSbZosVMQ0Yx1Kky55S8+ea/k2lAEdkmCvnXd6wsluOEHisdf5B4
	VQaiA0Jx0ja/WdW6OYMOcnXw13AlrfZlBwA8tue7k4tSNG5o9T/buIsn4QM7JHxFTBRiBjB9h3O
	1aHUuMwVPkI5snk9lWlblasWgA==
X-Received: by 2002:a17:90b:5583:b0:3a4:f8da:2478 with SMTP id 98e67ed59e1d1-3b8ea002959mr3892757a91.29.1797232285620;
        Sun, 13 Dec 2026 23:11:25 -0800 (PST)
Received: from dbg-srv ([188.253.12.39])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bededf1fsm15653582a91.1.2026.12.13.23.11.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:11:25 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Mike Christie <michael.christie@oracle.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Nicholas Bellinger <nab@linux-iscsi.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost-scsi: reject data lengths exceeding U32_MAX
Date: Mon, 14 Dec 2026 07:10:40 +0000
Message-ID: <20261214071041.14946-1-physicalmtea@gmail.com>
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

vhost_scsi_get_desc() sums buffer lengths with iov_length() into size_t
fields. vhost_scsi_handle_vq() subtracts the header size and stores the
payload length in u32 exp_data_len.

On a 64-bit host, a 4G DMA_FROM_DEVICE payload makes exp_data_len wrap
to zero. iov_iter_init() then limits in_iter to vc.rsp_size, and
advancing past the response header leaves an empty data iterator.
This reaches sg_alloc_table_chained() with nents == 0 and triggers
BUG_ON(!nents) while vq->mutex is held.

Compute payload lengths in size_t and reject values above U32_MAX in
both DMA_TO_DEVICE and DMA_FROM_DEVICE before assigning exp_data_len.

At the BUG_ON site, nents was 0. The observed stack was:

  sg_alloc_table_chained+0xae/0xe7
  vhost_scsi_handle_vq+0xf97/0x1857 [vhost_scsi]

Fixes: 09b13fa8c1a1 ("vhost/scsi: Add ANY_LAYOUT support in vhost_scsi_handle_vq")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 drivers/vhost/scsi.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a7a7..99246a4d1239 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -1372,6 +1372,7 @@ vhost_scsi_handle_vq(struct vhost_scsi *vs, struct vhost_virtqueue *vq)
 	struct iov_iter in_iter, prot_iter, data_iter;
 	u64 tag;
 	u32 exp_data_len, data_direction;
+	size_t data_len;
 	int ret, prot_bytes, c = 0;
 	u16 lun;
 	u8 task_attr;
@@ -1451,12 +1452,24 @@ vhost_scsi_handle_vq(struct vhost_scsi *vs, struct vhost_virtqueue *vq)
 		prot_bytes = 0;
 
 		if (vc.out_size > vc.req_size) {
+			data_len = vc.out_size - vc.req_size;
+			if (unlikely(data_len > U32_MAX)) {
+				vq_err(vq, "Data length %zu exceeds U32_MAX\n",
+				       data_len);
+				goto err;
+			}
 			data_direction = DMA_TO_DEVICE;
-			exp_data_len = vc.out_size - vc.req_size;
+			exp_data_len = data_len;
 			data_iter = vc.out_iter;
 		} else if (vc.in_size > vc.rsp_size) {
+			data_len = vc.in_size - vc.rsp_size;
+			if (unlikely(data_len > U32_MAX)) {
+				vq_err(vq, "Data length %zu exceeds U32_MAX\n",
+				       data_len);
+				goto err;
+			}
 			data_direction = DMA_FROM_DEVICE;
-			exp_data_len = vc.in_size - vc.rsp_size;
+			exp_data_len = data_len;
 
 			iov_iter_init(&in_iter, ITER_DEST, &vq->iov[vc.out], vc.in,
 				      vc.rsp_size + exp_data_len);
-- 
2.34.1
