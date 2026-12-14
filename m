Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232437;
	b=ZO4YY9mcKXwVB5iDFMJh8YzLO8otr9+9K8zCIl03RJi6tlj53R6zv11a9TDWHkFGuzHf
	 69P46BK8XIvmm35MRJvdhBoJa1ues251fvIWUX9HHi/z888ArEyJ6gAbWre2z2g7oEB3R
	 Jhf21ncv8dL9SPmC1z6mlanp2zEWfKHP05hR7jpGCcmXdvUUf+nPITuHDakc9/c8aioWb
	 YZd7OwREe4QPs/71dqPTZkYfYmRa34DiqyV1B8AM7lxH/aSlBfSanBKiNtmHgLwMZDhDo
	 PES8ngW0CXWnXuWpO5uUju93lwKTH30yfgXSSDdm4UPELx6rlAHyJ2qqKpUyjergCfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lC1awUuLawY2nI5kYJ5TMP+RhcUBXa+pGSqzpb5spfI=;
	b=l0ivJxAxHhxl2MW9mC+AdJzxW3h5pu8vEzVKKZyfDctb2hkRRyyE9/+aQxQK57FR67Y4
	 QOhqMTKZ5cu4jbN0tGUfzV8tmPk7Trsdn5H3hqwOjZfXKk/KAGvDEtZiNDfpTkk1fporh
	 WcckJo0lmhG+V0Ox513HzUT9pW5dflHm5IJewKvawp6IkYa20V/ZV980iJDGG6OyNp9g6
	 r/csy3Id0tHgxejDKP+ahFbHUPYcXcYs/WrNd9IX/ubunCK8KKfDbTn6/hBImKjjXedgx
	 bdOqYyvLYnyK+lbSInoCAep+YA4L9PNAgA0330Z85TpTNV443b2WYXIEgxFXRaUqvNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUAYv4El;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC3D606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 07:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC3D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUAYv4El
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so1255108a12.2
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797232437; x=1797837237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lC1awUuLawY2nI5kYJ5TMP+RhcUBXa+pGSqzpb5spfI=;
        b=xUAYv4ElHciuVjJzOA4OlSrLBpcd1IOonofwGLZnYD7hpZqD0I1DmmTf9mpw4fOxC1
         uy2pn7SwcxFIvrgUHatsqPKSsBvi8eYB05/s0eOuJOlMwVXd2znrZfbmeslVkujQP7F0
         Ep7rafBEP6jeEWFRNUeSPPn8cVbOkrmRJ2h5IvN1oM2D/EccNtLlOOj57Qcmk29Z9zoX
         laKHvpWE3ck+mHae0QJ2K9r6yZ+38Larft9MNNMkHwRSiKAMmqlQL9d81S1oJ01QIZls
         fXC+h9houxVWuuqzZMqjVhdl9O21IJ7FJX7TJSsWdo7fKjmjUKevcpYrED59oCDWQEw0
         otIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232437; x=1797837237;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lC1awUuLawY2nI5kYJ5TMP+RhcUBXa+pGSqzpb5spfI=;
        b=JNYO9jHb8DyL3MwibJF1+PZC2NSmW7zhmv4W3YX661YgAO6tRTAg3Nj1LDfvXxkVJY
         +rc2ssB47MrQ/t7dg0PZD8qhWT4NzSOxL+p6LoSKK8svoa+TzyijRzT3Ecr2D2lLv6rb
         XXS+EkZrZqh0O5H1cEgqypQ7HrrJB5/v05xMQEJZDXNEdM72/CHWMQAJlAAdOWhqBIEH
         fVYdC4HfZ2Zekz5sH3dq4t3kKs7RZPOnspFII07GO7dhpt3ZWsoTlAX/eowJ7UqhwQaI
         +JgclkqBl7mRIOaOnaBXWQVZHg7SHz62EBYSIgc4BZB5GweOSyiA7SKEFiAKdB0S+G+V
         uWYQ==
X-Forwarded-Encrypted: i=1; AL+hErGasUmxUOwppUPUmUT8GtNk26N5eSugaShv8khu3iFWTx+8gd2xw4LlM1XsSxuD+yQRyHJBJH0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rw+FVk5AK6ZzYBXDAKpQqXyXuvPbHA9e63WKhFikMJG7TaFS/
	QHtvIl1ArTTmk5DSBMADnxsRT/SMDszh842KFicWx7JOHiMs2fwOLp89
