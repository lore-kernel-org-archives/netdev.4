Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957484;
	b=X0FNW5xTvTsHNatOHWVug4GBmxEYd50HfUAadTWXJhPWXmghSemWNzkMfLRKQkdPrt48
	 4t0ya1ZMhScKAOUVbyCCimsR7s5wz6ot/YsnvrxEL9Jzrcdt3qIeGHeqh9Ecmu95O434z
	 SB/c98htUhH/AFHkJs33PrYvzvBgi0akKKkYHwRBzM8RYfrr2Gb4T6ji5g918/LrZoqMW
	 DZ2JN27eDweVBhv59AfVQspcvp+80E9CsTwTzimh5o9AmT1mLeC2KoT5Rg+e3yRUr6O0V
	 jcuBo9TeGaazrGwZWY7ola8yg2N0A7e6xFSsS9A7yDwzHjoItianRCzihaUNpFdsaxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957484;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6wZBNuaCjCVEcbSOItwWCSx7vcyL0xhbz/fakYZebi4=;
	b=ET4rynqvc+RnCa44KGNPnEn1Yk8QElC0TqrpIFvr+bBPgsst7C8AEzfyrwnGCq7SxiXm
	 zB0rYLl+smoX/ZRqZodF6wMeaV+91547kG+3mhDH5jFJSzIz7jBP7lwjcaZ8b7YpuntcU
	 e+7oUsiWDgDSOkXpx2ARQrhyqQ/vDNXQ5X7PIk2bnHB0c544aXaUQxTmSO6KSqeskTVIZ
	 f5teZEnE1kQgyB36aU5W1+XiRaCGOqxOTs4vEuhh7WXEXJ4Yih7hdRz0yFkLPmOz9Nj7E
	 WgrKoqCJui27Gicp7m70IlY+9hfjRbB9aWTPwXkk0QONw0SKOUnGIiQvb7K/wtPJIug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LldK79vZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D31606A33F
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 16:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LldK79vZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AADF21F000DA;
	Tue, 22 Dec 2026 16:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957484;
	bh=6wZBNuaCjCVEcbSOItwWCSx7vcyL0xhbz/fakYZebi4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LldK79vZ8+sbL2EMfTPJ1aDmZuVeLRHM9EhdmemC5ea8lZPGI0D3Gt7+H2ET5GEvi
	 tkrSsCJuVkqrk58q/YpWoptUsxiEZq+apZ9XuRc9K98DriQ9IMbvWmj7eUD/YIAlb8
	 b6jEgfAE/f+93LEbjR6Jf+fj6ibOmYgUVeoc/K1OzBiNB8fLTOZIfSR/pM/Y5jfBUU
	 yViVC6XRwc9stKLYnaI5/XtxuJfvQ2Bway7OQmhBS8Xcz5bVbrODbcp4xkPSsHg2uQ
	 TDtLyZXOXIubewtBHYBWmmKZFlBvfd8X25Od0Vcdurhwcpl0Ci3E20Tx9AxNac0pnD
	 b//iIzBEd6J7A==
From: Jakub Kicinski <kuba@kernel.org>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@google.com,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	willemb@google.com,
	wang.zhan@smartx.com,
	ogerlitz@mellanox.com,
	idos@mellanox.com
Subject: [PATCH net 2/4] net-sysfs: check netif_device_present() in tx_maxrate_store()
Date: Tue, 22 Dec 2026 08:37:51 -0800
Message-ID: <20261222163753.84577-3-kuba@kernel.org>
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
private state, but rtnl is not held the entire time, so writes to
tx_maxrate can call into the half-initialized device.

mlx5e_set_tx_maxrate() accesses priv->txq2sq[] and priv->tx_rates[],
which mlx5e_priv_cleanup() frees and then clears:

  BUG: KASAN: slab-use-after-free in mlx5e_set_tx_maxrate+0x94/0x210
  Read of size 8 at addr ff110002ab2dc000 by task sh/152749
  Call Trace:
   mlx5e_set_tx_maxrate+0x94/0x210
   tx_maxrate_store+0x2cf/0x430
   kernfs_fop_write_iter+0x2ed/0x480
   vfs_write+0x4dc/0x9d0
   ksys_write+0x108/0x1e0
   do_syscall_64+0xf9/0x470
  [...]
  Freed by task 152631:
   kfree+0x1d6/0x5f0
   mlx5e_priv_cleanup+0x222/0x490
   mlx5e_netdev_change_profile+0x130/0x3f0
   mlx5e_vport_rep_load+0x95a/0xd70
   mlx5_esw_offloads_rep_load+0x1dc/0x460
   esw_offloads_enable+0x993/0x1330
   mlx5_eswitch_enable_locked+0x8ce/0x12f0
   esw_offloads_start+0xc3/0x560

and a little later, once priv got cleared:

  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000000: 0000 [#1] SMP DEBUG_PAGEALLOC KASAN
  KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
  RIP: 0010:mlx5e_set_tx_maxrate+0x17e/0x210
  Call Trace:
   tx_maxrate_store+0x2cf/0x430
   kernfs_fop_write_iter+0x2ed/0x480
   vfs_write+0x4dc/0x9d0
   ksys_write+0x108/0x1e0
   do_syscall_64+0xf9/0x470

Discovered by searching for instances of missing netif_device_present()
checks, not hit in production. Triggered and tested on CX7 HW, with
this change writes to tx_maxrate fail with -ENODEV during the profile
change.

Unclear where the Fixes tag should point, AI says mlx4 had the same
problem until v4.7, if allocating new rings failed during ethtool ring
or channel reconfiguration.

Fixes: c10e4fc6c456 ("net/mlx4_en: Add tx queue maxrate support")
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
---
CC: willemb@google.com
CC: wang.zhan@smartx.com
CC: ogerlitz@mellanox.com
CC: idos@mellanox.com
---
 net/core/net-sysfs.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/core/net-sysfs.c b/net/core/net-sysfs.c
index 69e9966069b1..6a97432e4190 100644
--- a/net/core/net-sysfs.c
+++ b/net/core/net-sysfs.c
@@ -1528,7 +1528,9 @@ static ssize_t tx_maxrate_store(struct kobject *kobj, struct attribute *attr,
 
 	err = -EOPNOTSUPP;
 	netdev_lock_ops(dev);
-	if (dev->netdev_ops->ndo_set_tx_maxrate)
+	if (!netif_device_present(dev))
+		err = -ENODEV;
+	else if (dev->netdev_ops->ndo_set_tx_maxrate)
 		err = dev->netdev_ops->ndo_set_tx_maxrate(dev, index, rate);
 	netdev_unlock_ops(dev);
 
-- 
2.56.1

