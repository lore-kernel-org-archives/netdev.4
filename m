Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518589;
	b=vetjFkAUynmjHXE9KHyaGZmEQW+1V3U7YWr5/GE+X3zxOHHFhd/rcGXCQHawnjH66+56
	 02lCgtlm8Se/l6A4oKgum7Rc00J6vXj21GHU+GpNJacawredGBh566TS3rdnDnWJsNrbJ
	 +sY/9FVLlN2YwC88XgkOU2u/S+oxoMsCaMJGqv34wNC7gzk2enBsK46HmHxZ5FDJeOHLr
	 KEtSd5/Ad0TcMS5l1/Gsl+HKPUryPDeFhmh1ARKD7OvYz0Dal9ypHQM6OrLBBi8ssyfVV
	 oQ7pHeJV2JcLlp6mFeMONBhq1YyjPnQNOGuL/c2sdmN+Ldb+C4FR7YmjsgOTsH3SHGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NNbAEK5mzpK8Tk+ghZnqO9AAd8t/52kYTIGUtN5N/lI=;
	b=JdZxWKZnNNmUODCOaEuzGJA8pglpMBatQlhWtaJRvWriBWZhXdBXbdXYp2XdaenF1ki9
	 K2E426MRYHvrD0DUu0vB58gjh+CvOGI8bnwIcL8rzryvQPnB0PUwXB1EOzMV3d4gd9/jc
	 XfuBp66JHmgpXCx3EKzGNfTpDFkNAjnRaOPpMzHlHjyxUZenqCOFms5ZPjVq0g5MyQ93F
	 0XJzpCW+145G6pWTg+P4bmGgdLJfOwjWTP+MldyWTirMBRW/Tlmu1Yo4wPGYAqWh8fVcQ
	 fwj0bGBiAI/Z9ajuRN1DI1CydAOJEvoJsVsE6ZGDuODnq3SzpAqN+67anGqqmDvWuDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=gRfMklTL;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 513F5606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 513F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=gRfMklTL
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94965745d92so87451385a.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 06:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797518587; x=1798123387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NNbAEK5mzpK8Tk+ghZnqO9AAd8t/52kYTIGUtN5N/lI=;
        b=gRfMklTLX8uI347Y865gZHh2c4AfQwO4BeSkKf7adMFGa09h7o39ArjG9Atb3/ota/
         u+kX1EOqTbmx2kCfxC+cqn4vsabiD8w3w4TDNm+cf86jU9bP30Y0KxpkcGLcHAVYdvM5
         lT4fas+y6K1nJRsCPGlk1FOKKHvV7T4V9SRHI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518587; x=1798123387;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NNbAEK5mzpK8Tk+ghZnqO9AAd8t/52kYTIGUtN5N/lI=;
        b=0DaY8lQEU6ha6VUsSxQ1SWhsGVEmfySzzEnMjADvn9YiaxHx0XpKu5X8saBKtOFaF2
         EnnsQRnZdtN37CqarsNYDZGxAME3RwTC3OlZ6c/iAKN4OfI5/qO+F7kuHmBw172r/+8V
         TSHhlGwEinnYpNk+UxOI6A5Gvw/5dqlwcjvzHfhYUh07Z4kt6DxUA7KAbed5446FRhxb
         0BecSVRQsiJd71HgD0PBI0RIpek2D0aQsxTMb0LlWSyUbaCTMOGcszUCfIXaWxCTNmIs
         T6eweAHtSWGIbrujynek9gLiYRTbd3uKIa4lbGyig7vPAl1qnhm8Ird3ujZIxMEJtJx8
         N5kQ==
X-Gm-Message-State: AB4q+uE64Lvnbplq9KGi7ZI/Rgo6UL+IZeN69kdbrjC+TnQ90XH3sU+F
	3RkgVkaL3cmET2aDe5B9cVUqk0Rb9U6kGOYNQWxxxUhKr8lobYnzssEAHF9RHIc5Yba6Lir9WOU
	SY8vNOw==
X-Gm-Gg: AZFdTZcVFocR+ggwNlbL8NkSP8lDZTFB5X0sG//y4V5HxlTfBpFBFi35mz2132DGJmN
	rUSY484E8JkEvgh6deHCLQNqZTMc5/e+oHVmWMk7p6aDYnYI+m/mnkDs79/OKnsgYsOEmd4B9mW
	nRb2JDMU9GIv5Agew/SgSB6znHy9/+glPPO+8sMkyPc4ZS7OENcrgkM7nEkaeN7H1wtEy5da/hM
	UgO/cJ40us/3DtdhnlGmUCsi8n+Dhat5UMyy8Msr2k554I5blwjXctazQWhpEXaHANiXMEaYfIQ
	tZ6G6xBcD+XO8lIrU1qi/KW9YR+lRFyEUswL2hfg04/Sex3A9loCNuk3fGydCz2pCjs1IEdJPU8
	nKMKTlrjdoFBGIhlxrWl1Ok3ycvv8yZSWE41Hp9dXpfJBS5JDyguq8xSLSZe7doQvRIoBnm2w46
	dsZraK88+MuZgmbIeNt74v/RCiJtULAY3ewrbenrr7tGO/dZWAjaL06ATiMtjzKBUy/33EUG+dk
	Jo/Pcl1EFWQ06cFPYNAlmjvvNl+qyIGoWWU52QU49JqLV3b6nRIc0/1q52EsQNumguVh3Gd5MtA
	kfpQumcCFCn3wavdCFKp7ugan4WdCEn/KiXwUEPr8KiQlvCvcu8zjIx4wGiuv6KrXSWA5R5139r
	sseWlciFUKOlg+txZtx/5aKdPffOa0EwTnjgXGG9PVezh8PZaKwYci2uO1meMc7kdQS6EqHIa2n
	jwnrJ8x/bSVGSaZ8ZFngqV
