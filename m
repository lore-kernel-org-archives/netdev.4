Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890443;
	b=U8N6ibYLlHNRdK4/+Ar6HM+RQufv0Rn4MxkeNfPYjuOzE1O1N1H+MWGLAgP2a7cVYXcG
	 DM3sr4slbZ3zBe5W30yKYIGuSm7CxFyzlNFK/MDUJBQBqBxs/g+SoNRs6KLMQJvF18v4y
	 RVSQkicW3SigRKuQwrmKHSAGcklOLML9izCzMzo1O84TnVA3Fa2s+BhE0RgNhhuJk/n81
	 Sj045KtKkqCTq0f2gcN21gctvSLliMmctDib6n4I/4k+k+3NowTROihJLeEu5QAjSW194
	 QhLxBhjt0En5V4dAzDrvEtZ9AV09vlCzjU0Hdz1ULiK4LCCmblqAeDfmhQgs3Y4mfEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jXb7a01PPW5Osc2bhPz4IGArsXPOGR5c4n1U7AkfNsw=;
	b=3gkgT0xtbnP7fF5bdT3dke3AtWN5LAMYvw+asu0pzSTT/PCjSTsc7mF15bJy2PzcKLCx
	 SbMyTrS5oxXNwS3FNEN2CKuWJ/9nzwNOYQw+t1ieaDgH3HS8TDUsEAbYXYzDHGBqnsLbW
	 kzUZIpOsynb0c1wDqoof/h5LVJIljTp83BEwg2ayJDIynQHQu1f6cLuS2ZV+F+ZtsfVfi
	 IV/SJzMH0pMhgsYAVmXz4GqO7GYWxDxLtqqh3vVmHf2OTZxnKdl0H6qZk4xJZo8Ls5vUD
	 SCkKyIwPUAyc/bSpwYG7VtqQVGmk9ydnAieQG5mLioDcx7uilr1vyjjYqkdOeEoJahA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bOm1Aaed;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A085F606A31C
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 18:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A085F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bOm1Aaed
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso76870a91.3
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 10:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795890442; x=1796495242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jXb7a01PPW5Osc2bhPz4IGArsXPOGR5c4n1U7AkfNsw=;
        b=bOm1AaedB4QcJRl+rclThMvjNAKEtimnwyO+3jkVyZWSYv0ZiTsZWW3jFYFISDIEsz
         tI1Pmo7cEf/CFpgj9CubfcBsvFtoYkDMZydLQ7l65CvvHtzdJ1zli5I5UGDCLk64HUug
         CizOq13/C+H5ywQr5zP38Gdy5eU0g7olO3CsxcgjxUrUPO3sbIUBIiFu93xrjG4rPkhY
         mFSv5gcE9fJQnCjCCUvSnTpXUr/FaxKPBNzAxnK/LUoT9YVV0CHcfzPg8UnO5sxrVwd4
         gdqBdMqNugLZea17j3HpE/NNyy/MTHQWcF4fZkK7EtGDRu/fMtZisFb8T9Twx63nADr1
         YcEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890442; x=1796495242;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jXb7a01PPW5Osc2bhPz4IGArsXPOGR5c4n1U7AkfNsw=;
        b=N4fFsAcaCoEywiVldgDdQ4VO3xjIevZzRbuWhOQC+TuBDxVTZ1COcYom9SI6XZQiCZ
         PiNZDr7525yptCEfiCLz8pz/qP5UtdVlUaSdLzYjvGjcreUVPCu/s4A2SAvSCgTTUCZo
         /+0/xtb2nlY3zjkxg2TMl/bF4CQrd9PoKafs7ySX94lcjSKhkp/5rYXQRVQVjlW50UfY
         FaW2YWlqv3XnKEaH5HB/ZanTrlP3OIZ8NDHMgLntZA3mKwHmPLthVFhM9cMq8sJu8GdC
         Q9ljq8/JjG/bePO98pOJUyZ3JWXDu8KthlH9yJrqZ9vsaJJZkEA19PvUAVMwi/zbB4nT
         6L/A==
X-Gm-Message-State: APuU4Z/B52XTWbnIa2t0oSN1jCymeTmhFRnam53n+FaLYoXy6c/j/znF
	owxUr+TFBWfKSKssgsC23HIVE973FTZGLm9PlrdhPU7Y+NYbsSWSrQqNfzNV2YAiREtTHFUGrId
	cjpMzxIo=
