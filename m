Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797187224;
	b=X03Rh8sjPwfp95L3DJpvoCmgN8xrQgLVSAG2EKgjtWOlYvs5sAuhwuzQoz2Z0gK1IDsf
	 v50fhWZuPiCmIAOox2FHD7UcdWQ3Yr/sHHUwBhBBBxxiT5l3QR3rpyL+MMwF6DBuUSxGx
	 lWsmpYMzDepKrllDp9w1Emz0PqUnS6fb8bsBia3EkdxJGoor6ja2NvisIAzklOnpjYJPf
	 M9/upCCBi36xPinurnpFvRhkpKVOdnw5nui3dnn6XKsq2amR4VN2u9BBkd04B1B4DGqjZ
	 yJBaSwOR/NvTjjQ7dCEMZkKXWfWMJ3muPuSgss0VLheilNq6N1Qh+Jn9QHf3yFUyLXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dMMVd1wVtmqfBjva4F5qVDOhLY6My1Y36PQeKzD1/lg=;
	b=t1wZIf7MRDHflFzGBrZn8yrpibBX4v+i5zJlauvJ7OeBoSVSF4hoKZPaJ5wZ9/PDdV+R
	 rYFGG3MEXX/bq0sXG7OHEbUpHUgRWDroKwii07cI7bKzSqzmjTfWJgYxst+HXsNtrhl08
	 lkvt/0wbH9rNQ67SocgSE50+7Gy50U2zKKcnGmWtp7W6aKavum8reW3iDq8Kl3qTfCoDj
	 HGOhgInTdTxhBgleUNJVIkPEE0bNDJ9qIiR/uxYzQxg8QlqIwYWZvKvYGe1TecjP3Jk+o
	 /eXUAwjBnIZ2Wt6NDDzAQQEFFrczstccGfz1l/UjVFQaKIH0aglla98yeRXMcBabcgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mc+a9DCj;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6954606A339
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 18:40:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6954606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mc+a9DCj
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so1109826a91.2
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 10:40:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797187223; x=1797792023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dMMVd1wVtmqfBjva4F5qVDOhLY6My1Y36PQeKzD1/lg=;
        b=mc+a9DCjI5RLiWdNNan7HY5klndPhg1zT/h/gTtdZPqb2WQM8Iqv3lW6SClp00JI5H
         VdM0FOP1pA+nAQol7b/c8pqAZO8v/QuG4UFcwLo+4T77w/0MgfcxnvLyNF9zQV1ai/V7
         gjBgVhWM4VjLU405vCYHSjCmwfLturr2wXarP1/yZLV6OZgz+Hog6UckeS+9CosL0BTx
         umHyMDYlXpOAYmVeJGIT5ElxJ65k/x5escuG+NmZ0u2y0KAxP2wyegvhR6dbqM/s9Lfe
         bObsXctl5fD/Zmz6NwKdMWE7jDctpNBmYgUVCaHdZeq60doDxIlFGpDhv9W4r/Zi0u1E
         1ruQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797187223; x=1797792023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dMMVd1wVtmqfBjva4F5qVDOhLY6My1Y36PQeKzD1/lg=;
        b=EYFknXy2PlnSKtRUh0uW+FNJ9iECH6z+jT+jVl0fBbrtbEXXEsK0ZnGVRXE/jBJN3d
         Pb+LwITwRc7qwl8mQF7ZWUNwfpFTGTvBXr58VLpk3A8wEDFWlDrb7G9by17vyFtoUtr7
         B6W2vmTpnJZk0Dm9FVuKZXawe11HXEGDrSvR+N7Dn60ysKN6aPMnzoUC4MLMPDsyTFKP
         wvdUbliI8xRUduVbwxNTOdlsB4Wx8ymAqNnuXeRrQ+iIEYT9u6twzscDYdMbfhEGSAyW
         ePS8eJOtY4G+gg1kqYYuFbimGTTxDs/L3lGHUUKiTPnLsBtBS0PerVaGqAI+SA59PnEQ
         PvaQ==
X-Gm-Message-State: AB4q+uGVuLqSEROWxAcUKUisfy9nqzJ0BnO3UeV2Hl9LrQRF1an18M51
	RyNBHlqy5EDxOQY06ljdKWH0wwt0vg0be/2AAIqAdTY1zDL9gvfr2MSMeWl8c/fDUlvG5zkinGW
	+q14U8b4=
