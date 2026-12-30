Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620700;
	b=xirHTCCRhUyw4csk01vqe6eUPZalxOdgpnFnebMoLoWyC/k1T/MFCIsb2lW2wvBYc1pb
	 HhT5ZydJaHRanetjs4tU+2iSQHOLEtHXBh5G7yV6PdUr5weJSDHEROb3EySGE7CvNetXo
	 6jHADSjN+FAdH4kLYsLaGhljin1Br0zps/nwUF+1NoZybeECKGxVsz0h1awTeb0Jv1WBC
	 v253I8wvt/97FqODi394HlJwEE+fcIfPOLrYjBXSyf0c5Px8cBIOP+EqLP3G62WjnAcEx
	 XtPKuQoI2plBusf9kad4jSjVRMaIS0j2H4/i5wvYe3p1FQyZseKriIiV/CFPin7N9bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vty+zCWuTSYCv/w/7NmyXukCG/idP38W1VaLI7NU0kQ=;
	b=Vp6ZnyJNg5voTwgLoEJ+ePXTitfFSm6/lM0wiKD5Ok/BRXhLSEPpX7dVXJUg+9PpaS0s
	 YxMlxrhu1OHMZdeu70119MA3s65NXI8f85RcLzZ/r8DhaHWjEtz/cPpuT25J1tk2Aodmf
	 6FETTHfxkql0Arrn76pZ5txRnTnh7lXMHcpZiproglprVpXxnApKUPdc2rQh0g6dAJ/yA
	 3QJhS6Yq8JoXFGRNvcBlbQpRZVXCAmOKRtnouiDT6HbqqoUCdbWUbTK4YHX1fV9toJApn
	 9n0DHgAEKBFSjye9vIJ7Ff8sN5BU0+cWtL4m2NJm+CAI+UUVWXvUSBaAwQ9lr74qSiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OmJj0sxb;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D4F606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 08:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16D4F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OmJj0sxb
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b2f59de176so4874758b3a.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:51:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798620699; x=1799225499; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vty+zCWuTSYCv/w/7NmyXukCG/idP38W1VaLI7NU0kQ=;
        b=OmJj0sxbB33pcfzNPXMpctwA7YLn/ZNaoDnCntRjKxA0XePPGgK8V4TiExPeEs544Y
         FquiuBXFmd39Rvw7wR+bYWSu0loAU2CbdN5Ghhx7qplSpdY0nGJdCHxDT9lYEeS8HE17
         KrhtWr5IZAwfCizRhCi57aTnMS0hFYl8jEZqqrw79avGI+ylxlpH6tLmsUkOxHBBHy/F
         Z+UNNJSK6WCFrvpTj6EKGS7U5dlf2eFH4EdmULiW7/K/POrD1WviOq9jpLpbeqjd/+0J
         bvxxfwcr37Y2rXacsJolNIKntdiDz01tg24bvBebx3JhweRc2ZuafkOR1izYzZdK8QOs
         ECkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620699; x=1799225499;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vty+zCWuTSYCv/w/7NmyXukCG/idP38W1VaLI7NU0kQ=;
        b=usoVHdGQ7vgINVE7MIRa8Y5E3N0/FS2jQ7ytbi97/M4WWdtlGIXF3xxbueQx58N9i8
         R6LA4mojUiGkmTXd5reudAxB+Kr/3bujDIstd6+FhScFvX236uDDUHyuUsoiL7j3XWwL
         RmEOd+YmBw7jrWnRWRcvWsprrF6DpsZrx6rJUfqzSw3KmTRF/xPB9jZyB4Dm/huSzrOM
         h2oTDdymwa2ZV89FpQqe/tzxon06fJ6d5h2gfH+sGgW3nwtvXsZOar4NiZKX75u6O3et
         qdUhDWQJNC2SCzLvnFoTuUD6P89btfEG+LSPEtKyhEO1ckNVC1NWfZvCbMu3cpeF2nhG
         MV9w==
X-Gm-Message-State: AB4q+uFK17992HFJIdgYZABBTeAJx2pb3oti+dOC+sRql+eT9rswfTk3
	aOiIn9ULDxV3ta0LcQW2WhjomLla1DWKSXFGwNWLeZ+Jgm3sRBdyn4QtA3Z6+Mb29DU=
