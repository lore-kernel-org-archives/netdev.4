Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990704;
	b=oG6vZZSgWPO/nsouEYP5/CZOy5+Ply+ayAq8zsFYUDFXZHnA36bcJpdtbOdyS/0pZjEc
	 3yejRGkpyfxuwggH1O2jbGsayIarcZYQ4glCfKoTv5Nk5vCdcPG3vdnpSqsDPHUllopfK
	 007bNOPx+sRgZKZLSiuJhyHciitJyQQlPT68vHXhwyNPonZrvXR3LtKZp9eWo1yvBZlxD
	 6t6+aakzEmHVs92Fdi0t2TgLi7xAPg4yY1QoxnmJJFK7/0p+MAXSbva1L99LGfoBFwXgZ
	 yTomSvOqY95LHiXMsQx2uOnkFeYQUXar896OVsfNSSGSjLaj4fFvBEnsu5f/wqKPFew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BIEmsa/R2GZwWPzkFlkNnOy2N1XGxOcheevf1Lojp0o=;
	b=e4a+TtXgZ8BU7AlmcR+ccEVQIZp8R9q9TpDIDG2dPngrmW5pm/jiDNLiuUDeIJqnxQtX
	 0mFuEVb5HlODqhV5ppHFOuiB4pYAiYFclwEEd+oeZMzj6uHq0zmRrLC/Nq/N0Iix4r92l
	 hydATnq97tVi/I7x4JpovDxFV91uISOnsgYBHpdhn82e7GjHA3lODflJtsGZLIUcBR8Ub
	 H24vfnZ3DEaWDvYfMrrWjTHGv5DNLDrVg14w8SvPnxHpSs83JEZ66NY2NjBlSxZEsaXiX
	 S66M0pshF/xdMceIafi9H/OSyVxtCVvIIPVehvaCJxhrPANoRvpdCJp48jroeu9fwLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDO8j84z;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74713606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74713606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDO8j84z
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce150734d53so441063a12.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990704; x=1797595504; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BIEmsa/R2GZwWPzkFlkNnOy2N1XGxOcheevf1Lojp0o=;
        b=WDO8j84z+awxiVTJqW5cIwJFaKksoF8oDwDrpSAWS4tNrmWoabc9Nb1Xpra4DMnRS7
         kEKN7cyC3EUYRhRs6rxnrFfUnN94ylqjIcKEFs2DrhKJDQcNWvDXKnuoKmZAqqfK7Y3m
         odh/acRj8wUG691O2FMP3llgXw9V+6KUHXaa1a8X68i5bTUzx0UWrct30rCk5p8Cl0jl
         k/AeGt+DvyoWP2+y4p8xdEatrVCKSO7KhnwTwbnjB06Brpo2h4HAj/5Q4ue6gz7VpOGH
         Gf28jueqr08KNPa7LaTwBRlRkvOsYUhNH8Lejiyow4uSH3u1pWQlGfxo+ehjKOY80Hdq
         69VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990704; x=1797595504;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BIEmsa/R2GZwWPzkFlkNnOy2N1XGxOcheevf1Lojp0o=;
        b=egQebGlCONvV9H7/2UrC34AUcg1w/LX5Vf0khDfdZ2D6ekvxIUoG6aC2Vrceb2OCk1
         jTJIEwaq71SyQ/w9NfkP9GF8piyO+CBoqZuMRM9c9dxpiYNQBAdB4xLsOInJLKEYbWlt
         /N6it07fxf4Eq+NbP8juFcLhY89BJeghWiTtMMBHtBNsxy5s37k7OQfIGcjYEACGQgmy
         O1NZPWD0hicFRamTlofgPhvPwXAftz+YM0AZfss+pLoRtn3J9jC8xyZEGohwmw24eaYW
         YL39KLlVQ9v61bxBwql2SbawUia6wUtbDKXlQG/OavxvGwpJ8Nhv7UJ1fQgucYuU8lhz
         3kww==
X-Forwarded-Encrypted: i=1; AL+hErG87wZWtSRbyaiGnmAWrRsLiBa+kHm0hvlcYN8aNtkjNRBACjWJKGU7KnW5p/O15L6M4UNSZW0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dncsH28IGaJjbisfH3rjag1IDioJ91SSPr83DPbO2an+TpDgU
	IaosPhCd+bMBPwmZpwG+ya452+q8Kak9AxW6DeBd2fQt5UHvaROAjQ11
