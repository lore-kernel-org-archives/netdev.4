Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938217;
	b=kWeFWMh2IYG7bBusX6jHwh0zQSBzOdgrfXI9pYMteI9PQXZ+9n1e8DjGRQpz/exR1wdw
	 alZxWza5EdPG9vw8J9qCFGT4Q8AXpHGejMLOdsAI1pXU4KodfU1A5rNRJSYtRF7jd5Ai+
	 QWHvug9/Y5VtHlIgeiwjj0yl77nWXe9k1u9C410a07uPvzYyZNNRAXG3Re3PnjIM4OtON
	 9OKrvoF7RkE5XmdzjLehxLxcP1i28R/wt6dt9vj3BNEngjWcNMVVzBs8X7C0zVvrGM1AC
	 UQNPj+osUqT56sTG2Eec9Dvk4L5YmULS7+9SafE3ZifMC2GJ5Wwp1PJl4UmGL1QYxQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938217;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=U4x2RC7GA4mDWFrIQdAtU6UYkCh663dVmCDFicUsGLk=;
	b=2tKRrM/FhRXpTgneSeKNoS84U4kONrpBwcwXFUN0FHdfJjCZJQP842sdZPL+xs1FNG6x
	 AcNrOYoDYAaavF65H/dRi7S0aUyoxYOhgYHjtY/a17iG5aAOrRYsB16fbwRoElQTkHwnP
	 NXlafBRnPT9TemmteNZ5GWGUNR2kVeiR4WZhM3T4we5/yF9YNcLlGrq1dEz2utBU6UER1
	 qoYzsdTKaXPfUznishniTSgSW5NMKFzbLCfn+7g32CFrnR0dBg7AUb2iaxzBz9VqC8QI0
	 W392Efs/QkGLcJU1KVoHpf/V+xFyf8pfBjcUS7/Zpy8sRgT07F2X4b0NizqJxWhVjFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=O4E4WlYe;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36991606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 11:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36991606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=O4E4WlYe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=U4
	x2RC7GA4mDWFrIQdAtU6UYkCh663dVmCDFicUsGLk=; b=O4E4WlYed6eLBtkoTy
	iF0uPlp+HkDZD0BeXwm92g/+yarIzoh1Ohe1o6MEbNh4qzYo1nk1Gw/oMDbtjZ81
	wYfs2iU7RVe3rnbjTxEX+zn71+2Jr1DXNo+ofoPR8G/rzMfdtnq3SbMNz7QUz5i/
	LgBGd2eyuYJfi9S8CgFwj1qSw=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDnr2fpWyprT+JuQw--.59870S3;
	Tue, 22 Dec 2026 19:15:54 +0800 (CST)
From: shaos <shawnq1@163.com>
To: netdev@vger.kernel.org
Cc: Shawn Shao <shawnq1@163.com>,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	Wei Liu <wei.liu@kernel.org>,
	Paul Durrant <paul@xen.org>,
	xen-devel@lists.xenproject.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net v2 1/2] net: bound IPv6 checksum extension-header walks
Date: Tue, 22 Dec 2026 11:15:53 +0000
Message-Id: <20261222111553.216693-2-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222111553.216693-1-shawnq1@163.com>
References: <20261222111553.216693-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wDnr2fpWyprT+JuQw--.59870S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7ArWDXr1DZr4rAF15Gw1rZwb_yoW8tryrpa
	1DCFy7KrWDJF1xAFyktF40yr9Yvr4kGayaqFZ3K395tF9Igr15WFZ2qF1jkFW7KrZ5C343
	Wa1Yyr1Y9a98XaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRasjbUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8gp2hGsqW+pNzQAA36

From: Shawn Shao <shawnq1@163.com>

skb_checksum_setup_ipv6() follows IPv6 extension headers until it finds
a transport header. Unlike the receive-side IPv6 parser, this walk has no
extension-header count limit.

Code review found that Xen netback invokes skb_checksum_setup() for guest
TX requests marked XEN_NETTXF_csum_blank before netif_receive_skb(). A
guest can therefore submit an over-limit IPv6 chain that makes netback
walk the whole chain for checksum setup. On a nonlinear skb, pulling each
header can also trigger thousands of __pskb_pull_tail() calls.

Stop after IP6_MAX_EXT_HDRS_CNT extension headers. The existing error
path returns -EPROTO when the walk stops before finding a transport
header. KUnit tests confirm that 12 headers are accepted, 13 headers are
rejected, and a nonlinear skb with 8,184 headers is rejected with -EPROTO.

Fixes: 3744b0964d52 ("ipv6: Implement limits on extension header parsing")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v2:
- Count extension headers in skb_checksum_setup_ipv6() and use the
  existing -EPROTO path for an over-limit chain.
- Correct the maximum Ethernet frame length to 65,534 bytes.

Tested: KUnit accepts 12 extension headers and rejects 13; a nonlinear
packet with 8,184 Destination Options headers is rejected with -EPROTO.

 net/core/skbuff.c |    4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8ac7ad1378a12..d806415455949 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -75,6 +75,7 @@
 #include <net/gso.h>
 #include <net/hotdata.h>
 #include <net/ip6_checksum.h>
+#include <net/ipv6.h>
 #include <net/xfrm.h>
 #include <net/mpls.h>
 #include <net/mptcp.h>
@@ -6085,6 +6086,7 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
 	u8 nexthdr;
 	unsigned int off;
 	unsigned int len;
+	int exthdr_cnt = 0;
 	bool fragment;
 	bool done;
 	__sum16 *csum;
@@ -6161,6 +6163,8 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
 			done = true;
 			break;
 		}
+		if (done || unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
+			break;
 	}
 
 	err = -EPROTO;

