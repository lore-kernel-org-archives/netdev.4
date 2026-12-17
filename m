Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534671;
	b=dTLIjqETuhm+9ZXxJ/9P3UD3C3WB/X4TPwnMu5inLlCwUcMTnXnV9wKYDRZmn5Zc1B3a
	 FBAk67w36f3ZIqMI4CaITXkSqfGGyy0qLvJ0zSjxBSUPppxwNE/4TpsGXxvhuQtLnlEM3
	 j/UoC533F7rbXHJTtI9xodPtsupMVM07iBxlusq2ATf5jlTnm/YgTzo82vEZxFGcOZFue
	 8aLJBwIv9YjM25j4KVRmH6xWr6vA5lUk0JivdnHf/kt0RKuq6VXQ+cqTMnRm6Jp9RVn9v
	 hen8owokCB7DZz6OJtdJITFcchMXmatbCLN6L9BsZZ2Hx9gR5g3wmk85TCuswm3iq7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BJQ2+o/lBP6+1MoEJieZk0FtzO9RR61uPmxSLNK2TCk=;
	b=40/xf3SGn+ykuNfb7nyo8Ay0VX4ekROwOodEff/CFfyFxg1aOacgqFRvrVnLzbqkEsG/
	 NMw+SA1I4hyF8cQBPrK1saBLmJS3T4awmHjNluUPB/rp3b5fGL7PnNogWyiQfE4FdWcy/
	 lnQsRsVmSOhn9KfcqYF/XgrRAJRSpQ70NEtma805i1o57utoCyQjtLhQG0CH1LKzubhnM
	 teioZZpHim/UWzj+kgp2CDK0dqOt8UwQY5xysDjPLDN9d5TZ+MXffuddQHZd9Exw6bmDH
	 b9C/iLvjiNYctdPLldtLd2IJ2lLwJHKjToUlFMbI2Uvmn7wVzMk57dB+K5NGSXUYX4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMSirU2T;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB6AB606A323
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB6AB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMSirU2T
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5364d86f7f0so14921371cf.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534670; x=1798139470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BJQ2+o/lBP6+1MoEJieZk0FtzO9RR61uPmxSLNK2TCk=;
        b=oMSirU2TfnlgvoE9A6/QGvM5WoA5hOwlxH/dYkVd/yXPxGyeIm/Gnd4iL3IiSyUTsE
         E/LtuMee6fh7tGju6i/fia6MoCqIpuq7cku9laEukvlCI4o08Z4KnxEwYoEj/oty9/R6
         dNRMbiGzTKlMRsw/1YXIpqVRajqIKIcNDL0fUonQDq4DXO3CYZgCDSwfrIbynN8UQpkp
         K7NHDfM0pCTkRNFrefFKdYQGNRFS5+3Xf1woP9vK77qDOgoEuRgasqOdu3RmvFdBu/2S
         swpqdn82HXolHDnNDXzIesMHPmWeslnYYnojl0S4EZet6PAhwsaQ6mR+IsSXA03BMaW8
         abXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534670; x=1798139470;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BJQ2+o/lBP6+1MoEJieZk0FtzO9RR61uPmxSLNK2TCk=;
        b=mErpgH4u1bmXWNq9z2bxYHGjO63Hjt85ib2ygdKPtT1FnvlNICktdEovLkB0sauSOd
         yla+tzrvfpc1rrDdbjv+P9pYaSqFMwCp5mKLfrYrB/+V3XLwv94PGFkm+BlPwvDm4QTK
         aETdYkq8LrU1v3HUgurSU6c0bnQTpAci0A1D/Lh4NACjxh/P8UHlMspYE6mC1VcN9UoD
         W+XhQdCb4ENp2yEYBrX+9vyCBrKIZ7oTffAv+TdsjQChgxHv/yhI3jdPYgFliHNAcz6y
         lLZBC2hCAbNPEsl++QZSVDxBefdqI9eIvtaaNfrKChV2x6xiMeKh0Lwbs2waCR9z46Zu
         Uinw==
