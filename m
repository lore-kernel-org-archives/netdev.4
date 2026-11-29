Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916487;
	b=dA1xqXbQg5VEjpG5CpK9q3FFclyRJHa/XSWn/RAjUhjXEV7hSBVNTF3vDTjKo461h3oV
	 nshYQBL70d/28zXgb493G7iuklAhprlVk33a6PekomgsrAzlIg1w+9jMIP4uECin4tFgK
	 uObkwwG+uVV5p1iWOtmEniApRMPBzr7mcUofEtsC7XrgpacOYtG85XT+V94KlE8ZvRRbL
	 oSJIBZVQL7JBvx9CXRBkn7BIZf9Gb20DKRag1hddsflmX3u3Ts/yjWEhJrc1rSZhFCtBv
	 PzK/Vu+0L1m1or+5jSbE7AYHBVcdOWByfUJh9mAzoM7WFmRld2z4a752EPTwcKGXjtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ChKJU/7Zg4pnTyIde2snYmQqgqsrup0Flm3eWi4Vvhs=;
	b=fkuZsT18jOgMblwrEcQ2mkcY+Jqqfq8NKqJETuSJsxi4RT34aBpZSYk/lPLJy5zuThNJ
	 OPSsh1M94q6E3J8snIITbqPDUbSPf0+zvSMzDq0m6uWfWIej6bUlIPWARLzNT/aZkj9jk
	 i+xIDj/VxyOqMIsUP+6nELuru+fXLIOJr+nHnMzA0PbaLKk58Fnxh9R30cw9oVgUpnF2o
	 XhWEapqyCxnAIgchgq3W/SmjugBor8YBhJ0i9sji3H/ANKLGVWYslGzFh4COuzRKpBkac
	 XCKa0Cr7E5uqOMSQ7nWqsaRWa7fRzs46ULcUlFxtSr3gICG89089WLX8Sn4BZGimm+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vev8BM3d;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C91A606A685
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 01:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C91A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vev8BM3d
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-93f22a8515eso793788185a.2
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 17:41:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916486; x=1796521286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ChKJU/7Zg4pnTyIde2snYmQqgqsrup0Flm3eWi4Vvhs=;
        b=vev8BM3dK9Gi38kFAFwIoQfv/hZyeYIlG2yZb/aqNRzpbnTKf0OOGKg7EaLuQyKZxn
         L9RvEHOJJ/kAFFQ7O51dkoA05nzPO9tAzPQoC45Rt6RNlnpZlYsTcHaeQQUGbuLe0/F6
         qZyubuqN2l71YV0znroPeypwuNNgc4Q1v7MHwiOzv2sT8DQzbLMbQ7f6Lqm1ik9EhaDl
         wRgB1wm7wlGoXMV6mr2GYW2lCl9P+iucWSyK7WkzriTS/oMTg96nlrv+1/1g57VHL/GD
         r0QEvMDSBgUqBm/OHpioHOcl2krGZci8abbariYEqk/ia5fFsjbKPxGlf+43YFZlEvNQ
         YGGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916486; x=1796521286;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ChKJU/7Zg4pnTyIde2snYmQqgqsrup0Flm3eWi4Vvhs=;
        b=ekFXMaEvfdG6XxpYDWBoInT+WxvSrB3J0EWXJu9sUq49RA8I9dmNKkKn39e5L/N2bi
         CtNVMTGMflOi2CnrND4l/7so44SZENrvf9osc2DiB+YGF02+yZ1jZtVg4Mcu9QNpWtNG
         XWWOIng9YoS8wmbx8tYHI73rd0eTbWthjIOcV2IjiCgF0Rk6DKwTh3htnC4BRcdlgiDt
         RNtyR2sAVPcpLsqN8C1oFXXG/2aoAcH8gIrkiuruSP5udSiqoh2+IzpONhG7dRYOmEV0
         JdSlw1092enwpP33ZBufU2x4INW7h5D2Y7KdIucRloql8ZVFi8oEi2kGkTjcRCpEcU2u
         9TEg==
X-Gm-Message-State: APuU4Z/eAQsbtf7pJ+XV8gSfw69ov3p5UXEMX02DhbmFbCvjIYWQKUAT
	OYCUZ0lyYWSSBuG0yOvuchn5/CvSG3liX2tcDWqGncAP780WE0LEkgI7KvcEtz7OgXN/wQ==
