Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313326;
	b=kQuKEWnjC8pIW0JWlxXDSH5ZMTjVh6G6ih/K+Me396gsEYVWWRxGCNUTrWLGIXl/jS4E
	 KA5UgDKpyeDobC0KrHV5jdJeBJ0SiiMmdv2eB2UvS4+hculbR/bTZLZLAJ9t7Twfg1Zcf
	 /Vxe3n6UxomWco4niVEL8WEkp9+kN9PbQFqKPnhhbatgJXABXSUdKj9Qtw58AWW8i5N0C
	 mCTSx2HHPpcc2bN3fNg3iIKV5GVf0FVJK8HWrGCTPAG4vjdzDbBMypPjgLZzClI4UErQQ
	 wAYziPMp+wXtHu2Y2kw/MyTPolkU7cXfnPpIEbImSIWR74MYm6QWMMWm8TTFpf2tMyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313326;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:To:
	 Content-Transfer-Encoding:Received:Date:Message-Id:X-Lms-Return-Path:
	 X-Original-From:Content-Type:Cc:From:Subject:Mime-Version:X-Mailer;
	bh=1o7RLcK5CnMTo9uedcJITLTIHKxEQlmRziEM8maSmYQ=;
	b=U/dSU0i/EFXoEPZE9GQWz8o2i7sBJ8cdRXR6Yqy5J9bl2oqBA6II3NKbgJ1c4vCvelLI
	 oFtiLp/N5+Vi4PMwIxYkIbtixdadClCWX4ECZVpGOmx32CFVj8BdxcFwDIMJXVWoewIDm
	 dJYwWSe7SD+8vQdPlqfAEWRWy2M4K3xVTFC6RcVZEnkbbK4YHZIr+H+582EveLrQ6jb99
	 51NPAu5Ruykhxbtb3LObpZLCDxKTmj2vGw5A2fGerIcfnbw9EBpsOY0DkoDUWmiperPoe
	 Hxcubel5NFCvzTLG3ycAGzOGcBwDxxJNoJuARgNTRlVPq6mPQgxKFe+9e7bf/MeM2MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.75
Received: from out28-75.mail.aliyun.com (out28-75.mail.aliyun.com [115.124.28.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C39CC606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 05:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C39CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436328|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00758801-0.0118841-0.980528;FP=10148203262575658439|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033071069091;MF=haoruiqiang@kaihong.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kO7bOGq_1797313319;
Received: from localhost(mailfrom:haoruiqiang@kaihong.com fp:SMTPD_---.kO7bOGq_1797313319 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 13:42:00 +0800
To: "Eric Dumazet" <edumazet@kernel.org>, 
	"Neal Cardwell" <ncardwell@google.com>, <netdev@vger.kernel.org>
Content-Transfer-Encoding: 7bit
Received: from ubuntu24-dev.. ([111.204.253.98]) by smtp.feishu.cn with ESMTPS; Tue, 15 Dec 2026 13:41:57 +0800
Date: Tue, 15 Dec 2026 13:41:47 +0800
Message-Id: <20261215054147.3563120-1-haoruiqiang@kaihong.com>
X-Lms-Return-Path: <lba+26b20d325+3fae44+kernel.org+haoruiqiang@kaihong.com>
X-Original-From: Ruiqiang Hao <haoruiqiang@kaihong.com>
Content-Type: text/plain; charset=UTF-8
Cc: "Kuniyuki Iwashima" <kuniyu@google.com>, 
	"David S . Miller" <davem@davemloft.net>, 
	"Jakub Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, 
	"Willem de Bruijn" <willemb@google.com>, 
	"Simon Horman" <horms@kernel.org>, "Tim Fuechsel" <t.fuechsel@gmx.de>, 
	"Lukas Prause" <lukas.prause@ikt.uni-hannover.de>, 
	"Ruiqiang Hao" <haoruiqiang@kaihong.com>
From: "Ruiqiang Hao" <haoruiqiang@kaihong.com>
Subject: [PATCH] tcp: roccet: skip the control path until ->init() has run
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.43.0

The private area of a TCP congestion control module is zeroed without
->init() being called for sockets whose connection parameters are not
known yet: tcp_reinit_congestion_control() does it for CLOSE/LISTEN
sockets when TCP_CONGESTION is set before connect(), and
tcp_assign_congestion_control() does it for every new socket when
"roccet" is the default algorithm.  ->init() runs later, from
tcp_init_transfer(), i.e. not before the connection is established.

ACKs can be processed inside that window.  On the active side the SYN-ACK
is handed to tcp_ack() while the socket is still in SYN_SENT, before
tcp_finish_connect() is called, and tcp_ack() ends in tcp_cong_control(),
which calls roccet_control() unconditionally.  The control path then
drives the state machine from a zeroed struct, and update_srrtt() trips
its curr_min_rtt == 0 check:

	TCP ROCCET: Recorded curr_min_rtt is 0

That check is a deliberate tripwire for the division by curr_min_rtt
below it, so it should stay armed rather than tolerate a zero.  Instead,
do not run the control path at all until ->init() has set the private
state up, which icsk_ca_initialized reports.  roccet_reset() initialises
the RTT state from scratch afterwards, so nothing is lost by ignoring
that ACK.  The other callback reached before ->init(), ->pkts_acked, only
records samples that roccet_reset() later overwrites, so it needs no
guard.

Reproducer (roccet has to be the socket's CC, which requires CAP_NET_ADMIN
unless it is the system default):

	setsockopt(fd, IPPROTO_TCP, TCP_CONGESTION, "roccet", 6);
	connect(fd, loopback, ...);
	transfer data

Before: dmesg logs "TCP ROCCET: Recorded curr_min_rtt is 0" once.
After: the message is gone, and the tripwire is still armed for a real
zero-RTT state.  Loopback transfers behave the same as before the change
(cwnd reaches ~139, rtt ~530 us).

Fixes: 819d59638796 ("tcp: Add TCP ROCCET congestion control module.")
Signed-off-by: Ruiqiang Hao <haoruiqiang@kaihong.com>
---
 net/ipv4/tcp_roccet.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/ipv4/tcp_roccet.c b/net/ipv4/tcp_roccet.c
index 04b9e5246612..a6304f2d8796 100644
--- a/net/ipv4/tcp_roccet.c
+++ b/net/ipv4/tcp_roccet.c
@@ -1306,11 +1306,19 @@ static void roccet_drain_update(struct sock *sk, u32 now)
 static void roccet_control(struct sock *sk, u32 ack, int flag,
 			   const struct rate_sample *rs)
 {
+	struct inet_connection_sock *icsk = inet_csk(sk);
 	struct roccettcp *ca = inet_csk_ca(sk);
 
 	u32 now = jiffies_to_usecs(tcp_jiffies32);
 	enum roccet_state prev_state = ca->state;
 
+	/* ACKs can arrive before ->init() has run (the SYN-ACK is processed
+	 * as an ACK before tcp_finish_connect()), so stay out of the state
+	 * machine until roccet_reset() has set the RTT state up.
+	 */
+	if (!icsk->icsk_ca_initialized)
+		return;
+
 	/* Update ack rate. Even on no new acks/sacks. */
 	update_ack_rate(ca, rs->acked_sacked, now);
 	/* Only update RTT metrics if we have new acks/sacks in order to keep
-- 
2.43.0
