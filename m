Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832595;
	b=XPjf1udGy8pFjsZa3ZJ3vQSPNhwyglHQlwpIXvdpDkimdEvOJbMSTJD7y04SvhVp9O6O
	 l+4vzyNM8QzdaMpTOXaKPYfxFDjCq7nsHJ6HQT10YAgp6YzhRV8oyx0rwqEezrazfzy4z
	 9gV/MJDNL/w+IQNgIWqlxlkMCqPvouWIQFfajEQInWgG6YdJQ8gZ1Gud8xdpnJVAKm+0B
	 0YTxQGgB393XlcojwMn3/kBcGcQ+yfg+k7PGyYkT91WFNsrBeQQ/vDmqd+BYH5cri0uj5
	 v0JYqSGPLIPi1UJrbsr4so6X5AlmSqxbMRnrOiiMA8v+JpAGsDJknpDreZ0H9NvphAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832595;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sdE4OQ8PNp/UCk4P4aaiWfMTLcdSeKSS6KFSM8cWNPE=;
	b=xJsVkNKce41X3rGVTPSbO6NusclN37kX4IlvN+DjHCgTN7/CYNAfWRw8fNpqkz2+nJJX
	 B4SraLzczHgNDWIRhREi3fAjE3ocEzLiLL72A+8MK6jSEemvcIkB0RBqAasPm9QZqJY1J
	 MGnXebeJAcpcFvIEzdxF5Wx9zttjlJ2wVc4XnNTMKCaWHjoOWdEbXqGElu9Caar7zADR3
	 GHuxjG2bIfj/X5pSHoM6CPHynTfKOIfluNQtvOPvyKpQvuDZVW1v/r/4o0USL5i63cHL9
	 1UZMymiV6x+2ZMmMdjhf6CHo+dS0BH75mLK06YRRTIA5FvghnbWezxtoYBeXpkqLoFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=GjLp8H4e;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF09606A334
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 16:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEF09606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=GjLp8H4e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796832593; bh=+wV358U1AVph2VxY4Pbj+rcX9nu/4+1K9ftVxbPMKNI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GjLp8H4eLGTOuw6plAFOkh0MVfl9gmS4/5q2pEGseI+3XuHfuQzUcpoWCGzfx/2DT
	 Jv/wURMCtMr5N1SxJQnBafkPZRtL8SMH/Rmx1C76stgskG2xiIe/svgFEm5ze1RFs3
	 vvA3JI2EueHsgLwu3iBKCOT2LUp7Sz1orDIovc1c/icxbuEc66nELKmicl1J+xMRTj
	 QyPt5/yqVxLQBxmgiGGfeWiTIkAPfAH7vdWppY1MRxWvzUQtcB1HX/p7sZ75nycWKf
	 LAX/57PYaGS0WtHSjNUi8IYR83VWPM2U0WQLKlywgH5u2GoKjr4uHSQGhXeqLc19P6
	 yuQDul+ZTAZzA==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 492E044C00D4;
	Wed,  9 Dec 2026 17:09:53 +0100 (CET)
From: Alexandre Cassen <acassen@corp.free.fr>
To: David Ahern <dsahern@kernel.org>
Cc: Stephen Hemminger <stephen@networkplumber.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	netdev@vger.kernel.org
Subject: [PATCH iproute2-next v2 1/2] uapi: pkt_cls: add the flower GTP-U TEID key
Date: Wed,  9 Dec 2026 17:09:45 +0100
Message-ID: <20261209160948.275391-2-acassen@corp.free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209160948.275391-1-acassen@corp.free.fr>
References: <20261209160948.275391-1-acassen@corp.free.fr>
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

Follow the kernel series adding these attributes. This patch can be
dropped once the headers are synced.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 include/uapi/linux/pkt_cls.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/uapi/linux/pkt_cls.h b/include/uapi/linux/pkt_cls.h
index 3c24e8e2..2c7abc1c 100644
--- a/include/uapi/linux/pkt_cls.h
+++ b/include/uapi/linux/pkt_cls.h
@@ -560,6 +560,9 @@ enum {
 	TCA_FLOWER_KEY_ENC_FLAGS,	/* be32 */
 	TCA_FLOWER_KEY_ENC_FLAGS_MASK,	/* be32 */
 
+	TCA_FLOWER_KEY_GTPU_TEID,	/* be32 */
+	TCA_FLOWER_KEY_GTPU_TEID_MASK,	/* be32 */
+
 	__TCA_FLOWER_MAX,
 };
 
-- 
2.43.0