X-Gm-Gg: AZFdTZf5fUwZ/JJuhJnI8hjZ47VXIWQRv3adNi72PA5a06EnsieNA6OLsJ3fHEJNPP8
	ZoEGCXboX4OYPJ064DxE0jbjm+TvgepAnRwOrRdVg4CwphnzV5LXqQ27bqsYGsHrewgUBIhqWtR
	aoCIzWw2rbBjBD0Ke0m50PTLDnlcsJpz3U5TwiYKVIM38NkzH2ydxdjCe6OyKz0LkIpEcXBC2R4
	ir4uBcj9BPojaEkz7bGB78lT9VeLD/liucjDPUpBECuxwJ+JugOmVeJ2pbeDxPvWTNbq5MyFmEX
	dGXuHzge0nwYZTMAwFtowb5Lg62NrzZSM67xUNKEyhq3VorYHBSoy1Olmk7+Jrf54M+4mocQvOL
	2yXAx83AF+6hyhNLz+6G8xUmEs/5REuLY5kHznimDYD5Dt8XzYkDCIdOVthbGJn17Nkq6aBh0n7
	50fhSETRlpoNv++S3UhUGfXbq20LIQuuOVEVAueBkMCC6PgGzRoXHzcOqYQF9pgT2UxnlNwpsEO
	dMkZh8MQwJ+8JQ0QtZTEW6diZWhCpx5Va9S9nP88pxFr5rY3BPAai7R9E4LYxYx9F+XLJtkMeCj
	HtPxM6fLVo5wAcuUGiuQu3n6IWbGc/gjkqbtWu3D/FIA/I7LndkGJ1mU4LZdGFiNLg/Z
X-Received: by 2002:a17:90b:4c90:b0:3b4:184c:c216 with SMTP id 98e67ed59e1d1-3b8e072b27fmr3807007a91.53.1797187223088;
        Sun, 13 Dec 2026 10:40:23 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0e7c80sm12905847a91.0.2026.12.13.10.40.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:40:22 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	jiri@resnulli.us,
	parav@nvidia.com,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2 3/3] devlink: vdpa: do not report a failed socket open as success
Date: Sun, 13 Dec 2026 10:40:17 -0800
Message-ID: <20261213184017.1027303-3-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213184017.1027303-1-stephen@networkplumber.org>
References: <20261213184017.1027303-1-stephen@networkplumber.org>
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

mnlu_gen_socket_open() frees the buffer and closes the socket on
failure but leaves both pointers set. dl_init() and vdpa_init() turn
its error into -errno, and a callback can fail without setting errno:
get_family_cb() returns MNL_CB_ERROR when a reply carries no
CTRL_ATTR_FAMILY_ID. The init then returns 0 and the caller goes on to
use the closed socket and freed buffer.

Return the error from mnlu_gen_socket_open() instead of -errno, and
set errno to EPROTO in mnlu_socket_recv_run() when a callback fails
without one, which also gives the other mnl users a sane errno.

Reported-by: Anthropic OSS scanner (ANT-2026-G67PFWMS)
Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 devlink/devlink.c | 2 +-
 lib/mnl_utils.c   | 4 ++++
 vdpa/vdpa.c       | 2 +-
 3 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/devlink/devlink.c b/devlink/devlink.c
index 85ecee92..5507f8ab 100644
--- a/devlink/devlink.c
+++ b/devlink/devlink.c
@@ -10698,7 +10698,7 @@ static int dl_init(struct dl *dl)
 				   DEVLINK_GENL_VERSION);
 	if (err) {
 		pr_err("Failed to connect to devlink Netlink\n");
-		return -errno;
+		return err;
 	}
 
 	ifname_map_init(dl);
diff --git a/lib/mnl_utils.c b/lib/mnl_utils.c
index c49afed7..0c17442d 100644
--- a/lib/mnl_utils.c
+++ b/lib/mnl_utils.c
@@ -165,6 +165,10 @@ int mnlu_socket_recv_run(struct mnl_socket *nl, unsigned int seq, void *buf, siz
 				  ARRAY_SIZE(mnlu_cb_array));
 	} while (err > 0);
 
+	/* Callers report failure as -errno, but a callback may not have set it */
+	if (err < 0 && !errno)
+		errno = EPROTO;
+
 	return err;
 }
 
diff --git a/vdpa/vdpa.c b/vdpa/vdpa.c
index 8719a636..b1381c4d 100644
--- a/vdpa/vdpa.c
+++ b/vdpa/vdpa.c
@@ -1073,7 +1073,7 @@ static int vdpa_init(struct vdpa *vdpa)
 				   VDPA_GENL_VERSION);
 	if (err) {
 		fprintf(stderr, "Failed to connect to vdpa Netlink\n");
-		return -errno;
+		return err;
 	}
 	new_json_obj_plain(vdpa->json_output);
 	return 0;
-- 
2.53.0