X-Gm-Gg: AZFdTZezMXMGp9w19Zq9rv45yjcr54lZVIluv1xW9l32lZ+sFHOBSkCUSyCoqwRYD28
	qlKRvEJbk+49Z8JKzLxsE9BVPtL5CBz3NkxaNZBi5voP1gDE4C79aFZ6Og0WM946QRVtUKeQEGT
	EhnPc/xbue4RDkvh2yXPpCbnEFTTjRsnDTfAaJDa7uqjGvIr4UDTBLSbA/c0vJijo9aL9HTBzvM
	upcm3sVHGCbrEnhQrNYISmayDSDk/3IcrppYzqVJjKF47Puj/ia+ciEYsBoRhTEWmneQyfGvhnq
	EivEbR+av6yfydlM3jFiFY+EAEgVQiEz/skp23xIggEeu8pxsbmpJIzRIjJMMwafdRrLBs6ZeeW
	J/QH323N8o3rd904QROmYlj1tNirlOtrvZIS6Z7A4r+C7G59CFYgr98G9TpVR6Ee12oUyryW+uS
	oZAsWpdykQlykLlKkg1gcmc1/OpGzmVRfFpj8ujw7hNnsHe4k2JQiqL0r70Sgdwukz9Jaq0hso6
	CT0I5D/8rdZZJI2k1VAquKLnaEZNpUSs5Ff8A0iJfG+RbBzAxGv4V3gpkdkkmFHOytVGbp8VLYo
	h5h5iF/Mesuq+8wBympAj+uWCVjzI1BCQNnNXCk5Bj65ZvFhNFLuVv7zeIGpYI/dJN2N
X-Received: by 2002:a17:90b:56c3:b0:3b5:a3:4439 with SMTP id 98e67ed59e1d1-3b500a345e3mr12516402a91.26.1795890441818;
        Sat, 28 Nov 2026 10:27:21 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b56bb13205sm378630a91.14.2026.11.28.10.27.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:21 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2] remove unnecessary cast of RTA_DATA()
Date: Sat, 28 Nov 2026 10:27:19 -0800
Message-ID: <20261128182719.1476909-1-stephen@networkplumber.org>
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

The macro RTA_DATA results in a void * pointer so the cast
is unnecessary. No change in resulting code.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 include/libnetlink.h | 2 +-
 ip/xfrm_policy.c     | 2 +-
 ip/xfrm_state.c      | 2 +-
 tc/m_ematch.c        | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/include/libnetlink.h b/include/libnetlink.h
index 518b8714..e1d93119 100644
--- a/include/libnetlink.h
+++ b/include/libnetlink.h
@@ -373,7 +373,7 @@ int rtnl_from_file(FILE *, rtnl_listen_filter_t handler,
 #define NLMSG_TSTAMP	15
 
 #define rtattr_for_each_nested(attr, nest) \
-	for ((attr) = (void *)RTA_DATA(nest); \
+	for ((attr) = RTA_DATA(nest); \
 	     RTA_OK(attr, RTA_PAYLOAD(nest) - ((char *)(attr) - (char *)RTA_DATA((nest)))); \
 	     (attr) = RTA_TAIL((attr)))
 
diff --git a/ip/xfrm_policy.c b/ip/xfrm_policy.c
index 5261a292..d36078b4 100644
--- a/ip/xfrm_policy.c
+++ b/ip/xfrm_policy.c
@@ -783,7 +783,7 @@ static int xfrm_policy_keep(struct nlmsghdr *n, void *arg)
 
 	if (tb[XFRMA_MARK]) {
 		int r = addattr_l(new_n, xb->size, XFRMA_MARK,
-				(void *)RTA_DATA(tb[XFRMA_MARK]), tb[XFRMA_MARK]->rta_len);
+				  RTA_DATA(tb[XFRMA_MARK]), tb[XFRMA_MARK]->rta_len);
 		if (r < 0) {
 			fprintf(stderr, "%s: XFRMA_MARK failed\n", __func__);
 			exit(1);
diff --git a/ip/xfrm_state.c b/ip/xfrm_state.c
index dcd08d59..242ebfec 100644
--- a/ip/xfrm_state.c
+++ b/ip/xfrm_state.c
@@ -1203,7 +1203,7 @@ static int xfrm_state_keep(struct nlmsghdr *n, void *arg)
 
 	if (tb[XFRMA_MARK]) {
 		int r = addattr_l(new_n, xb->size, XFRMA_MARK,
-				(void *)RTA_DATA(tb[XFRMA_MARK]), tb[XFRMA_MARK]->rta_len);
+				  RTA_DATA(tb[XFRMA_MARK]), tb[XFRMA_MARK]->rta_len);
 		if (r < 0) {
 			fprintf(stderr, "%s: XFRMA_MARK failed\n", __func__);
 			exit(1);
diff --git a/tc/m_ematch.c b/tc/m_ematch.c
index fefc7860..0e55f41a 100644
--- a/tc/m_ematch.c
+++ b/tc/m_ematch.c
@@ -403,7 +403,7 @@ static int print_ematch_seq(FILE *fd, struct rtattr **tb, int start,
 			return -1;
 
 		dlen = RTA_PAYLOAD(tb[i]) - sizeof(*hdr);
-		data = (void *) RTA_DATA(tb[i]) + sizeof(*hdr);
+		data = RTA_DATA(tb[i]) + sizeof(*hdr);
 
 		if (dlen < 0)
 			return -1;
-- 
2.53.0

