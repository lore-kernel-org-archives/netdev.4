Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449406;
	b=qe6fLyJWvU021uZi5SGPE8eq/Jtk6lE4amVBXwVa10q3lWJCRlgw6Tyohfux8f/JAha7
	 qpqiK5PkKTpcYEDqKgDW4sQ0GQIUYI5joGT988iVW2lklTf2Te2NN/Baex+7OSxlv73Eo
	 8kQ0HEetWDzTGX3Hj7Scq9gulcRlL1O3Jud3NXU6aspBR2kbCVgVDSiYYXTX54S9SQlWt
	 tFub2wXVr50DJJm7B+kLiEsVupnWfbV9xEvBmXyY2N0caQ+OAm7Nj5s44BEiiEJHHGnVX
	 RwAEs1dlVQYJfDgkPrq3HLqokI6PrwaiONvuC+v2zsSniR6SlaTWqvsMyeKh6Q4Vlyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449406;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=+YfsBlJoZk4HERUgHXFvIlR6GwepBXLjGTYshBk9uds=;
	b=5ayJXJk/TmKUL0Je4IlFdzOnvi62wvYKqd5e4uPdus1y3w4KeoBgfTjS25GBiyIqG5Dj
	 EBsdt2lQ2TZGph2pfW2kMdKvdf+2HgELKEoaBp8Viv4PkoOylwd8dG1bRuRzWpYH2gtVb
	 h9KtUxn1ohxK6vkVvJZQLxwrig4f32D/ybTr8+xrtJvkp8ZLaznloWDzjnnRqijTi97S9
	 12sQXzlw3XXEIpELsK5gIRtVzTcVBZeMT7MwyqyyyjTILFHQGhEXSCwFEHMNPY1UV5Fgm
	 KwgpVIwVeFZKSrBClqe+NLMsH29a8URjFbOr5ED7qvaIR/P18QxKncmPZohIy6z6NPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NGmLPKzq;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7CF5606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 05:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7CF5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NGmLPKzq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=+Y
	fsBlJoZk4HERUgHXFvIlR6GwepBXLjGTYshBk9uds=; b=NGmLPKzqGRLAWaVxZc
	yWhrbbB/yR9/EieEEnjtj5OlsKhclhiH6zfs7r4xgI6nzvgjEny+Q37vbFc4L6h/
	uUn02Jv+uIrKAlzTu0Vh8IwC1gaWqP8YMacXRvOaikJH5ADpLg3LADSiFJb4LXaN
	XTwuNf6XqVds4/0QM3izswizc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3fzdRpBNrXQTdNQ--.56264S2;
	Sat, 05 Dec 2026 13:42:42 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: matttbe@kernel.org,
	martineau@kernel.org
Cc: geliang@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	mptcp@lists.linux.dev
Subject: [PATCH] mptcp: reject negative MPTCP_INFO lengths
Date: Sat,  5 Dec 2026 05:42:41 +0000
Message-Id: <20261205054241.2964578-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wD3fzdRpBNrXQTdNQ--.56264S2
X-Coremail-Antispam: 1Uf129KBjvdXoWruw18XF13AFW8uFWfCr4DJwb_yoWkXrg_Cr
	ZYyr9xGr4kW3Z8Ja1kC3yFqrWfGas8C34vg397X3y7CF18Cr4FvryxJ3s5CF1xGF17Gr97
	Wr9aqrW3uw1Y9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU1jYLJUUUUU==
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RPc6msTpFNSBgAA3P


mptcp_getsockopt_info() reads optlen as a signed int but converts it to
unsigned int in min_t(). A negative value therefore selects the full
MPTCP_INFO structure instead of being rejected.

Reject negative lengths before the zero-length check and unsigned
conversion.

Tested on x86_64 with QEMU TCG. Negative lengths return -EINVAL without
changing optlen or the output buffer; nonnegative length controls pass.

Link: https://gist.github.com/shaos26/a719048f273e0e3bd14b1fb9feee1e4a
Fixes: 55c42fa7fa33 ("mptcp: add MPTCP_INFO getsockopt")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
 net/mptcp/sockopt.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mptcp/sockopt.c b/net/mptcp/sockopt.c
index fcf6feb2a9eb5..84d9ce2a9ba81 100644
--- a/net/mptcp/sockopt.c
+++ b/net/mptcp/sockopt.c
@@ -1038,6 +1038,8 @@ static int mptcp_getsockopt_info(struct mptcp_sock *msk, char __user *optval, in
 
 	if (get_user(len, optlen))
 		return -EFAULT;
+	if (len < 0)
+		return -EINVAL;
 
 	/* When used only to check if a fallback to TCP happened. */
 	if (len == 0)
-- 
2.34.1