X-Gm-Gg: AZFdTZde75/xzCM5wl9UzqZQCD6Ai4YfWMqgzz5kHFljRoLkBaDMv3v7lrT2lx0CfPV
	wlKrgvNkANk1YbSXT/HZWN2jh5mAPuFiW69l91O1rI/5aAE+/oWm9/gaymMwwnIg7JcUXgu6eao
	cdvKoKYvFMwRbVpuQgOdwmOxthaRGdcW77xs6c0U3uxUL7hWTfuzyaTQr9ZWMGbTlYzZdg03U3T
	s7DFCPOX9G5QjwxtzXwbYshVpDsHtuJ0iIDdDJMJ0Y3v9P8mRnuXzZ2vGabs1ctcT/7AreisMQk
	KrNMprguLHc1bFmCpjDu8t3L2kCmUmRYZu+rvL7iBrYR3zjFZeAGA0+4tDl/aiCe3cSryCFbysU
	dGJnr+SOp5dEMRhxnU9NfHJVmQnX4me7oO86zdju75BIhiBo/OP6BjBYnXb71KN4U/8IyXluWfw
	UgbflFhO+vm3YsIbAa/kdUMHL/007fHRzwgbzYCsr5U8DFBdCk+Xhyv2vDHllVhC89CTVEBk90O
	FdSWUaGrYOuf1Jkt+Hr7zw0ufczFWiLFHdUB4EJLe3psGx1tnwXA+7bXifkC8AHNBq88TzgvTyz
	dY/c/95zBfR3XZ6fkyG+F+za0TY=
X-Received: by 2002:a05:6372:45ae:b0:3eb:affa:32c9 with SMTP id adf61e73a8af0-4233b54e7abmr4739786637.0.1797232436226;
        Sun, 13 Dec 2026 23:13:56 -0800 (PST)
Received: from dbg-srv ([188.253.12.39])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbe43d4sm2546760a12.20.2026.12.13.23.13.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:13:55 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Mike Christie <michael.christie@oracle.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost-scsi: avoid empty entries in the bounce SGL
Date: Mon, 14 Dec 2026 07:13:12 +0000
Message-ID: <20261214071312.15129-1-physicalmtea@gmail.com>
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

The misaligned I/O fallback packs data into bounce pages, so it may
need fewer entries than the scatterlist allocated for the guest iovecs.
vhost_scsi_copy_iov_to_sgl() still fills the entire table, allocating
unused pages and passing trailing zero-length entries to the backend.
With iblock, those entries trigger a warning in bio_add_page().

A 512-byte WRITE(10) split across 257 misaligned data descriptors
completed with response 0x00 and triggered:

  WARNING: block/bio.c:1052 at bio_add_page+0x1f8/0x3e0
  Call Trace:
   iblock_execute_rw+0x3f5/0x7d0 [target_core_iblock]
   ...
   vhost_scsi_write_pending+0xe/0x20 [vhost_scsi]
   ...
   target_queued_submit_work+0x56/0x160 [target_core_mod]
   ...

When the bounce buffer needs fewer entries, reallocate the SGL to match
its page count before filling it. This also puts the end marker after
the last data entry for target helpers that walk the list with sg_next().

Fixes: 5ced58bfa132 ("vhost-scsi: Fix alignment handling with windows")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 drivers/vhost/scsi.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a7a7..1a8582a3ca41 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -1090,10 +1090,26 @@ vhost_scsi_mapal(struct vhost_scsi *vs,
 
 	ret = vhost_scsi_map_iov_to_sgl(cmd, data_iter, &cmd->table,
 					cmd->tvc_sgl_count, false);
-	if (ret == -EINVAL)
+	if (ret == -EINVAL) {
+		unsigned int bounce_sgls =
+			DIV_ROUND_UP(iov_iter_count(data_iter), PAGE_SIZE);
+
+		if (bounce_sgls < cmd->tvc_sgl_count) {
+			sg_free_table_chained(&cmd->table, vs->inline_sg_cnt);
+			cmd->table.sgl = cmd->sgl;
+			ret = sg_alloc_table_chained(&cmd->table, bounce_sgls,
+						     cmd->table.sgl,
+						     vs->inline_sg_cnt);
+			if (ret) {
+				cmd->tvc_sgl_count = 0;
+				return ret;
+			}
+			cmd->tvc_sgl_count = bounce_sgls;
+		}
 		ret = vhost_scsi_copy_iov_to_sgl(cmd, data_iter, &cmd->table,
 						 cmd->tvc_sgl_count, data_dir);
+	}
 	if (ret < 0) {
 		sg_free_table_chained(&cmd->table, vs->inline_sg_cnt);
 		cmd->tvc_sgl_count = 0;
 		return ret;
-- 
2.34.1
