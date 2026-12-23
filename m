Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045313;
	b=TDW6yvKSnEKp1Jq1snQtDPpnnPJAO0mNko2UC1KPbnyRx07QpSIqT/WTGt7DXDrtySVO
	 vSMsE9glwIZXZ/NrdZsk6QqtUfQTDis9CA/oUJVVCtOw/CMevi1XTjeVknt5K08/xvyK+
	 yiWBsn5FUeaVtPjnjrWfLODQF6fHo8RMGXerV2YOBDUVP/eT/2RPwTbDadoxcljPF7mAa
	 IB83tEGWNyaIxD3dlKvYp557lJ7HWrMP/GM5kfwF0RGZ5nvXXffvGlO1EnPvp4nd4XDED
	 /T/Ghk2EY/0oI4tLZu51rYErOg53hE5KSD9Sre0h7E7fiZPmmrMXEFAq3hhoiPBFNcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=avh+Q6H+AYKbzooSeBG1gQ5glg68KB58D0Gqj2pr09U=;
	b=eO0EUVMfafZtnziYXJG0kP6u4aeEuTVKAclAMXwm/vTdxXpHdyWKFdujijsMgAVMFcpN
	 f6B873JfeUs9Douy6/PUbNOuyldIyrM00C5YQKF6BVvqLXhP2BK1FY+rLBk+/sXJGCa4b
	 g/uN1o8FOKRStSydQwMmgNocBSyil3jCrfz5zchUr8b0lCAeg8FqLCmW6lq0LWjj8Dn4W
	 XVEj68iuCy5EjIM8co9lhnHMKZREUIJv/tyjYOJjKyGm3usd6GOP/PJrz0mdCeccHvPVp
	 YX1KT+tHo9zW+s7uu+ztF6oXM0TikoJ7BCSa8NuaSW9KbTXdhsW6mdKKiru3oLwXanw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YC0u8ivx;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5617D606A336
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 17:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5617D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YC0u8ivx
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b546061d58so4431176c88.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 09:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045311; x=1798650111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=avh+Q6H+AYKbzooSeBG1gQ5glg68KB58D0Gqj2pr09U=;
        b=YC0u8ivxvbmBoyDuBj9Koyno0Y32EAt1eTRlv0WFOQXo1JTni0QB9MByklUlSk+dty
         3Y+zVgy4Q+OrGCpAZF6qv9/9ysF/Hd5sekk3eTF8c6TUfKpKM11d1+aZV3u7ddqUO8Vb
         gGxKYtC1NfkqVI7BWCFmKjp9qmCyArCsIQUCf9PNnOGGttgQIyyGUuHu7RkSn13fgzWk
         vN05Byh6WiJ94kJ4FoPzdTBJMngBeBMLG/PZmXcVtiKIODMAqqKBy8Sm8FeQ4i5A4vjd
         zwjBtg1j0f/aJlj7316NoymAsgVUMA8S9eO5t5ldQRnVslrbnm/9y3PoXR1pORSU31HS
         N3Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045311; x=1798650111;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=avh+Q6H+AYKbzooSeBG1gQ5glg68KB58D0Gqj2pr09U=;
        b=fLYTNRHxEj+VPRkMzohwp8bvUSdCzr1+0X4j/dKzihfESMlknzxIbFYpys0KSVCxB5
         WmiJ4UdIDMFELzEK0Y0LLRhvqzjgliL3pcQLy8mwV2efUb2F9bssV5lzBnJ0L72jzYus
         JfFIleCoBahQI8d8Ze9MvqGr8uyKCnWvaj4iFyRiZRo8OMwX6cMso/0KwSrRJcUVCuXG
         f97s8xdl/mpcB2gIjO9zR0wUTfSheX2+h1HoVfzhahuiwWixAXd6vtncmXn5MMeNnYxK
         0pP3MRSaHTqOKGwiYjtzHe+RE5M6h/setUr3Y7UZawrkIlf96zfEsvWLbR8zHSAodTJA
         PToQ==