X-Forwarded-Encrypted: i=1; AL+hErHjeXPZtTGCkV2RoYnXlrcq42uA2MCDaTv3rNX3EnPaA1BTDSGhsi2GLdgMI74riT3cvFBfnLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaCQ2bx3W7x336XYHicLHAUUA9RSgCqwAt5khxw9k4iKib18uw
	pwtd+N/5Oq5IpDzuWQvXoNzSge+yd7qaO4r/9RhK8pt2pZdnhcexX8it
X-Gm-Gg: AZFdTZduQ/Bq9qQ+33cXZ6I/GFrlzCxsLrsjzWdk5t4PeObPGzazs7E7duyeFT3hFNr
	EhUqBzgkjGmMlu6nnuRx2fiiCYVDx8g7PRMRp1NtcbkoaYpw9BbwmgDwfTfjnvfOmjzySZAJlb4
	rtWH4/XOtuyzxqgqMyHa0yWm0/PDfJQunj8VZM6pgbzdT1cR2C/w+WrC4qpFhX0oy5M3z+NcEiC
	7+v3hEtk5XhuibFiOtN6p9t9BrZ0HNPo+yD0yIgWvCkGIe0e+kni3ww8hGuwYDfHOfKbo8iyVrM
	iLfx8HkKDvTU+CmVBuY6MX52l5I4iOI0zk6m5krYCIz4p/tFwv9ogRAbVSZqy+JbYu8wvML5Tff
	lTdrzWluJeN1XPwVquIGwzcWzSV/CIQtT5FaNGomVKfP2ARtLi5iSnpnl3Nxie+JDvHAHA/TU82
	wSwbnlGW/j4O3nDCG0V5ypZ9gVK1s1E37CtOrLWxfJwlo4/Zl6hymvrsCgzmDF0UUJar0sNarvO
	t3L/iAGS9LzlrpncpDlf9NeAbrUPeq5K+dEC7fnB9rtbE2hA1bGNGmgh0FuWWV7BhDvbj0vbEKn
	w20o/bKEsOFIdeyh9lJkkhoEIPWoNgY8g+kLvU5380rcyws7GbEAJ9DEt7ey8cf0c9oRhoYVBNL
	4+dpkgRSgaMnyHPnUFe70ymuc2A==
X-Received: by 2002:a05:622a:452:b0:536:72b4:b84a with SMTP id d75a77b69052e-56050a34fe9mr45828761cf.42.1797534669661;
        Thu, 17 Dec 2026 11:11:09 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09d058sm51741381cf.12.2026.12.17.11.11.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:11:08 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] vhost-vdpa: fix 32-bit truncation in vhost_vdpa_va_map()
Date: Thu, 17 Dec 2026 22:11:06 +0300
Message-ID: <20261217191106.18-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

vhost_vdpa_va_map() computes the file offset of a mapped virtual address
as:

    offset = (vma->vm_pgoff << PAGE_SHIFT) + uaddr - vma->vm_start;

The shift is performed in unsigned long before being widened to u64
when added to uaddr.  On 32-bit kernels, a VMA mapped at a file offset
at or above 4 GiB therefore produces a truncated map_file->offset.
VDUSE exposes this offset through VDUSE_IOTLB_GET_FD and
VDUSE_IOTLB_GET_FD2, and the vDPA backend uses it to locate the file
mapping backing an IOVA; the caller can therefore access the wrong part
of the file.

Cast vma->vm_pgoff to u64 before shifting.

Fixes: d8945ec41120 ("vdpa: Support transferring virtual addressing during DMA mapping")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 drivers/vhost/vdpa.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
index ac67e7eef7b1..ab35a3330bbb 100644
--- a/drivers/vhost/vdpa.c
+++ b/drivers/vhost/vdpa.c
@@ -1167,7 +1167,8 @@ static int vhost_vdpa_va_map(struct vhost_vdpa *v,
 			ret = -ENOMEM;
 			break;
 		}
-		offset = (vma->vm_pgoff << PAGE_SHIFT) + uaddr - vma->vm_start;
+		offset = ((u64)vma->vm_pgoff << PAGE_SHIFT) +
+			 (uaddr - vma->vm_start);
 		map_file->offset = offset;
 		map_file->file = get_file(vma->vm_file);
 		ret = vhost_vdpa_map(v, iotlb, map_iova, map_size, uaddr,
-- 
2.43.0

