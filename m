Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008515;
	b=rBxJQgplYApZOG6tRfs8gr1M4/tyajh6QRJarXO8Ksb08zgPPE0gG6v1j2VbMs1BkQd4
	 8NcODdVLHiuclr3n1GAVdvLpWlQBkCNgsFdsfKSNC8blH/KdxhAG3ThmPKhxBhufmro6v
	 FrUeJP6EfprG1O142paqDEwXk+d2fG1IN+9My5OcruBblmd3cRbwWyIUHqnF6MhTsGZrC
	 elxAP1oKJHkivMydguxsiLCTABp3exIXaISWcsZBhuuRnZM6HgJeGwEogpZEX3+522AMH
	 I4Uf8MkS1SuLPuV0IBhb24qVrWUFziYWn7D8GwFtebDUUC3yYNN2QvysFhUYKsnCQAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pHbEteKO15x1Fh74L6lCvOQT5jGgk7LDp3O1auBJKck=;
	b=dnd99tQjSHGaMz3MpD8XbJuGgPeDM/R25IO5h5eJHSBqvyN+TmYR3anRS1MH13aPl2vC
	 OzFt+eBh/GPI8Nft3jIOcnHPpCZ9ldkigE/tXrQXLZmfdtRmPkVchlATvpeU7SH0vddyf
	 JJoHte+SumCtm0gMNBVlooxn3iBlSLlza+d7qld2c1jkhk60L/Eetahf1+yFH2J+4cZLa
	 5Xy3vB4zbndHnhVvFM1xYT8GM4wkqTd7z8TTB4SK8MgUbZ+sDO322PpEtMQp2ZVJww2Fk
	 dz6DbOI0pFRcYBwZGx4vH0+93VFMT3MYlaXQwj+1fL6vyTbB3rJY9rj4WRlSS3lNLeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=itNRRTzJ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B64F5606A329
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B64F5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=itNRRTzJ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38644aedba1so16777237eec.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 19:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796008514; x=1796613314; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pHbEteKO15x1Fh74L6lCvOQT5jGgk7LDp3O1auBJKck=;
        b=itNRRTzJGSrftOG75yG0cA6cR9p26Afu4WtMXjC+STEwcZlVPPWcO8AXg2U3e+X4WT
         wme/VWFCVLFBjDeo7QDviv/F+uv42FLT9NPIvnq0inr21oq+4FWmEntcFncINKu49J0G
         bTs9rb/yEjcRmoy//bKUsRrksRHFqjUnL2m7EPUm0dostcUgp/undgbU2RwX/R24XjXH
         XAVL0B+k+syybzAEsusjOyXCyXxT+BBDDyrW+8JFQKSwRJEYI8bPkVKWye/PHUCrzWrV
         03BQ0Dop7DiSEKQ2sblgJx6HPyaPzbYTvswVpDCiGUvvq4B0viukLRHflLn4OoEzl5jb
         XeHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796008514; x=1796613314;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pHbEteKO15x1Fh74L6lCvOQT5jGgk7LDp3O1auBJKck=;
        b=OKVWJuI0sj5sS7lfeQrZ+DIUHtZmBJ/z9QFgFPaLzQR8TS8JodE3WxC6UAr17f+PQR
         ub8VwgeBsfRz0dBBseMkwKiB81GbCR3/6Qy/xMDb0JaJGa/Gqp9z5QfPgeXxNHPM14LC
         tqV5pVjafXi/CYz79LrguVORU66GWmpl0/bbjHGzX4GriEsoQCExax1m0RAtiFIcrSLY
         2M1mjiDFZ3JuIKD3brAjiwhCSOkZM6QJQnL3MnG1q7rgBi2A01+9sZ9kQ2zmwanvNxMP
         /XGBlV5wgLYpc/vO/uRhptfYGWaQzXr5bxrCUcBcJVckJL4GSM9yMHRtObSrAbDnsG3B
         Vgwg==
