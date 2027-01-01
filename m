Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796493;
	b=ii1hvuzCIscKNivAxz2Trnr02VYdDMZ5iGyPq+OPtjeaf4MVc9+ndejT2+MtZQcdJZh9
	 RhX9xOirsh++m9YPEqaRBrxaW0orx+Qu3l5wBW25DkRUOtOCPTQg3suMAWbAsJssCbyvM
	 GR3VlQpsJi3i3f44FpDMI8vJi35+8rs4QbY+ZZlGaSYWK6FZA/+vtXqawmyM8POxtsl7N
	 Jzu/0TTHIAXHgzbtOAKE+kRczmAX+FQPH1HrqQgiawkJK0BDiOZXpuKgL8Uxd0irSh2NS
	 nZssljaoEv13YI8nF6IXuJwjURPu4UXpESIbfoUSTXO/1FusLYm2Kh4IjVhAuXFJVXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796493;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SzUv2sJJHj4p6KVZVJj7nKRwqTizwQhKB5LrmwPQxyY=;
	b=w/2MY9GuG5DQd1rnbctR6q1rmzZ0Ogv9xWV03OXJqT4de0E7InY5E790CSevBOdlnGOh
	 iVFSEbhKRNUZv8KUqr3bCNq2qmKtXlFkdkpJ3VnD9qOmIxg5P8UzpUFsvYH3Q/XKr2+nz
	 bEZc4nioLOIjtsNAeZzw7qQOOX8yVjaS2K0Gc7WguyGlpMoC5z9vpaf1suNeL4XaMZY/p
	 yND0eFleOd/S38Px7o1IosbOmv7W5Uj3vPJs5fG9RIBvnS7iEkpeOt9F8Z2EfamUv1zPW
	 lai5eFaqxP+n0x9J7K/BFrvFPX0om4fzq/AKUyWj92yWgP/aXQTCTEDkzggN1R/9AUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DHeZSs9c;
	arc=none smtp.remote-ip=95.215.58.62
Received: from out-62.mta1.migadu.com (out-62.mta1.migadu.com [95.215.58.62])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 996F8606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 09:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 996F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DHeZSs9c
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4u8ecfr7zUhMHxb1X975DOMjR8wGjB+dmV+p1KBb7BM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798796490; v=1; x=1799401290;
 b=DHeZSs9cUqBhQvQleVwv1JmkrGJf+qjLTJU06NLKe8IWWWdvAjT/DtgrzQKPCs4smOEtxIR7
 mrBjXlrXyEL/iM18DR4OjVot7FCM0bH3REtMPhfIfD4shRBxgOEQ8oIM7XxjQrpxyIDBCfg5OEf
 pPPCTqHrfW1EpetyqIt3hFNc=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3380a23bcb2135e8;
	Fri, 01 Jan 2027 09:41:30 +0000
X-Mizu-Trace-ID: 3380a23bcb2135e8
X-Migadu-Flow: FLOW_OUT
From: Qingfang Deng <qingfang.deng@linux.dev>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	James Chapman <jchapman@katalix.com>,
	Guillaume Nault <gnault@redhat.com>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Chengfeng Ye <nicoyip.dev@gmail.com>,
	Bin Luo <luob87709@gmail.com>,
	Hengyu Liang <hengyul@cs.unc.edu>,
	Linkui Xiao <xiaolinkui@kylinos.cn>,
	netdev@vger.kernel.org
Cc: Tom Parkin <tparkin@katalix.com>
Subject: [PATCH net] l2tp: align outer IP header with L2TPv2 Offset field
Date: Fri,  1 Jan 2027 17:41:18 +0800
Message-ID: <20270101094120.1684-1-qingfang.deng@linux.dev>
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

PPPoL2TP prepends a 4-byte PPP header and a 6-byte L2TPv2 header, or 10
bytes with sequencing. The UDP and IP headers are multiples of 4 bytes,
so an aligned inner IP header leaves the outer IP header 2 bytes off a
4-byte boundary.

pppol2tp.sh selftest on MIPS reproduces the first unaligned access
exception in __ip_queue_xmit() when writing the outer IPv4 source
address:

  epc   : 805c86e4 __ip_queue_xmit (net/ipv4/ip_output.c:462
                                    net/ipv4/ip_output.c:522)
  Cause : 10800014 (ExcCode 05)
  BadVA : 83d45476
  Call Trace:
    __ip_queue_xmit (net/ipv4/ip_output.c:462 net/ipv4/ip_output.c:522)
    l2tp_xmit_skb (net/l2tp/l2tp_core.c:1229 net/l2tp/l2tp_core.c:1331
                   net/l2tp/l2tp_core.c:1347) [l2tp_core]
    pppol2tp_xmit (net/l2tp/l2tp_ppp.c:362) [l2tp_ppp]
    ppp_push (drivers/net/ppp/ppp_generic.c:1940
              drivers/net/ppp/ppp_generic.c:1910) [ppp_generic]
    ppp_xmit_process (drivers/net/ppp/ppp_generic.c:1689
                      drivers/net/ppp/ppp_generic.c:1715) [ppp_generic]
    ppp_start_xmit (drivers/net/ppp/ppp_generic.c:1494) [ppp_generic]
    dev_hard_start_xmit (include/linux/netdevice.h:5501
                         include/linux/netdevice.h:5510
                         net/core/dev.c:4078 net/core/dev.c:4094)
    __dev_queue_xmit (net/core/dev.c:5114)
    ip_finish_output2 (include/net/neighbour.h:554
                       net/ipv4/ip_output.c:236)
    ip_output (net/ipv4/ip_output.c:324 include/linux/netfilter.h:421
               net/ipv4/ip_output.c:442)
    ip_send_skb (include/net/dst.h:472 net/ipv4/ip_output.c:131
                 net/ipv4/ip_output.c:1546)
    raw_sendmsg (net/ipv4/raw.c:666)
    __sys_sendto (net/socket.c:798 net/socket.c:816 net/socket.c:2281)
    syscall_common (arch/mips/kernel/scall32-o32.S:108)

