Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316972;
	b=oSnt2L4EHrCLROFiFswLNN85QKpznP+ONR7yCFGRPAdxmD/hW/rfcdQ3VVHbG4mGgAXy
	 x4HDdYKB/T0ILtRoEGVJBuxEZ4t/uhtkqyhcoY7zhZqMpllqX66p5XyS2Qnz/Uc9U/PTS
	 vXJbdI53ilzaNlT6DFGCDQeH4l21nuLqj7eLQxW2UVMXkz4TV+x4GlAqZOgJvXqB6YMKs
	 xCPy/8V9NypY6fOKLr3teYq/8OYlyJuIJ7yzEkCzwOGkFFp6qSJ6jx/d58GddfMj2XmJ5
	 Xzp1s3q2wEnp1V0Ahz5NCp/3gG/yuYxR5MoC2o8fckidT+R6aGjkIhXPLUweN9KOLsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316972;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=nmLeh21TsQdVmQMFTE2ycUTABdre97Fm5yrRu3wcE7M=;
	b=funyMCyAD8Sbx6TB+zlRIU7bmIg//WYO9f058x7tby56K2eSJkO6F0Q6V/oduVfGK8Zl
	 GfykLiOk0WakgwpsYot5fbTQRRUiTZfzhZH8fo3amq8VGeK5muPhLqDBiTCvTusixmb8i
	 RVU3oCiBYxZJ0crKDGJOisZDcFGhIqc08/Zf2VH+qjTlg5Y5n9lqsRbzAA0RakvJE+RSc
	 W/DN2sN/MmnqMPQLGJY2lgac7eg+cOVzrGzl5nyTjzdH1nEy/H1vMSiKg14NHmn1qqUkT
	 nhWwYDUhvR9RiaR4+rGq90PhFl2XV/K2QnUayT+SlGvGMkhQadG3kXiYo3ddKpfEDKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GtbmI65n;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C2CB606A682
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 16:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C2CB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GtbmI65n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=nm
	Leh21TsQdVmQMFTE2ycUTABdre97Fm5yrRu3wcE7M=; b=GtbmI65ns9ygK1PV7Q
	ECqhKlhUmOTCeOnNzGaQCJpk//49On7LTyxoonG6iIEccXKScJAUjOr9OJS/F7Jw
	XHtCkt2O60LtDdZm4onSiexuhMOZhW4uWI4il9RQEm06kyDoZA7WtiG6bIytq+iC
	T63m9lakFAiULVyvGAuu1/yuE=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDXf6PRnhFr5DHEMA--.60246S2;
	Fri, 04 Dec 2026 00:54:43 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: jmaloy@redhat.com,
	tung.quang.nguyen@est.tech,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	tuong.t.lien@dektech.com.au
Cc: netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH net] tipc: Fix skb leak on multicast synchronization failure
Date: Fri,  4 Dec 2026 00:54:40 +0800
Message-Id: <20261203165440.1053583-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wDXf6PRnhFr5DHEMA--.60246S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Jw1kCr4UJw4rXrykAw1DZFb_yoWfAFXEqF
	1SkF1xKw48CF1kAF4UGayDtF1kXw48XFn7Ww1IyFZ8K3WDJ395Cr4v9r1furZ5WrsxCas8
	Jw4DJFyfZw13ZjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRtUUUDUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7hP6aWsRntM30wAA39

tipc_mcast_xmit() calls tipc_msg_reassemble() to prepare an skb
for local delivery and queues it in localq. If the subsequent
tipc_mcast_send_sync() fails, the function skips local delivery
and purges only the original packet queue, leaking the skb in
localq. Purge localq before exiting on synchronization failure.

Fixes: dca4a17d24ee ("tipc: fix potential hanging after b/rcast changing")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 net/tipc/bcast.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/tipc/bcast.c b/net/tipc/bcast.c
index 10d1ec593084..086e2a953a13 100644
--- a/net/tipc/bcast.c
+++ b/net/tipc/bcast.c
@@ -409,6 +409,7 @@ int tipc_mcast_xmit(struct net *net, struct sk_buff_head *pkts,
 			if (unlikely(rc)) {
 				pr_err("Unable to send SYN: method %d, rc %d\n",
 				       rcast, rc);
+				__skb_queue_purge(&localq);
 				goto exit;
 			}
 		}
-- 
2.25.1

