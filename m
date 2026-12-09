Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782738;
	b=b6YT7NUJfV6r/P+b9Z1jsOrie7b/pcgAnzkVLmBaZGx5Pi4bVjX7FKrjnUNYL6rxtOF8
	 42RQ1S6nRUXT39H4ebVMyPV55898MnY3zMues4zwYPNJI78PHMMGAnoKb7B4Fns6HLUUP
	 5B2lhz0H5MTl9EGGUQxi+CXWyt/eyOkmx1E0JtM0GehG4cCMMauAA6TbBvhyvMoe3barI
	 l//kfgpdK2MRkRvxvkw7ZB2Xo1/ykz/u7VnqLvIqDxDSTMQviYzqQ/eJHTkb6EEGKk12C
	 CLPXkMnaKi6GptmKBWCQuV7f9LHeZutbRCkgL+Ko7yofZa8Jn0hGBCBHIuAulQzU1JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B9GuQMifNnUnh3g5YkWDmm9USYoIV5YcMpLA0VLpuzw=;
	b=Osy2y0qzD5YbsyNdkcfrvRQ/1zwm+RtvOTOqX/E5mE0drSO5K09CNEc5NdeNd5CXapCQ
	 eGd56q/HLPSDjVIQDJC4lEErpc4MZtU1q1yqikNlPha7WnIlatg27MrA+Iuqbe+wL6atM
	 x/+5WOlVEu9vC7iHOPg6UEZiOoNTY0XHbUwWHqW6CupwR4zqnj73Of8uwRtwV/pvOK5HG
	 VREZhnnBmoC0MeLINIPGi9HNlsqpvquby4eyt2CHUfLkFsU76Nj4pr0ARX/sPOAUv2io6
	 VdFNzjoMUdJmJ1StPa3k+iQo84y619Of+/HYVG3DDD5udAvoisPCGCkFIN5Szj3krow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kg0DkDHz;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA31606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 02:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEA31606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kg0DkDHz
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so934159eec.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 18:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796782737; x=1797387537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B9GuQMifNnUnh3g5YkWDmm9USYoIV5YcMpLA0VLpuzw=;
        b=Kg0DkDHz4MRrgyotKhlpADx3MZxCTbaVFd6ZS0xZ7jSvmu+S9xXHg5mwHK4comUIPa
         a8Qr0NoeivK9kGJwcCGbGnlEWAaL3yzkETTt/3Gw6qDDIoqGMt155EM0kKsqIpOyQBWB
         lXzbpBAYSHfv/wy1dF87x5n3gapo5+AIhAjalvSXOK+oT0m8rRTnhOTzXlDuy+/UXLRf
         BEZe9KVmAwmkGiqARs/kEoyfIaCiiWRt9xxL3WV/pKlHLDMCJ3Bwm/fBCqondCkiOScB
         Khda9uV1IkQJl7zaXWUSx2cAX2Bifk/lTL8a/kkvArsQDE4lnizndseHVkGy+JG+bksW
         9u6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782737; x=1797387537;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B9GuQMifNnUnh3g5YkWDmm9USYoIV5YcMpLA0VLpuzw=;
        b=K9UPYv+vDVynu3M6JvzIOk0h7FTgQH7gKMAbKMREyIHUChvUiz8+8b/ABGsV90IbzI
         j7xu1fE+VNwonxtBH7DFZiWbkmfDkHdoveYC6u0W7QKzr+JOqPsFmlrOAoDRlsyzoa/o
         QCj8U9t5AOmYEvykjXGQ2UOUQ3FlRYYMh1SaVt3dNS9dqxfrOeZMqSVKBYiIjT7SxzGL
         Q65WsILh9YmnTtEaoxgx2S3cGcXTQTq+qCAyrks4T1Qlfvgkm0Qw0XGl5IysfcAy7H45
         nonn0C9z83R4Sm6+vFZt5fMPdyKUurYGVqazkbzMvsTPkkgtGfxgqCvOkcwx50kVRkWy
         DReg==
X-Forwarded-Encrypted: i=1; AL+hErFhhZBZpgRRw/K4x9FlHziMuggR0eyJyjEcNesiEfUvCSlGmpeq/SnN1eJW3MPRZbTyrbKm79E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcBV74lrrsdxem/KRP2O+N1aKK5JsWTaiWRkkqtBE7SNPucBaR
	jvL0gBlCdIOG7NSaVMsl0XzJF9+xtQltHsMeATags+ysw+acbI0vq5Vr
X-Gm-Gg: AZFdTZdsPk0lWqEGfCgVs5Iz71dwvb5T2PGkNjjPgaLDleJvuBn021+V7l9AAka+hlp
	3CefVR5V2xIc77FDmBRCyS9eVPVhYi1R3NRbcIZPnJJ76aR/2V5bERfIs7UHotTKg85YBB/eT/1
	1Id0PZ+VM6IRYzPSV4cSE6WjYN38Kac+uKND6sR7me0+WRPI04eQZRuAsUfEku0LxlsIAd9U5hf
	FMFM29WqvtlfwroSmcstkP84NL5CgUOPOZaLnZuXPZZYwRMawMko8zFRNXIVgPCI6qWRLbOJw7A
	lP0amovS5B61Scg9QTD4gDp2YJ6otY10/1uozvyaiXAwwogNITBcP2pzGkZWFygsLX59famP+sK
	BIyEipojwliO2ZZ36CHb84XcVv2o/LPG6/QYqSHOmInPueO9SgI+jMTYBiuehqTh0mR/0mN5bCp
	CuIqSlJlMaiz0pjUIOgWwyc/buXY7X1pZISaT20YX2xVtnmGhbCj/Z8cJWDrhGzgIMzH6oHYKD2
	HhaKDyRfgJaiXGF95zT0I+7HPD3PZHYuKdJTu0jI2u2mKTxwDYb9lTf2rZhkPRhOoG2yMmdQj0f
	xtikMkx0oPa/j3HHSNr/RMXsU6jP
