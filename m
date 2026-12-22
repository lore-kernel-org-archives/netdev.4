Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957484;
	b=EdEBtR7MI0Zm8rUqYkCHi/06PscOHNnTH5hsLgCRzKTm6ekpcMVSSUXIy9andK0YpcGR
	 wmQayODrhJLitraBud3JiY6LhzZXytgJc4rYI7p9mZk93IN9MeOmFkKUlHA4L4Tb8MpUx
	 ZMy2nP2XA2A2qSaims+kTTao6ef0eJINb3YfTSmBkdsuPtF8rWAXUdfiSzduRHLX4ByiH
	 9STcofK4G2r9Q8UtfWXPXYD/CAsCPUEKCzF/SHlj0TQLN7UTt14+RK5IqLjtqk7FqY9yt
	 H5SFaBlZfhqrg9SJgIJDib8qlmsN61A2FbttFGsvdLAFtdZaCX2YH0aQ1zfbzYcKnEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957484;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kQi8ZLRW+C4cwSFYEZUZ6XcWicb/DsU/uvRTVvlEBFM=;
	b=nM9Z8/6Z3MO7/NGJcnpzGddwnJLlGZqqEPJHyQ7QhYkc8W7uqlCHNF7qSzH8a3DKuyja
	 GvqTPJ/ozjvYboQBODAj6xMzGno2WJyqLv87vjUVRd2dU06uzj68ozmPoZI4XGuH7XcWR
	 gcDwmRuKV2neEj2fT1zcK/UwAbzNO0u8z4FXeKsyS/CUZ4NAConUxa1YutiSuHoTcGuu4
	 R7Iv6mqR/ZOdczgFb1zBv/TvAaTAkN5Nuq4OCUre7C5ztDVX7R5YbpEFsQKbY+kU2mTb2
	 UPoKKyQ5to/Efz5COOXepJ8HJo/fyaDpQ/37X0L0tLLiq5OpKEx7xUMsKmtcEmSApeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e1np2i/H";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7726606A339
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 16:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1np2i/H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2743A1F000D9;
	Tue, 22 Dec 2026 16:38:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957484;
	bh=kQi8ZLRW+C4cwSFYEZUZ6XcWicb/DsU/uvRTVvlEBFM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e1np2i/HiaaJNjn0nasUh3WyWJ6VbUbGmtOu1Y8qtIHCwBqwUGzilyjq3QrDf6YOD
	 Tm8kDrBK6pmJuRcs5r3+Q4RhaKfke15/vQCcgE9v6aiGCOmV9xQwc205ZiWbrSZE7e
	 AAw66WSt/a0wsBCTcVYydvYEky5j8gt/c8ZH/9PPcgTZRRmk/uofJkewaI2sWoCl++
	 AHtBh4moHsOl2KeE+G/V3Q2QnmHwl8qbcKgPTUEL13tNVpqweenYGMFy/urvwwBjfq
	 98bo3sDcpgk+j74ylK4S08/nY298yS93hH6E2WflWJLrOYkfZRFEGHNC22BDULoUPd
	 nTKkfYicE8ilg==
From: Jakub Kicinski <kuba@kernel.org>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@google.com,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	willemb@google.com,
	alazar@nvidia.com,
	sunwenbo@cmss.chinamobile.com,
	eric.w.multanen@intel.com,
	donald.c.skidmore@intel.com
Subject: [PATCH net 3/4] dcbnl: check netif_device_present()
Date: Tue, 22 Dec 2026 08:37:52 -0800
Message-ID: <20261222163753.84577-4-kuba@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222163753.84577-1-kuba@kernel.org>
References: <20261222163753.84577-1-kuba@kernel.org>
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

Switching the mlx5 eswitch mode re-inits the registered uplink netdev.
The netdev is detached while the driver frees and re-allocates its
private state, but rtnl is not held the entire time, so dcbnl requests
can call into the half-initialized device.

The mlx5e dcbnl ops dereference priv->mdev, which is NULL for part
of the profile change. qede has the same problem after a failed error
recovery, which leaves the netdev registered and detached with
edev->cdev NULL. ixgbe's DCB set ops re-open the device even while
it is detached for PCI error recovery, on older kernels this crashed
once the recovery completed.

Check netif_device_present(), like rtnl and ethtool do.

Discovered by searching for instances of missing netif_device_present()
checks, not able to trigger without kernel modifications.
Window where priv->mdev is NULL is very short.
Tested on CX7 HW: dcb ets show run during eswitch mode changes now
gets -ENODEV instead of calling into the driver.

Fixes: 1486a61ebcd2 ("net: fix DCB setstate to return success/failure")
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
---
CC: willemb@google.com
CC: alazar@nvidia.com
CC: sunwenbo@cmss.chinamobile.com
CC: eric.w.multanen@intel.com
CC: donald.c.skidmore@intel.com
---
 net/dcb/dcbnl.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/dcb/dcbnl.c b/net/dcb/dcbnl.c
index 95250658ecc1..846a032a056e 100644
--- a/net/dcb/dcbnl.c
+++ b/net/dcb/dcbnl.c
@@ -1959,6 +1959,9 @@ static int dcb_doit(struct sk_buff *skb, struct nlmsghdr *nlh,
 	if (!netdev->dcbnl_ops)
 		return -EOPNOTSUPP;
 
+	if (!netif_device_present(netdev))
+		return -ENODEV;
+
 	reply_skb = dcbnl_newmsg(fn->type, dcb->cmd, portid, nlh->nlmsg_seq,
 				 nlh->nlmsg_flags, &reply_nlh);
 	if (!reply_skb)
-- 
2.56.1