X-Gm-Gg: AZFdTZe5460yc24b4eqmvOnLzs9cFgTz2cJAGlYQN7Ndr08UXixgYDq+F1f7AH0CkLb
	KFLchGm3OxQw+Sna0KX2wQ+w2IoPvx1cWMCA8DUTU4Qpm34+Yy3TaLbEGZJ+d9HqRTsAn9jxVei
	FICuCMfvv0Molz3njEpUGVsdFo3ui5WlobvdhuzFfmeLbTIHnIBnjH88L4vGRTqsXsLtv4rOhg3
	TYc5Sq81kMSn2yiEZspeMQkKvskUeOjBa9oDTZF+qiNnkivhOqHYC9Nsx2zRY7rav4fZuQixzK3
	PogX8eFS29YEmHZ3W7zhZIuQMjqT+boNm0eB2MiGnfVZQ7ZieY+rS5qizAst0UsJESac6ZQm3Kz
	ILr06xxZ0bwTnJXab2lFlD6UPSjhmhAO6VVRu+ICDz093b80q3OEiOK7nZNEDpF5wRIDaGusc7h
	bX6j7XXGY/EAvNNylSIthJnkdFCu5OMaEQRHuXS9GWy/CM+hvXFIM58Lm8xd0AtOoNGwjL4FoFp
	ccYhZKuxv5X+XDIWYRdGyhgB1U3ANehpVUl+BcjzC9IE+etT2hRqh3s/wp8FidJUS5wWSEpNJ2/
	jLK9rjDsAbFXBIXq0/rsgZOUJTSBZ5jR/XuGTpDJQQX8rTRDAWmrvk9HzoHURaieZ3fDEIVkjm7
	fIqCg
X-Received: by 2002:a05:620a:460e:b0:949:7792:1106 with SMTP id af79cd13be357-949ba823b70mr5211154385a.1.1795916486036;
        Sat, 28 Nov 2026 17:41:26 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb4219c4sm2197453985a.41.2026.11.28.17.41.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:25 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] net: dcb: correct the enum values named in the dcbnl kernel-doc
Date: Sun, 29 Nov 2026 04:41:23 +0300
Message-ID: <20261129014123.57368-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Two kernel-doc blocks name members that do not exist in the enums they
document:

- enum dcbnl_commands is documented with DCB_CMD_GBCN and DCB_CMD_SBCN.
  The enum has DCB_CMD_BCN_GCFG and DCB_CMD_BCN_SCFG, and the
  descriptions were swapped as well, "get" for the one and "set" for the
  other.
- enum dcb_general_attr_values is documented with DCB_ATTR_UNDEFINED.
  That name belongs to enum dcbnl_attrs; this enum's only member is
  DCB_ATTR_VALUE_UNDEFINED.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/uapi/linux/dcbnl.h | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/include/uapi/linux/dcbnl.h b/include/uapi/linux/dcbnl.h
index 7e15214aa5dd..820cef1c1875 100644
--- a/include/uapi/linux/dcbnl.h
+++ b/include/uapi/linux/dcbnl.h
@@ -290,8 +290,9 @@ struct dcbmsg {
  * @DCB_CMD_GCAP: request the DCB capabilities of the device
  * @DCB_CMD_GNUMTCS: get the number of traffic classes currently supported
  * @DCB_CMD_SNUMTCS: set the number of traffic classes
- * @DCB_CMD_GBCN: set backward congestion notification configuration
- * @DCB_CMD_SBCN: get backward congestion notification configuration.
+ * @DCB_CMD_BCN_GCFG: request the backward congestion notification
+ *                     configuration
+ * @DCB_CMD_BCN_SCFG: set the backward congestion notification configuration
  * @DCB_CMD_GAPP: get application protocol configuration
  * @DCB_CMD_SAPP: set application protocol configuration
  * @DCB_CMD_IEEE_SET: set IEEE 802.1Qaz configuration
@@ -730,7 +731,7 @@ enum dcbnl_bcn_attrs{
 /**
  * enum dcb_general_attr_values - general DCB attribute values
  *
- * @DCB_ATTR_UNDEFINED: value used to indicate an attribute is not supported
+ * @DCB_ATTR_VALUE_UNDEFINED: value used to indicate an attribute is not supported
  *
  */
 enum dcb_general_attr_values {
-- 
2.43.0

