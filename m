Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516090;
	b=ssFLBUa+XHMa3wG7OEFn4BomPxKUYxfxGMG2K7L+dId3MtHxokjPamflm1gU8Ppy1vYz
	 106u430Gsk/GLWBQNb8lCQsJQ1tlvjbjoR/1zRXeeG0LYW3YD4joh3MtOrl291bCowddG
	 dEFgZCqNaJIlnvoqPoOdpdzFFhw4YhcStktkNsDHL02UjxL4IF9wW37myTm7XxyRB2IdP
	 pUbYxHSk0WRan9q09BApoOHPAW3MkWKKwonJ75++2CH0K890qHe+0sLVqI+XLvOKohUR3
	 bZAJBQHLiC+aNYjfb9eI9Fp1E00qyaYkrJJKkEheUGLPpXIHKZG10IE5NCYSYWUlI/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516090;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VWunDfgym9RBfmBtBY/9js3+Soc8AZkWLWwpNzIrkqE=;
	b=p6uMFH+r0/UvW2wLdfCSTMHb/2uPkKq0x6mRrsGDo/SoEc0tBRzs1vKqrHL7VDFcFIEv
	 Qm18P8WUU/BokkdZnQlbstIjTyOU6JvQ+NjkwIofQams+T9Jq1MnvCaWVvSe5acNs52vP
	 dkm75GsATR9LC7AEGHfckHd4y3PA1/NoRDAbjaWxX31EyihFDhBCBV6Jar+d9+bOytpNj
	 mGZwa17vXfTyhAp+vm+bv8vEEC27tSzXMev6HhhA9aYV7m8NXzL3jrsOEwWiqlF8dFmyP
	 i/8Oeiu5RhElKE2qGgKTEI+fWbTzWk8yBXJrULR819j/PzajKQRbA4N2Shk1YC/h77w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.49
Received: from out28-49.mail.aliyun.com (out28-49.mail.aliyun.com [115.124.28.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CAB0606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 03:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CAB0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.06791655|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0247105-0.00601428-0.969275;FP=12032613615841953589|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045023102;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=13;RT=13;SR=0;TI=SMTPD_---.kY7bIuk_1798516079;
Received: from nj-vm-261.pxvirt.local(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kY7bIuk_1798516079 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 11:47:59 +0800
From: Xiaolei Wang <wangxiaolei01@kaihong.com>
To: jmaloy@redhat.com,
	tung.quang.nguyen@est.tech,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	tuong.t.lien@dektech.com.au,
	ying.xue@windriver.com,
	wangxiaolei01@kaihong.com
Cc: netdev@vger.kernel.org,
	syzbot+d00b329f053c4ed77a7a@syzkaller.appspotmail.com
Subject: [PATCH] tipc: fix uninit-value read of destnode in tipc_skb_dump()
Date: Tue, 29 Dec 2026 03:47:47 +0000
Message-Id: <20261229034747.1730864-1-wangxiaolei01@kaihong.com>
X-Mailer: git-send-email 2.34.1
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

syzbot reports a KMSAN uninit-value on the TIPC tracepoint dump path:

  BUG: KMSAN: uninit-value in tipc_skb_dump+0x238b/0x2cc0
   tipc_skb_dump
   trace_event_raw_event_tipc_sk_class
   tipc_sk_filter_rcv
   tipc_sk_rcv
   tipc_node_xmit
   tipc_node_xmit_skb
   __tipc_shutdown
   tipc_release
  Uninit was created at:
   kmalloc_reserve
   __alloc_skb
   tipc_msg_create
   __tipc_shutdown

When a connection is still in TIPC_CONNECTING, close() makes
__tipc_shutdown() send a FIN built with SHORT_H_SIZE.  tipc_msg_init()
only initialises the first SHORT_H_SIZE bytes and deliberately leaves
word 7 (the destnode field) alone for short messages, while the skb comes
from __alloc_skb() and its tailroom is uninitialised.

tipc_skb_dump() formats msg_destnode() unconditionally.  Unlike
msg_orignode(), which falls back to word 3 through msg_short(), that
helper is a plain msg_word(m, 7) with no short-message check, so dumping
a short header reads 4 bytes of uninitialised memory.

Only print the destnode field for long messages.

Verified with a KMSAN-enabled 7.4.0 kernel: a short-header FIN sent from
__tipc_shutdown() reproduces the report before this change and produces
no report after it.

Fixes: b4b9771bcbbd ("tipc: enable tracepoints in tipc")
Reported-by: syzbot+d00b329f053c4ed77a7a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d00b329f053c4ed77a7a
Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
---
 net/tipc/trace.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/tipc/trace.c b/net/tipc/trace.c
index 7d2931521e0eb..d863094ca0380 100644
--- a/net/tipc/trace.c
+++ b/net/tipc/trace.c
@@ -71,7 +71,8 @@ int tipc_skb_dump(struct sk_buff *skb, bool more, char *buf)
 	i += scnprintf(buf + i, sz - i, " %u", msg_hdr_sz(hdr));
 	i += scnprintf(buf + i, sz - i, " %u", msg_data_sz(hdr));
 	i += scnprintf(buf + i, sz - i, " %x", msg_orignode(hdr));
-	i += scnprintf(buf + i, sz - i, " %x", msg_destnode(hdr));
+	if (!msg_short(hdr))
+		i += scnprintf(buf + i, sz - i, " %x", msg_destnode(hdr));
 	i += scnprintf(buf + i, sz - i, " %u", msg_seqno(hdr));
 	i += scnprintf(buf + i, sz - i, " %u", msg_ack(hdr));
 	i += scnprintf(buf + i, sz - i, " %u", msg_bcast_ack(hdr));
-- 
2.34.1

