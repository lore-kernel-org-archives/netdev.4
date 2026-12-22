Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900471;
	b=w30HY1mQlerbLXLeqHxU6n+uW2yw2wl1l7kACZzaMsZfXddx5rRq6cfMG1h/uzcb8CFA
	 8IlZazIYFzNbXTDblYjnf6penJyBXdnRe+5KCet+K3pCk5KmppSZvgftcAD+WUvU1G/Zw
	 erUcX4feKCLjfW8ge9EbcudNJfyfz7zbB7PE0N0mBH1VszT1bhK309Tq6pET9Rh0TCueO
	 2PH9ZlazKKsSWBwbDCBdSlGKX8cKtIs4Q0f09DtgTX5YobUl9pUeOkyCzC84KL86TNSFY
	 GqSDkaj9dOtpi1btOFVRiUO/GgBW6inmkvQNk/YkVVYCohDNPvdGDbCuNrOScq7pBsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=A2IHNGX6aLuy2ZnjChB9fIwnjj3DDCyZWsNBTwkohdY=;
	b=Ic8OBb7gaAuTZy+UYDmpSV7TLFukzEBv3S4WLsF1P4ZgMJW049LhI2JUT/+znhahgziJ
	 OqOCYMvG9Tcvy4S45ERxMAlraIZx+N7vWFsN7qPKrvnRH5gY4F4bDUtVvm1iOIzM/l0/Z
	 bCmBdQXqYREXXCciMHKAmomjQdpciZsUCkkcTVKvWHQdCh8/fQKQDFSkMbL+Mw6PBs9Bd
	 ly5nuvqT+RCKmW0udgeTAr4rGcMIF1Mz6auRNL6KIJo6kXei7/YISeTq2C/7lbMGLz3RW
	 BJxwYsw415xx1t6TTru73SvPpWAmYlHYT5RjxR5FcLEZmFaz8iyu2S9F6pCq/wpbDNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=vzaAOnKF;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04FB7606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 00:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04FB7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=vzaAOnKF
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-923e1902276so1753626d6.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 16:47:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797900470; x=1798505270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A2IHNGX6aLuy2ZnjChB9fIwnjj3DDCyZWsNBTwkohdY=;
        b=vzaAOnKFHEuIkmHtu06Sli6AavJCfkrINHh3xkNvOAvfCOXu+AhxWfwmdkQ3GQw773
         MImm9Z0F0tk0AJJbiPGCSSrfAYjYBovPtVkL6JtJDt17mMftLqpvJtBFMdBgCTIynR8Y
         +4pOdySRh9cA7O53ZMA6wKx3f5+HZu7C9DBNY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797900470; x=1798505270;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A2IHNGX6aLuy2ZnjChB9fIwnjj3DDCyZWsNBTwkohdY=;
        b=VO5Lyvp7pXuKw9UhU7of+gzyBdcCEhvnkDnzLfdO7LC2S6ZxYqw0St7L4W9+v1YrAI
         cyYmBrLPsZ0Ixrt+fWEmNbxEpLwKWE4PJtO1WT7Wet/aOdM8Ja4wG/TmkMvoelTmCBGv
         n8q8eb8ZGFN0iu7DVXV2+M5einOB/s0t5LVXaYBuG8cnlvNNmO49SD0y7/GkfxUs4WfT
         FzBB9QOF/0XAzd2W1cSVnsn0JVvxUkoivevUlmBZtxVYqihGpJ+y6823EPo0xD1keJQA
         XQyzcI/DZ0exyjd0CQ8WbK957SXfFCHNR0SNPBWwk4oUPDeQO4TLV/jSdPcoaCUcv78g
         hJAQ==
X-Gm-Message-State: AB4q+uExrUbYzYUOAhbkz8nPqPcksa6Z6C5+wjVqHt/Kic1uJeRfecpS
	eKU8cybB96dCAk1+eCEJ464T/f4LiRr7YnkEI3XAlMA+2xtpP4lr2f7Utib/oTmAHoLF0VHfOol
	Ey16HfQ==