X-Gm-Gg: AZFdTZeXVT/vwbbf/9p6QyZeusaBT2eJIZS3x61aZNo1tw5WteZ+jxEpoSOTUX0bT7v
	vF6cnSiFZS5Pd9JEZ2v1rqqyIWYyxhd3Amp+1LNpkENYGefEK3VvuZ69/YopN94gUeCsRSo8wvP
	7vOoMgaQMYpyWIvJ8K/23y5Uhfn2Q7yEaL/Sl2KENsEcS0sxB33QuJbHJaMpmB3yFCwQ/Z/urkZ
	FOfRO2rY11GRRHnSODFXoeXP6WEhF+66wNdOzAVuEqjXJZymeU5QG6eiA2BE/CkPpM7k5A4W8dr
	pPnJEyi/tj0jrclidz9PElGUR4JJWkoKcekil6cu+DuIevJbAWSVoN3mc+18tkc/GTCzKy7QHPO
	d987JMUr6Wuk4YX8TMCb4ol7WSsLwqd55mdSQW9LPuvLFoAYECf0hAM3xgtXhsf5d2e7vasNq/x
	badRoiOZjfmdL84k8PUQYc8ya1KQqV/ppttHGWkVOxK3eDBz7RUYtAZfMf2Nzl6maziL+wNhgBB
	db1bam3FTzfTBwKRb/7PcBossZq3dcAYxXw/n6itGZMlOx3/RgTyrktsC0IcDFWQQAwFafs9dnO
	PXDhB1CTk2+fVnp+jL3BGFcI1jNINlPnYaY2HkkRjAzq0jf8S5CzD2qhGrIWhTsHILB2ywijIDS
	1hD0=
X-Received: by 2002:a17:90b:58e3:b0:3bc:283f:f619 with SMTP id 98e67ed59e1d1-3bc283ff795mr13021147a91.19.1798620699354;
        Wed, 30 Dec 2026 00:51:39 -0800 (PST)
Received: from localhost.localdomain ([223.160.195.90])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6df083f4sm29265529a91.0.2026.12.30.00.51.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:51:38 -0800 (PST)
From: Jack Wang <163wangjack@gmail.com>
To: netdev@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	Jesus Sanchez-Palencia <jesus.sanchez-palencia@intel.com>
Subject: [PATCH net 1/2] net/sched: cbs: avoid 64-bit overflow in timediff_to_credits()
Date: Wed, 30 Dec 2026 16:51:22 +0800
Message-ID: <20261230085123.11166-2-163wangjack@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230085123.11166-1-163wangjack@gmail.com>
References: <20261230085123.11166-1-163wangjack@gmail.com>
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

In timediff_to_credits(), timediff * slope overflows s64 after a short
idle and wraps negative. Non-positive slopes can also push credits
below locredit. Return 0 for non-positive timediff or slope, and saturate
multiplication overflow to S64_MAX / NSEC_PER_SEC.

Fixes: 585d763af09c ("net/sched: Introduce Credit Based Shaper (CBS) qdisc")
Signed-off-by: Jack Wang <163wangjack@gmail.com>
---
 net/sched/sch_cbs.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
index 9ef31ecdaa05..7172bd406ae0 100644
--- a/net/sched/sch_cbs.c
+++ b/net/sched/sch_cbs.c
@@ -56,6 +56,7 @@
 #include <linux/kernel.h>
 #include <linux/string.h>
 #include <linux/errno.h>
+#include <linux/overflow.h>
 #include <linux/skbuff.h>
 #include <linux/units.h>
 
@@ -139,7 +140,15 @@ static int cbs_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 /* timediff is in ns, slope is in bytes/s */
 static s64 timediff_to_credits(s64 timediff, s64 slope)
 {
-	return div64_s64(timediff * slope, NSEC_PER_SEC);
+	s64 prod;
+
+	if (unlikely(timediff <= 0 || slope <= 0))
+		return 0;
+
+	if (unlikely(check_mul_overflow(timediff, slope, &prod)))
+		return S64_MAX / NSEC_PER_SEC;
+
+	return div64_s64(prod, NSEC_PER_SEC);
 }
 
 static s64 delay_from_credits(s64 credits, s64 slope)
-- 
2.50.1 (Apple Git-155)

