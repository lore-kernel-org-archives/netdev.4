Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007020;
	b=C3vcq0VCvPooCE+lquXcbuDU3EeVFPK86NKYwXX2qJ+xEkpU80GXGslEs/1eLFCBgWA5
	 PfzEYopbE2UA6NPaopfIXKXhckolhMPTpqS6ddXcX363X2yVl8gnKdB05KMYY/JG6CfuH
	 3z+JwLDS9sHCHXm0TpUSmj1lVlr/5fWzdEY2qjPHGGaQDNMo9QOWZxvwbUwvtAVJAyP8c
	 4Z4y+BuKX1maNTMEKWTTeZ2Fxuz9Y96K4Vb2U3czb2mr+OZaMW2fJGgz+FGFc/5sFCq6V
	 8SeVTOZw11siDLXYkhKCHOchs+GRtrbyKpmhbNRuLt41yE+dwRUaSziNff4lPH0N2tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Yae2lSWtaUYi66v8fZaLG5cBCONgw69LyiqUc19sPU=;
	b=XbszKK2TNjfxMt7oR4b8VU2rNYGBjKyk7hc8zhZOpuxAHTt7qR2HkikhCgwUPU5hd6I7
	 ocfbGPyVHAheUBCzYAchYGSWxA0X7jXIwXhUdWhAij/H14qLXS5rTxH1yljy20Zj3PhDv
	 pFYa+M6FwZ9rdVA3qbo6eeYIUeHsG8llqLZfhTFfNeMKuyMRh9t560MintnbpYUJ9Dnu7
	 fcl15dRmwFJmYX0akIfnhQ2qzbCh2oaxZL/mfKNSmvL07oBRuH2REtrO6jhWP+qrXUIBV
	 OBwgj/wLtmXDc//VZPYgq544iE+U7Tr/aj9LlI/ZMKsBSeO7L2Gnj3lOVdlNm52FsBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbdpwk76;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A5B606A32F
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 02:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A5B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbdpwk76
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2af4c8d00so1010436c88.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 18:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796007019; x=1796611819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Yae2lSWtaUYi66v8fZaLG5cBCONgw69LyiqUc19sPU=;
        b=nbdpwk76CNjjupIFRhugZH+KKMbJnx6g8XBqLgAD9qtLn54dix5WDRH2WR3dLmMFBB
         lXQcbVbEOj+yoE/pQabI517ksR3SgiSnN65dR+l3dv1/Vxs4Y3KM8aPNjogdY5ymTEcK
         fhx9ya/wAgxLHoUHgbwwcsvaqcv+lTQaLth+Q+A+GXltvN7Ow2gDs7sU6ojoEClSEBzs
         lYJv1SUIoQBZ73whhHLKV21kHu5lkmiHTN+NYwFkCFyINFisIF4Qn45Xsucc5YDwPHgn
         ndvPgqrJ62yw5IGzijM3R6a3BEPbl6BI5zewi1SVf/7nm/vJL6tF282Gl8fLlDk5j+JN
         elnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796007019; x=1796611819;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Yae2lSWtaUYi66v8fZaLG5cBCONgw69LyiqUc19sPU=;
        b=f6nFArGRh6lNTYklVd0oPD2+q7EnP5+vlizLeCajLhisk6kTi9iA7uwaSdwTVPvE1J
         OJrBvtRbu13SiVbOlQp1pON6VxuxzPyzaDMLn0RFl+pamX0rGoZJv66QqXzfHbfYcanD
         Aq5cZEYrJjh595VEAkA+B2xp0Kww5PK3xB7Ri05NjZce8SPWV1lsIc3Z8S7EEwk0Wbnn
         DOh4pJyKItlAEZFOG6s34K9Kw/VMj95hKOtwBQyJe8qM5r1T7OWpkJyh+w9V/GlJaUOy
         XE6k/o0Yn3BuU2hX6vmhUdaOndnxn3pHt2A8q0RZM3E4m8w4H1T/4xR75GsKIIR9fubq
         rNOg==
X-Forwarded-Encrypted: i=1; AL+hErG6i04R/ytFHxMozn5sIqUg+SNWu2VcyihKgTWYtuDqiUYwL92r6XZMCuQ6WTeMEbnkSz6e5Kc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VXHV1Xv1p06Ml1ygOExApVoIjWq9Mj3ZM5ELTW3ommK+gBBay
	BbULoDjeDCOjo3oUpSsrpn6ihsaLH42TqWkiEgX3KlFCjeiI7C90f7oy
X-Gm-Gg: AZFdTZcmHVgkGaRCcO5xkeHg8vAYsZcX44zBjp4cit2iXIYEh56ZbANkkKnJ5JlWpTb
	4wl9GGgFYGwj5dvUVPcAcKmJJTdCCx5lLvjrjl7iSKk5sFdREcLR7HOA6fnykOjvxPTy4jV+KuQ
	/kdA1rA93EJQ0CVoCLs/S4qWVIGR44YnTRY7haLokhmvsWOdc3x7FUyBQDcp2GH7l4Xt2Ax57+5
	hE/DoHj/nTS0Am1gJKTGugR3eTTJzF5iOxtKm/SaFYOShNURajtYpB2lgqqbVjZzR/kJTsl/DnS
	LKo6swgQg3GwHj7hFNmtFsjYq6wkVgGj+7XvC5mRCSUgoKVORm5uHP++VR2dsghusC9b/M3v64F
	EKoE+lg07gzgIJ36DpO8RIHo1EW12y22UiNAroq4wSQ9v4wo3POKDInNyDUExg4E5nGQFvsKM4k
	jIEV7gF+ubJDNPPP8yY1WLx84HoFdJS7rR/ivTeTmTZfIi809l3J1SqeSg23ywT0Q9EHbPyv8Ag
	pBGjzN5bGKGzQLv6JC9wpo2zFfOIE3JZfj+66Xod5CH/oVDFQmA58gCmPSBu6eqOT01141wCxqN
	b/Gjeazc8Jhdmwd44MrOPVn7JUtwZg==
X-Received: by 2002:a05:7022:2207:b0:166:b307:5855 with SMTP id a92af1059eb24-1b556688160mr45382574c88.0.1796007019406;
        Sun, 29 Nov 2026 18:50:19 -0800 (PST)
Received: from ubuntu.. ([2405:201:8026:213e:92df:cd73:a4a4:dc5a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55682d301sm75682433c88.10.2026.11.29.18.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 18:50:18 -0800 (PST)
From: mdshahid03@gmail.com
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	Mohammad Shahid <mdshahid03@gmail.com>
Subject: [PATCH net v2] net/mlx4: fix error propagation in mlx4_load_one()
Date: Mon, 30 Nov 2026 08:19:59 +0530
Message-ID: <20261130024959.13483-1-mdshahid03@gmail.com>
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

The return value of mlx4_check_dev_cap() is not assigned to err at
two places in mlx4_load_one().

If the helper returns an error, execution jumps to err_fw, but err
may still contain zero from the previous successful operation.

Assigning the helper's return value to err ensures that the error is
correctly propagated.

Also, return -EINVAL from mlx4_check_dev_cap() instead of using a
private error value for an invalid VF configuration.

Fixes: de966c592802 ("net/mlx4_core: Support more than 64 VFs")
Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>
---
 drivers/net/ethernet/mellanox/mlx4/main.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx4/main.c b/drivers/net/ethernet/mellanox/mlx4/main.c
index 036135df23bf..96d1e7b58fb7 100644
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
@@ -3540,7 +3537,8 @@ static int mlx4_load_one(struct pci_dev *pdev, int pci_dev_data,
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