X-Forwarded-Encrypted: i=1; AL+hErFQqOIPhlGvmrCUFAazXjS+qhzwG3rCjMjx+lL75pDtgHilidyKaNxS5xYx2/ZoJl4a8HwjgYs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHn4az70cV+fMqkLIsCKy8/IWMt2LXfRg3Hv2ulPUTABmKI6OLX
	gJ7R1300zGMYhIkHkY52kuCEr3g9GPlCo3YGSSbC+tA3M0YO7B8JX8EoGTwH0xD8TQZWUtGi
X-Gm-Gg: AZFdTZfw6W2DZoVpKJ5QSHDhDZRMVgcqM0dWtm6HSG+Ezx4Aw8pOuwQJA+ndaMct3u8
	i660GzfK9jbDUrM5PewetUHywvs9tg5ijp0bvaZMW/PLSmV5kUhaeT/MWBJttgjqeV5EC4n7j2O
	KGOIbJhruWt9A2uTWmGHHj9OyBqWNlSsYRKv3VMtYqlzEcTvESxq/iQtWfGHA3kh4PRgR6tQiCE
	HEhDXl8lKros7C3GyLjXt63d+hp8ue9uOZ+050C6vcjZBDOkiJxtu/oULYOooaHnuPASIIJyolK
	icgqVxO1jTpQtF0R24oDjV5fN4Kcoi6mmfuzFuJF2V1TFaKIs+TCVEa5+OamW8rfSxJ1MgzXKS3
	okSFNPTbYAKM5XIy/1w23PICkdg22+DYiUMB5R0tlJpx2gpzheD9TKKFy9VQQtn3rbLQVia9mVR
	oDSUN0+mLMWf2Wg0/5lp2xczrIEwu3NvDE0poj9TJRmq/LYu+/fwn4Slb/Fz4asN/XaJUuTFKNi
	TNkTy6hAG4SQguaspS15wxXXutQjiP06sh6zneOaz8llVp6gbMoknT9qdfWad3Jlax7UXI89n8S
	vtzE/QKnhqzTAXphuZuOtcbjWONXoiFgt/OF4SwIB8S1snAU+PrcNa+SKxplEC5Q+eYBF7MFKZs
	jhygPcd6XmR4GekxWdrD8x+d+emvTgGARlsrm
X-Received: by 2002:a05:701b:4509:20b0:1c4:cf99:8beb with SMTP id a92af1059eb24-1c9b7414440mr5120786c88.11.1798045311208;
        Wed, 23 Dec 2026 09:01:51 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm43742796c88.5.2026.12.23.09.01.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:01:50 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: "D . Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>,
	Mahanta Jambigi <mjambigi@linux.ibm.com>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org
Cc: Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] net/smc: update link references in smc_cdc_msg_validate()
Date: Thu, 24 Dec 2026 01:01:45 +0800
Message-ID: <20261223170145.74857-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

smc_cdc_msg_validate() overwrites conn->lnk directly when a stale CDC
sequence number is received.  This bypasses the per-link connection
count and link reference held by the connection, so the link can be
freed while conn->lnk still points to it and QP completion then
dereferences the freed link.

Use smc_switch_link_and_count() under send_lock, as the connection
switch paths do, so the old link reference is dropped and the new link
reference and count are taken.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 net/smc/smc_cdc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
index 32d6d03..bb389da 100644
--- a/net/smc/smc_cdc.c
+++ b/net/smc/smc_cdc.c
@@ -319,7 +319,8 @@ static void smc_cdc_msg_validate(struct smc_sock *smc, struct smc_cdc_msg *cdc,
 		conn->out_of_sync = 1;	/* prevent any further receives */
 		spin_lock_bh(&conn->send_lock);
 		conn->local_tx_ctrl.conn_state_flags.peer_conn_abort = 1;
-		conn->lnk = link;
+		if (conn->lnk != link)
+			smc_switch_link_and_count(conn, link);
 		spin_unlock_bh(&conn->send_lock);
 		sock_hold(&smc->sk); /* sock_put in abort_work */
 		if (!queue_work(smc_close_wq, &conn->abort_work))
-- 
2.50.1 (Apple Git-155)

