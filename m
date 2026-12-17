Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512665;
	b=guymsS3k4XGibFGI1n3jmJ0nPVcKx842sHvOzsAGAjgDB+jEXZILKgDDcgosB65bJ2QJ
	 6C8itClTVH5gEThn6dUBxkoo/yTPhxv6VGFRDJd5TZQ/yiFpcbZUbdzvNAGubvTC7MJ9l
	 IEft/QkXBwm/XfvtqO0DOU3GmmqmCgDFXnsfW9wKbLgKIQiw4i5vXyjScNWMxel6d0fbT
	 2bSvmyNCmZp1l2aaOXk35KeNf+nB/j9SbOzY4v9t1NzZ4LU4/H/ggSV4ipV6ls5LBYolw
	 5pHw5HRnUt4UXABT1QkIKZmuTwdiLn+UmIoYOdiqs97/QWqD3Z4IMbEXFgPfRv0+YgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512665;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lDvW8CKAFiMkGXWJkYcTClBIYnNr11TB7aHA8GZOFD8=;
	b=QMCs0D1u9Rnk6hzw0O08HfnuzWwiLLGVTx8Y6x5eszBWiOW0rsX3Z5s/2STVrtdKfmcW
	 moXqlcSD46n7f3VJ90AWJ9Y/OBd9OCDTDDaRSIzCGBBDt7gsuoHFxgXre9jaOhR10Ln2w
	 +T5+YrsjOYRR1A+DwdYVhsokrX879Qbw7zLyA+cO4/nnNWSVbLCc5dQI9LE/SZ/lufoRz
	 93xOvCqgz75Hqdw0q9IBrDYrZZbZbOZ6SEgP2/1w1QOmrf6oWH5qxSWyO3FYBiewkuCu9
	 YwLVqGW6oZiF5Za1lUfFR5On6mkwm3yEEH4GeOnhvLCr0GWqUmaVq/slpn3AowZCJtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPZcvNeN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B3D606A68D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 13:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPZcvNeN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5A951F01564;
	Thu, 17 Dec 2026 13:04:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512665;
	bh=lDvW8CKAFiMkGXWJkYcTClBIYnNr11TB7aHA8GZOFD8=;
	h=From:To:Cc:Subject:Date;
	b=MPZcvNeNW1gxOS7Itv7wPPwrpaLpa9jIU4Pk22vvriInG2CwyqF80RYXbkgLNqO7s
	 Cn+LrE9Rj480bcpoFxfdpIKcUfWk+8uN5h61bGLWIEK2cNcoX4tLAXYv+TJ19n/77z
	 ULLRyWP6LtPYU7p+Wgpszm81GyMAEOExogEtTidJp/4yYBOFhjCkopcoWE+kwyl7WC
	 QkIEQVhVcCD/jpvG1QKvAMWfxOo4tjkiIPyB2UHCi2YsilGb8g8Q2+Cl65RdINCOWa
	 W6djeudRXa9s3041hdo03Upt63lsX9TesIedLQNVAJ2+JsVh2J2DG5FT/bOVUQ1o12
	 Go4y7nwMhOnUQ==
From: Sasha Levin <sashal@kernel.org>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Kuniyuki Iwashima <kuniyu@google.com>,
	Francois Romieu <romieu@fr.zoreil.com>,
	netdev@vger.kernel.org
Subject: [PATCH net] net: niu: take netdev_lock before np->lock in niu_resume()
Date: Thu, 17 Dec 2026 08:04:23 -0500
Message-ID: <20261217130423.2741683-1-sashal@kernel.org>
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

niu_resume() takes np->lock with interrupts disabled and then calls
netdev_lock(), which is mutex_lock() on dev->lock. Every system resume
or hibernation restore with a Neptune interface up therefore calls a
sleeping function in atomic context. Debug kernels print "BUG: sleeping
function called from invalid context" and lockdep reports an invalid
wait context. If dev->lock is contended at that point the task can
schedule with a spinlock held and interrupts off.

niu_reset_task() takes the two locks in the other order, netdev_lock()
first and np->lock second.

Take netdev_lock() before np->lock in niu_resume(), as niu_reset_task()
does. The unlock order already matches.

Found with slockdep.

Fixes: 413f0271f396 ("net: protect NAPI enablement with netdev_lock()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/sun/niu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/sun/niu.c b/drivers/net/ethernet/sun/niu.c
index c74a97fe54641..4c58733b51d9f 100644
--- a/drivers/net/ethernet/sun/niu.c
+++ b/drivers/net/ethernet/sun/niu.c
@@ -9965,9 +9965,9 @@ static int __maybe_unused niu_resume(struct device *dev_d)
 
 	netif_device_attach(dev);
 
+	netdev_lock(dev);
 	spin_lock_irqsave(&np->lock, flags);
 
-	netdev_lock(dev);
 	err = niu_init_hw(np);
 	if (!err) {
 		np->timer.expires = jiffies + HZ;
-- 
2.53.0