X-Gm-Gg: AZFdTZe3BeNqwP8cAsF/A/qpZ4Suy9iWkCUULIFyFUir73Bxani0sAgwHVlPXvnsfDB
	pnU6hBl9+8l1CKBxAkjCYHd/qE1nIPuTYoewkPHEEtXOm+0VVCslResYP7oT9+vCjrIO3a2fXz9
	J83+QoToQBaud+Pn2D/hKeGTB/iQ+CDyDeI5SIBNmBjO3hBfO1IwcGZYF7eF4zfLZNVeOMtG324
	V4xjP6w2JEJreN5zyM1PtcRrVrKOoDcsgsQcjP+btoBNWqE8sM/Kk3bVVXc2b7N0iLCvPcuaYip
	k6GhIuzDDOhhgh+ddkOJ/wKkPJGHLe6JnOqgSVRV8zjmarwQeCR1zwsu3CXyCh6BGVak3NdV+yg
	5ogbRcZs0A662JokvrVG2wvGGgbJEPl0YopYGnxBEYXDwbaI6vDwVLFWv7fl4Mwb6O4pMM0zo0e
	IStRCyUOZmFhrYiqctlAKdNdC0i5NJQFiGC+0pWWARogHuOl8Aj8rxZ4YAifxXAQFl6kyferXaC
	WhzA9QU76v6ZgoANjPpHatMXWhKw4K0iJYawpDM+O6Xdax2WQJzF1RZoQl3LlNejAthn2osfJUy
	2MCtFQm9+/Xv/LjQd0o7fIq5rl5KijBelirFnjdqdcePYuJob63cTv9j7um+OA8vnKnMLW3aLNs
	2TukePQ/rCBdIIzzid5n6VD/1jXFyGHhtd0A8AUjmd9+w7aOTqii9K/gQLJcGqMYWPSSUrUd/1y
	PC
X-Received: by 2002:a05:6a20:3d0f:b0:3dd:a197:edfb with SMTP id adf61e73a8af0-41f339cdcf5mr2411384637.74.1796990703685;
        Fri, 11 Dec 2026 04:05:03 -0800 (PST)
Received: from [169.254.3.1] ([143.248.188.96])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce19621ca2dsm1363929a12.14.2026.12.11.04.05.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:05:03 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Fri, 11 Dec 2026 21:04:53 +0900
Subject: [PATCH iwl-net v3 2/2] e100: remove ndo_poll_controller
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-e100-cbs-uaf-v3-2-4e9f8b1380f8@gmail.com>
References: <20261211-e100-cbs-uaf-v3-0-4e9f8b1380f8@gmail.com>
In-Reply-To: <20261211-e100-cbs-uaf-v3-0-4e9f8b1380f8@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 SeungJong Ha <engineer.jjhama@gmail.com>
X-Mailer: b4 0.15.2

netpoll calls e100_netpoll() whenever the device is running, also while
the tx timeout, ringparam and self-test paths run e100_down()/e100_up()
with the device still up. It then walks a CB list that may be gone and
unmasks the NIC interrupt after free_irq(). With netconsole on e100, the
first "ethtool -G" crashes:

  KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
  RIP: 0010:e100_tx_clean+0x8b/0x5d0
  Call Trace:
   e100_netpoll+0xa8/0x120
   netpoll_poll_dev+0x1ea/0x500
   netpoll_send_skb+0x4c2/0x770
   netconsole_write+0x2e2/0x650

e100_poll() already reaps Tx completions, and netpoll does not call it
while NAPI is disabled, which covers these windows. Remove the poll
controller, as commit 0542997edece ("igb: remove ndo_poll_controller")
did.

e100_poll() also cleans Rx when netpoll calls it with a zero budget,
which can restart the receiver and call napi_complete_done(). Skip Rx
when the budget is 0, as Documentation/networking/napi.rst asks.

Found with Sashiko AI review. The reproducer and the fix were written
with Claude Code (Claude Opus 5.5).

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: SeungJong Ha <engineer.jjhama@gmail.com>
---
 drivers/net/ethernet/intel/e100.c | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/intel/e100.c b/drivers/net/ethernet/intel/e100.c
index 29f203261025..b312b8cc5003 100644
--- a/drivers/net/ethernet/intel/e100.c
+++ b/drivers/net/ethernet/intel/e100.c
@@ -2234,7 +2234,8 @@ static int e100_poll(struct napi_struct *napi, int budget)
 	struct nic *nic = container_of(napi, struct nic, napi);
 	unsigned int work_done = 0;
 
-	e100_rx_clean(nic, &work_done, budget);
+	if (budget)
+		e100_rx_clean(nic, &work_done, budget);
 	e100_tx_clean(nic);
 
 	/* If budget fully consumed, continue polling */
@@ -2248,18 +2249,6 @@ static int e100_poll(struct napi_struct *napi, int budget)
 	return work_done;
 }
 
-#ifdef CONFIG_NET_POLL_CONTROLLER
-static void e100_netpoll(struct net_device *netdev)
-{
-	struct nic *nic = netdev_priv(netdev);
-
-	e100_disable_irq(nic);
-	e100_intr(nic->pdev->irq, netdev);
-	e100_tx_clean(nic);
-	e100_enable_irq(nic);
-}
-#endif
-
 static int e100_set_mac_address(struct net_device *netdev, void *p)
 {
 	struct nic *nic = netdev_priv(netdev);
@@ -2832,9 +2821,6 @@ static const struct net_device_ops e100_netdev_ops = {
 	.ndo_set_mac_address	= e100_set_mac_address,
 	.ndo_eth_ioctl		= e100_do_ioctl,
 	.ndo_tx_timeout		= e100_tx_timeout,
-#ifdef CONFIG_NET_POLL_CONTROLLER
-	.ndo_poll_controller	= e100_netpoll,
-#endif
 	.ndo_set_features	= e100_set_features,
 };
 

-- 
2.54.0