X-Received: by 2002:a05:7300:8247:b0:387:307c:faa2 with SMTP id 5a478bee46e88-389bc3b8b01mr1300273eec.38.1796782736942;
        Tue, 08 Dec 2026 18:18:56 -0800 (PST)
Received: from ubuntu.. ([2405:201:8026:213e:d3b7:c0af:e2f2:3d92])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befdf9b1sm2923067eec.27.2026.12.08.18.18.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:18:56 -0800 (PST)
From: mdshahid03@gmail.com
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	Mohammad Shahid <mdshahid03@gmail.com>,
	stable+noautosel@kernel.org
Subject: [PATCH net-next] net/mlx4: fix error propagation in mlx4_load_one()
Date: Wed,  9 Dec 2026 07:48:36 +0530
Message-ID: <20261209021836.8543-1-mdshahid03@gmail.com>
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

From: Mohammad Shahid <mdshahid03@gmail.com>

Several error paths in mlx4_load_one() can jump to cleanup
labels without setting err to failuare value.

When mlx4_check_dev_cap() rejects a VF configuration, its
return value is not propagated at two call sites. As a result
err can remain zero even though device initialization is
being aborted.

Similarly, When SRIOV_VALID_STATE() fails in the non-SYS_EQS
path mlx4_load_one() jumps to err_sriov without setting err.

Propagate the return value from mlx4_check_dev_cap() at both
call and set err to -EINVAL when SR-IOV state validation fails.

Discovery:
-The original missing error propagation was reported by
Clang Static Analyzer.
-Follow-up Sashiko analysis identified
additional error paths in mlx4_load_one() with the same issue

Testing:
-Ran Clang static Analyzer on the mlx4 driver. No warning
directly identified the modified error-propagation sites.
-mlx4 source compilation with LLVM succeeded.

-Hardware testing of the legacy SR-IOV error paths was
not performed.

Fixes: de966c592802 ("net/mlx4_core: Support more than 64 VFs")
Fixes: 7ae0e400cd93 ("net/mlx4_core: Flexible (asymmetric) allocation of EQs and MSI-X vectors for PF/VFs")
Cc: stable+noautosel@kernel.org # untested fix to unlikely driver error path

Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>
---
 drivers/net/ethernet/mellanox/mlx4/main.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx4/main.c b/drivers/net/ethernet/mellanox/mlx4/main.c
index 036135df23bf..32920f7a72a1 100644
--- a/drivers/net/ethernet/mellanox/mlx4/main.c
+++ b/drivers/net/ethernet/mellanox/mlx4/main.c
@@ -3331,10 +3331,6 @@ static u64 mlx4_enable_sriov(struct mlx4_dev *dev, struct pci_dev *pdev,
 	return dev_flags & ~MLX4_FLAG_MASTER;
 }
 
-enum {
-	MLX4_DEV_CAP_CHECK_NUM_VFS_ABOVE_64 = -1,
-};
-
 static int mlx4_check_dev_cap(struct mlx4_dev *dev, struct mlx4_dev_cap *dev_cap,
 			      int *nvfs)
 {
@@ -3344,7 +3340,7 @@ static int mlx4_check_dev_cap(struct mlx4_dev *dev, struct mlx4_dev_cap *dev_cap
 	    requested_vfs >= 64) {
 		mlx4_err(dev, "Requested %d VFs, but FW does not support more than 64\n",
 			 requested_vfs);
-		return MLX4_DEV_CAP_CHECK_NUM_VFS_ABOVE_64;
+		return -EINVAL;
 	}
 	return 0;
 }
@@ -3505,7 +3501,8 @@ static int mlx4_load_one(struct pci_dev *pdev, int pci_dev_data,
 				goto err_fw;
 			}
 
-			if (mlx4_check_dev_cap(dev, dev_cap, nvfs))
+			err = mlx4_check_dev_cap(dev, dev_cap, nvfs);
+			if (err)
 				goto err_fw;
 
 			if (!(dev_cap->flags2 & MLX4_DEV_CAP_FLAG2_SYS_EQS)) {
@@ -3519,6 +3516,7 @@ static int mlx4_load_one(struct pci_dev *pdev, int pci_dev_data,
 				dev->flags = dev_flags;
 				if (!SRIOV_VALID_STATE(dev->flags)) {
 					mlx4_err(dev, "Invalid SRIOV state\n");
+					err = -EINVAL;
 					goto err_sriov;
 				}
 				err = mlx4_reset(dev);
@@ -3540,7 +3538,8 @@ static int mlx4_load_one(struct pci_dev *pdev, int pci_dev_data,
 				goto err_fw;
 			}
 
-			if (mlx4_check_dev_cap(dev, dev_cap, nvfs))
+			err = mlx4_check_dev_cap(dev, dev_cap, nvfs);
+			if (err)
 				goto err_fw;
 		}
 	}
-- 
2.43.0