X-Received: by 2002:a05:620a:a188:20b0:949:733e:ddd8 with SMTP id af79cd13be357-94f126c99e0mr246942785a.54.1797518587210;
        Thu, 17 Dec 2026 06:43:07 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e49f3b6b3sm271956785a.6.2026.12.17.06.43.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:43:06 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Eran Ben Elisha <eranbe@nvidia.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Adriano Cordova <adrianox@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v3] net: re-notify tx_queue_len when a qdisc resize is rolled back
Date: Thu, 17 Dec 2026 09:42:27 -0500
Message-ID: <CORE-ATNO.v3.r0.20261217093255-1@mojatatu.com>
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

The issue:
netif_change_tx_queue_len() notifies NETDEV_CHANGE_TX_QUEUE_LEN with the
requested length, then calls dev_qdisc_change_tx_queue_len(). When the
per-queue resize fails, err_rollback() restores dev->tx_queue_len but
does not notify again, so listeners keep the rejected length while the
device reports the original one.

tun, macvtap and ipvtap resize their rings to the rejected value, and the
rtnetlink NEWLINK reports it too.

The Fix:
Re-fire NETDEV_CHANGE_TX_QUEUE_LEN on both rollback paths after restoring
the original length, as netif_set_mtu_ext() already does for MTU rollbacks.
If the rollback notification is rejected, emit a warning: the rollback
cannot be undone, and listening notifiers may still hold the rejected
length.

Some context:
This regression was found while analyzing the per-queue partial-resize
rollback report (Link below); that per-queue rollback is a separate
net-next fix.

Conditions to recreate the bug:
- a multi-queue device whose per-queue qdisc is pfifo_fast (netdevsim
  with four queues works) brought up, and a process subscribed to
  RTNLGRP_LINK.
- a fault-injection kernel with CONFIG_FAILSLAB, CONFIG_FAULT_INJECTION,
  CONFIG_FAULT_INJECTION_DEBUG_FS and
  CONFIG_FAULT_INJECTION_STACKTRACE_FILTER; arm failslab over
  pfifo_fast_change_tx_queue_len() with ignore-gfp-wait=0.
- change txqueuelen: the resize fails with -ENOMEM, the listener sees
  one NEWLINK carrying the rejected value, and the device falls back to
  the original value without a second NEWLINK.
- CAP_NET_ADMIN in the device's network namespace (unshare -Urn).

Fixes: 7effaf06c3cd ("net: rollback orig value on failure of dev_qdisc_change_tx_queue_len")
Reported-by: Adriano Cordova <adrianox@gmail.com>
Link: https://lore.kernel.org/netdev/20260928142233.1131459-1-adrianox@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
Changes in v3:
- Check the return of the rollback notification and emit a warning on
  failure.
- State in the commit log that both rollback paths re-notify.
- Considered comments from Sashiko nipa:
  https://netdev-ai.bots.linux.dev/sashiko/#/patchset/CORE-ATNO.v2.r0.20261209023921-1%40mojatatu.com

 net/core/dev.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index c39a588d9c0a..14b792c7906e 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10211,7 +10211,7 @@ EXPORT_SYMBOL(netif_set_mtu);
 int netif_change_tx_queue_len(struct net_device *dev, unsigned long new_len)
 {
 	unsigned int orig_len = dev->tx_queue_len;
-	int res;
+	int err, res;
 
 	if (new_len > S16_MAX)
 		return -ERANGE;
@@ -10232,6 +10232,11 @@ int netif_change_tx_queue_len(struct net_device *dev, unsigned long new_len)
 err_rollback:
 	netdev_err(dev, "refused to change device tx_queue_len\n");
 	WRITE_ONCE(dev->tx_queue_len, orig_len);
+	err = notifier_to_errno(call_netdevice_notifiers(NETDEV_CHANGE_TX_QUEUE_LEN,
+							 dev));
+	if (err)
+		netdev_warn(dev, "tx_queue_len rollback notification failed: %d\n",
+			    err);
 	return res;
 }
 
-- 
2.43.0

