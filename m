Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009482;
	b=tkUvMGlW4oIuql8+BMocLVZsdY4coRloe1DDb5O3HzDjbQOTr4oKn1u8wHlSehbLQROX
	 dDvtpsYvXUrVcJOwrKLN83Oq6QgliQ2awsnN0kLnTshyMUTIh18XWfnBWzeRq4CXOwJQ/
	 lLNyZ+w2x5pnIDe3E9MSAdQ+ojYCwLmuogwtXQOSSyrBOvsuGDoFZyiNkEda4g02C11sU
	 grE7C/dT7HJeq3ABekN+/4LDHzbpHY6VMKTp1tCGz87N4KwOkcaH7eRpP7bUai5lQUeTI
	 fDOcqvlM8CtuqExTpLMySfMBRv9SYo0rBLvDL0E+gcelUJG7aBKISQ3Tnd65lagEt7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009482;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=r7HPhgYf/TS7m4+KbhSQOxqRXVa1hDNElfdo5mQByBA=;
	b=jgfi3p1U5l9N8/bUNSTkV1LVCOB+utcFkHoou0Eo5Jk2ZrOCE6Spy+EPn0DvNs+Bl3DI
	 1VU73KuVITEGEHVQT7173T2JOClYnbjTah0XuCHpCjEnoO7y0vKfsZKcz29l8RQYWKmry
	 zSWyUleR64dhv0u/37ab8C5vQhCR65uqENOaSvezMcTdFSHJTx79fIAuCbF3bfM/949ct
	 RsGse24bQAZSm4wdvcjp1CJ9GRaxCqE0Ttk+mbIPinE2xrB19ZXmdZDgXTW+mLYM4jJpL
	 OMO7UBTMk/0Qpc4aY7XYJ7OsFNi7owvQAq+Adtqyr9sl97+olZdokebnVwGigiaAQxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZgfSDwsV;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E136606A69B
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E136606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZgfSDwsV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=r7
	HPhgYf/TS7m4+KbhSQOxqRXVa1hDNElfdo5mQByBA=; b=ZgfSDwsVPANRgH1qyw
	vTE0iAyD/qXyTdbffLlhwyabpLTpe05uPSxsbsoRYvOwssX9JIZS4FL4rfkngozR
	QKtLlViFw+Ycjb86oSlsn/ZWy/3/Uu3DXfCWojxXZ3ic8kzeOovNTP9lcxakh91M
	a6VlLJL5Tap63cyz9n/IqcKfc=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3n+Jdcitr6XCkQA--.48868S2;
	Wed, 23 Dec 2026 15:03:59 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: netdev@vger.kernel.org
Cc: chunjie.zhu@citrix.com,
	luoxuanqiang@kylinos.cn,
	xen-devel@lists.xenproject.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Subject: [PATCH net v3 1/2] net: bound IPv6 checksum extension-header walks
Date: Wed, 23 Dec 2026 07:03:57 +0000
Message-Id: <20261223070357.728128-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223070348.728093-1-shawnq1@163.com>
References: <20261223070348.728093-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wD3n+Jdcitr6XCkQA--.48868S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF43tr13Wr4fJw15Ar43ZFb_yoW8Ww4fpw
	4kWry7KrWDXF1xCas7J3WkZr1rCrs5Ja13XF4fK3WrtFZxKrn8CFZrKF1jkFW7KrWrCa4f
	Ww4YyryY9a4DJa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UNAw3UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8R9ZZ2srcl-lqQAA3x

skb_checksum_setup_ipv6() follows extension headers until it finds a
transport header, but does not apply the IPv6 extension-header count limit.
Xen netback invokes this helper for guest TX checksum requests before the
receive-side parser runs. A long nonlinear chain can therefore cause repeated
pull-tail work before the request is rejected elsewhere.

Stop the walk at IP6_MAX_EXT_HDRS_CNT. The existing -EPROTO path rejects a
chain that has not reached a transport header. The KUnit patch verifies the
limit and the first over-limit case.

A code review found the unbounded walk; KUnit exercises the production helper
with linear and nonlinear packets.

Fixes: 3744b0964d52 ("ipv6: Implement limits on extension header parsing")
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Changes in v3:
- Drop the redundant done || condition as requested; the loop condition already stops after done is set.

Tested: Full x86_64 bzImage build. UML net_core KUnit passed the exact-limit, one-over-limit, and long nonlinear cases.

 net/core/skbuff.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8ac7ad1378a12..2918be1090d70 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6085,6 +6085,7 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
 	u8 nexthdr;
 	unsigned int off;
 	unsigned int len;
+	int exthdr_cnt = 0;
 	bool fragment;
 	bool done;
 	__sum16 *csum;
@@ -6161,6 +6162,8 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
 			done = true;
 			break;
 		}
+		if (unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
+			break;
 	}
 
 	err = -EPROTO;

