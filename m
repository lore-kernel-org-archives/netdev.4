Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500321;
	b=H6VzltCS4d+9tYn/9QUrz8y7KVaCeR9mKljdUuHI+Z6TGCDkf9PefvFu4gJJkVxHKBsI
	 9ck1zpBotKhCfUjxuAMBAFI2XMrGln2iJ3vswglN5Y/DzZBzW39ywSfHFCXhQOi8kNzXK
	 n5+x53oCLxDjRZa0zj5xeQV4M1pkBK5v441I20vEsm8SKrJ+p01sflmDRSQ40s2kdenc8
	 e4WN4LA84w3lfFB6rUEd75MFj5hFWfXCb+6E0DGoQY20RX7+TIwWRJFlnFI0NBFSf1C0A
	 zYrRRPW2fJ4tHtCcLjCeV19tWUk4S+UyXp02L4DCA7HqzSMmvcxAZ7IBbz3mMdHF41w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500321;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d9ps1fL1GscoxyHgjNaqgAYxQIaDnGTOauPtcAqt/bU=;
	b=q2oDvjlzqB0fJh+DtTMrn93FkTLtDJ7/oarvu+jvG0LGtr42blSaFRnK0xFCm1qaCcLp
	 wP4KbQGcJ4RKvMGJyNyZBW02v4TQ7C8I+ZDnQO7HOUKZan1Zc6GrDr4+RfbrVIg6v1ozv
	 JaJ2qVwigEQk//tDUU9MQnY10MnyUd8WW5BTnX2SmmvNaynZlAWyXgpvGwpeWlhNl5O2K
	 If+ZgM6zKbVsvHKNmlWpYIz40j2yGaTLKr4x7mF2+FvUiFx1yiMyXOEjOLd/GhH3cWNA7
	 L71JoTuzZSw18J6i+CMF93f60vlxtXf6oGVLza+OtjwMI3o6+sX/VuS91z7yQSLHRxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D540606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D540606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 9f790402f9fd11f19a56ed5b684f684d-20261217
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:049b4b89-37c6-4d0a-acaa-e957815903de,IP:10,
	URL:0,TC:0,Content:-5,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:30
X-CID-INFO: VERSION:1.3.19,REQID:049b4b89-37c6-4d0a-acaa-e957815903de,IP:10,UR
	L:0,TC:0,Content:-5,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:30
X-CID-META: VersionHash:7db8b62,CLOUDID:f41861993baeead11cdc654f222ce822,BulkI
	D:261217173836K3D3C4O0,BulkQuantity:0,SF:17|19|66|78|101|102|127|153|850|8
	65|898,TC:nil,Content:0|15|50|99,EDM:5,IP:-2,URL:99|1,File:nil,RT:nil,Bulk
	:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,
	BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 9f790402f9fd11f19a56ed5b684f684d-20261217
X-User: zhangminghui01@kylinos.cn
Received: from localhost.localdomain [(114.244.3.119)] by mailgw.kylinos.cn
	(envelope-from <zhangminghui01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 245653954; Thu, 17 Dec 2026 17:38:32 +0800
From: Minghui Zhang <zhangminghui01@kylinos.cn>
To: netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Tim=20F=C3=BCchsel?= <t.fuechsel@gmx.de>,
	Lukas Prause <lukas.prause@ikt.uni-hannover.de>
Subject: [PATCH net] tcp: roccet: do not grow cwnd when entering RTT probe
Date: Thu, 17 Dec 2026 17:38:19 +0800
Message-Id: <20261217093819.667451-1-zhangminghui01@kylinos.cn>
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

roccet_enter_min_rtt_probe() sets probe_cwnd to max(cwnd / 2,
TCP_INIT_CWND) or max(cwnd / 3, TCP_INIT_CWND). cwnd can drop below
TCP_INIT_CWND after loss or ECN. Then the probe raises cwnd to 10.
For example, cwnd = 5 becomes 10, so the probe sends more than
before. With the larger window, the new min RTT can be larger and
srRTT smaller.

Cap probe_cwnd at the current cwnd, so the probe never grows cwnd.
The TCP_INIT_CWND floor still applies when cwnd >= TCP_INIT_CWND.

Fixes: 819d59638796 ("tcp: Add TCP ROCCET congestion control module.")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/all/179179785248.434549.16829837649351382748@kernel.org/
Signed-off-by: Minghui Zhang <zhangminghui01@kylinos.cn>
---
 net/ipv4/tcp_roccet.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/ipv4/tcp_roccet.c b/net/ipv4/tcp_roccet.c
index 23230e315bbc..fea670908986 100644
--- a/net/ipv4/tcp_roccet.c
+++ b/net/ipv4/tcp_roccet.c
@@ -559,6 +559,8 @@ static void roccet_enter_min_rtt_probe(struct sock *sk, u32 now)
 	else
 		probe_cwnd = max(tcp_snd_cwnd(tp) / 2, TCP_INIT_CWND);
 
+	probe_cwnd = min(probe_cwnd, tcp_snd_cwnd(tp));
+
 	ca->probe_min_rtt_until = now + interval;
 	ca->cwnd_before_min_rtt_probe = tcp_snd_cwnd(tp);
 
-- 
2.25.1