Conversely, when the outer IP header is aligned on receive,
decapsulation exposes a misaligned inner IP header.

Include the optional Offset field from RFC 2661 section 3.1 in L2TPv2
data messages. This makes the header 8 or 12 bytes long, matching
Cisco's implementation. Update PPPOL2TP_HEADER_OVERHEAD from 40 to 44
toaccount for the extra 2-byte Offset field as well as the 2-byte
shortfall in the previous value (20 IPv4 + 8 UDP + 12 L2TPv2 with
sequencing + 4 PPP).

Fixes: 3557baabf280 ("[L2TP]: PPP over L2TP driver core")
Link: https://www.cisco.com/c/en/us/support/docs/dial-access/virtual-private-dialup-network-vpdn/24320-l2tp-mtu-tuning.html
Signed-off-by: Qingfang Deng <qingfang.deng@linux.dev>
---
Found by OpenAI Codex static code analysis. Reproduced on QEMU MIPS Malta.

L2TPv2 RX path needs a separate patch to handle arbitrary-length headers.
---
 net/l2tp/l2tp_core.c | 6 ++++--
 net/l2tp/l2tp_ppp.c  | 6 +++---
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/net/l2tp/l2tp_core.c b/net/l2tp/l2tp_core.c
index aec84c8893b6..b7dfc27df5e3 100644
--- a/net/l2tp/l2tp_core.c
+++ b/net/l2tp/l2tp_core.c
@@ -1151,7 +1151,7 @@ static int l2tp_build_l2tpv2_header(struct l2tp_session *session, void *buf,
 	struct l2tp_tunnel *tunnel = session->tunnel;
 	__be16 *bufp = buf;
 	__be16 *optr = buf;
-	u16 flags = L2TP_HDR_VER_2;
+	u16 flags = L2TP_HDR_VER_2 | L2TP_HDRFLAG_O;
 	u32 tunnel_id = tunnel->peer_tunnel_id;
 	u32 session_id = session->peer_session_id;
 
@@ -1169,6 +1169,8 @@ static int l2tp_build_l2tpv2_header(struct l2tp_session *session, void *buf,
 		session->ns &= 0xffff;
 		trace_session_seqnum_update(session);
 	}
+	/* Offset Size = 0 to keep the L2TPv2 header 4-byte aligned. */
+	*bufp++ = 0;
 
 	return bufp - optr;
 }
@@ -1777,7 +1779,7 @@ static void l2tp_session_set_header_len(struct l2tp_session *session, int versio
 					enum l2tp_encap_type encap)
 {
 	if (version == L2TP_HDR_VER_2) {
-		session->hdr_len = 10;
+		session->hdr_len = 12;
 	} else {
 		session->hdr_len = 4 + session->cookie_len;
 		session->hdr_len += l2tp_get_l2specific_len(session);
diff --git a/net/l2tp/l2tp_ppp.c b/net/l2tp/l2tp_ppp.c
index e10f8228e4d4..a0370899e393 100644
--- a/net/l2tp/l2tp_ppp.c
+++ b/net/l2tp/l2tp_ppp.c
@@ -102,14 +102,14 @@
 #define PPPOL2TP_DRV_VERSION	"V2.0"
 
 /* Space for UDP, L2TP and PPP headers */
-#define PPPOL2TP_HEADER_OVERHEAD	40
+#define PPPOL2TP_HEADER_OVERHEAD	44
 
 /* Number of bytes to build transmit L2TP headers.
  * Unfortunately the size is different depending on whether sequence numbers
  * are enabled.
  */
-#define PPPOL2TP_L2TP_HDR_SIZE_SEQ		10
-#define PPPOL2TP_L2TP_HDR_SIZE_NOSEQ		6
+#define PPPOL2TP_L2TP_HDR_SIZE_SEQ		12
+#define PPPOL2TP_L2TP_HDR_SIZE_NOSEQ		8
 
 /* Private data of each session. This data lives at the end of struct
  * l2tp_session, referenced via session->priv[].
-- 
2.53.0