X-Gm-Gg: AZFdTZfV3Za5ksA2Mk744qazFvociSN95oQSDvmZC2MFDAh2ASD49htyPQFKko5YBro
	Rm7p8qApjXxMVbVBGxv87EJ7UmSEq2acckmDjxBfJUTrdUZitGX9VosR2Las6KBsrKU5ec0+6LA
	A3+gwhLjz8ilz5nUm8qkLxEHXY4++qdThAVIm0+O2PMjvq3LutVQRGIXPIYgs9IItIs0OOX3Y3b
	7vfIqv0YdGg86JVn1pKLeGPqfr/ID0KvVzLV669i0buhS3AW7zqDTeT9tYGz3AjTU7V6A21gIqw
	KN9wqDO2xD6lKVLLT4k7ZvMT/Kb7aPozCG+UKwTIaFaZkCac5+dOGJ/JXjCsaFCIz4Y+XXegRIx
	MRhW0PNzdoPocTVQH6XEe1cB7NHrNdG1IQF64mFtI78yrbepnU5TraJS+2kOI9SEzuafhbj7MUs
	IfPJu2+0L3tWdps6GqyPB8DWGLhdZrB9jF31kxddhfYYLTelEFIpFehXj3ztmrng/A7m0gb7ewN
	LyzsvNR6gGBdtxjmf+7KQ0cuuTGPW74TYajK5HiX/MYDr8bLuYGnBUvm8PbufV4Dz6Pkru25Ngy
	akRfnHNaef47nv2c/lofolq6IGRdw9hKUdFWnHWwD1PZ+XZaQUYS9uUgfUK4i9qy/2VtChrKLyP
	r557eLnYtgTbXw9ZZI3UDkwYkZzQ78ST34mS6p78lXvuGSjjkMdaClYDtV+S7bVC4u+wWu/2XjJ
	v6c5Dgo88EzgjE6NzGUqVAMg==
X-Received: by 2002:a05:6214:3215:b0:924:6951:1013 with SMTP id 6a1803df08f44-9249fc8309bmr11593656d6.26.1797900469761;
        Mon, 21 Dec 2026 16:47:49 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2ff30sm65590556d6.31.2026.12.21.16.47.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:47:48 -0800 (PST)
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
Subject: [PATCH net v4] net: re-notify tx_queue_len when a qdisc resize is rolled back
Date: Mon, 21 Dec 2026 19:47:16 -0500
Message-ID: <CORE-ATNO.v4.r0.20261221191004-1@mojatatu.com>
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
Re-fire NETDEV_CHANGE_TX_QUEUE_LEN on the qdisc-resize rollback path after
restoring the original length, as netif_set_mtu_ext() already does for MTU
rollbacks. Unlike the MTU path, NETDEV_CHANGE_TX_QUEUE_LEN has no
pre-change veto, so a rejection can arrive after listeners have been told
the new length. If the rollback notification is rejected, emit a warning:
the rollback cannot be undone, and listening notifiers may still hold the
rejected length.

A notification rejected by a listener only restores dev->tx_queue_len and
does not notify again. No tap ring has moved at that point -- the ring
resizes are all-or-nothing -- and a second notification would repeat the
allocation under the same memory pressure that caused the rejection, and
on success wake subqueues marked with IFF_BACKPRESSURE. The rtnetlink
NEWLINK broadcast of the rejected length on that path is pre-existing and
is left as it is.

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
Suggested-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
Changes in v4:
- Do not re-notify NETDEV_CHANGE_TX_QUEUE_LEN when the first notification
  was rejected: gate the rollback notification with a notified flag so only
  the qdisc-resize failure path re-notifies and warns (the notifier-rejection
  path restores dev->tx_queue_len without a second notification, matching the
  behavior before this patch).
- Drop the errno from the rollback notification warning: the only listeners
  that can fail return NOTIFY_BAD, so notifier_to_errno() always yields -1
  and printing it looked like the underlying error (Sashiko nipa Low:
  https://netdev-ai.bots.linux.dev/sashiko/#/patchset/CORE-ATNO.v3.r0.20261217093255-1%40mojatatu.com).
- Considered comments from Paolo Abeni:
  https://lore.kernel.org/netdev/ba35ff52-1fb5-472c-99ca-d91f2e029a49@redhat.com/
- Considered comments from Sashiko gemini:
  https://sashiko.dev/#/patchset/CORE-ATNO.v3.r0.20261217093255-1%40mojatatu.com
 net/core/dev.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index fc8b79d604ce..a5270477aba1 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10215,7 +10215,8 @@ EXPORT_SYMBOL(netif_set_mtu);
 int netif_change_tx_queue_len(struct net_device *dev, unsigned long new_len)
 {
 	unsigned int orig_len = dev->tx_queue_len;
-	int res;
+	bool notified = false;
+	int err, res;
 
 	if (new_len > S16_MAX)
 		return -ERANGE;
@@ -10226,6 +10227,7 @@ int netif_change_tx_queue_len(struct net_device *dev, unsigned long new_len)
 		res = notifier_to_errno(res);
 		if (res)
 			goto err_rollback;
+		notified = true;
 		res = dev_qdisc_change_tx_queue_len(dev);
 		if (res)
 			goto err_rollback;
@@ -10236,6 +10238,12 @@ int netif_change_tx_queue_len(struct net_device *dev, unsigned long new_len)
 err_rollback:
 	netdev_err(dev, "refused to change device tx_queue_len\n");
 	WRITE_ONCE(dev->tx_queue_len, orig_len);
+	if (!notified)
+		return res;
+	err = call_netdevice_notifiers(NETDEV_CHANGE_TX_QUEUE_LEN, dev);
+	err = notifier_to_errno(err);
+	if (err)
+		netdev_warn(dev, "tx_queue_len rollback notification failed\n");
 	return res;
 }
 
-- 
2.43.0