X-Forwarded-Encrypted: i=1; AL+hErH6kPLcwzKupgyIQxRgfUrIJR9vMkIJ3Vfh45XB0q8PtDM4a+gIwlH6CTLmRDq3WxxIJhXZYHs=@vger.kernel.org
X-Gm-Message-State: APuU4Z98r4teEmksGHw1UqHqW63FePVhcBdN2StMP5Qz9+QCtfWUQY+3
	5hcZ7Q7BvyJBgWgNPI396S+eVzQroAyyV5DKsctwNxtMecFZGC5xXGB/
X-Gm-Gg: AZFdTZfsizeqMeJ7OnkmxWEXoP2xiNBRB2hhnYFBxGkS2bdd9VcTUVCpAZz1f2pIPra
	C3B/LsreAccQP0LbPtRQkhncMKHpgIeDQxV1sai6pOco9wPq2dkXQxUBALvzSfk95dldO5jlaWS
	tNML+Sp0RFYETpn84UkFnCoiPo4JRQKuWiA6AWeuqmokTI4PGtDpl6nttyfSuxbJqIwkz2ZmAuV
	RhNhJjO6YofWaYJajC1uOpEs8AfD7KAq85PVto5dwwdIa75j0rySxSWP2pbo9cZ0twAcawLqDft
	RlkXNH2zFzC6k/a/8A6+nFHHQvo9PR0mj8Uvuo6z+Tm9TtXMcpznxQUQmsktRgkIHkPewUQh5uV
	p4UhAErc7fGf4k5OI+3k89/+n38QpilKjfbvzuYD/vTb9nNjEjdzsoz+S8ld3oxRXfmSrbjbXcZ
	uMBBcscGYG3w8zAYp7tYX5GfkJGPI8tgS0UqTQ+y3jlYOKcZvbBeTN/CYEbx4gdrpzbsLKbooNv
	M+xt0KL/utE/XHSqB1+DMiW0ecB/WprVJYZRVEv6i0HCJmXfK2WNAjgUuEKSWkc/xIYKKLz0USE
	DqeP1pg9791Fb2tM7qwEUx6Cq+7U
X-Received: by 2002:a05:693c:42d1:b0:386:b0ea:327d with SMTP id 5a478bee46e88-386b0ea3549mr20366949eec.5.1796008513531;
        Sun, 29 Nov 2026 19:15:13 -0800 (PST)
Received: from ubuntu.. ([2405:201:8026:213e:92df:cd73:a4a4:dc5a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm15162698eec.4.2026.11.29.19.15.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:15:13 -0800 (PST)
From: mdshahid03@gmail.com
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	matanb@mellanox.com,
	ogerlitz@mellanox.com,
	jackm@dev.mellanox.co.il,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	Mohammad Shahid <mdshahid03@gmail.com>
Subject: [PATCH net] net/mlx4: fix missing error code in SR-IOV validation
Date: Mon, 30 Nov 2026 08:44:53 +0530
Message-ID: <20261130031453.15554-1-mdshahid03@gmail.com>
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

Set err to -EINVAL when SRIOV_VALID_STATE() fails in the
non-SYS_EQS path of mlx4_load_one()

Otherwise, mlx4_load_one() may return success even though
SR-IOV initialization failed.

Fixes: 7ae0e400cd93 ("net/mlx4_core: Flexible (asymmetric) allocation of EQs and MSI-X vectors for PF/VFs")
Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>
---
 drivers/net/ethernet/mellanox/mlx4/main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/mellanox/mlx4/main.c b/drivers/net/ethernet/mellanox/mlx4/main.c
index 036135df23bf..c3661a346c19 100644
--- a/drivers/net/ethernet/mellanox/mlx4/main.c
+++ b/drivers/net/ethernet/mellanox/mlx4/main.c
@@ -3519,6 +3519,7 @@ static int mlx4_load_one(struct pci_dev *pdev, int pci_dev_data,
 				dev->flags = dev_flags;
 				if (!SRIOV_VALID_STATE(dev->flags)) {
 					mlx4_err(dev, "Invalid SRIOV state\n");
+					err = -EINVAL;
 					goto err_sriov;
 				}
 				err = mlx4_reset(dev);
-- 
2.43.0

