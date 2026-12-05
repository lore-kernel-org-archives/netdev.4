Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464079;
	b=u5CH7aI7OoCZ38C0VqItC6h8npEPUESKlt1fXqzCDB14Vtkp/suP0fYtJQqs4rVZqD70
	 1YknxzZbCiCAMdEi9epRO/VdXGTlJ4nHnaaNlhUh7oapVHU5fVcY6EgNwf3mBke0WfFMt
	 PO26wpkS+FCTFR4d1NQSmXIq3O+DykLb633m0l262A9IiyDcBe/LHYHFTb6al2+uh11Ow
	 KP9b5mJB16e4BkPAGer/QDNp0CcTKKns2l13AJqyhLKVlOZoBOsf8w4IvPv2O/bMi+R56
	 Xcv0zLKZjT2iqXljGD8O976GdC5hTufSA6IEvItQ0Lj7WRkkWliQgEt6p6RkOOvz4pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v9aCIWjSc1SiEsV0v2DpVxO2Zk9j3bb/CJxIt4wDFWo=;
	b=mf2xUiCHCd8O4zxScTUsS/2I7GXVva6WVI+tY11YeyjU4iVGumvD87Lp8Ms0kO29ra13
	 PZw0hWr4/6GRll4yn2+W8iZOQesE45kQkb9voidNat61qE7EPeWBsoODBiSbizpZIh9RQ
	 dsk+5Dow1J7cldkMt1oDxuKGdmE1Sz/PrY5VDwRnWz3l9Qy3WWlBRlDJb7d7eSk0cVut3
	 6gQoeeCdrXlohY2HJexT9NBpkDCl/6DTohhHc+LYv4T1hM/m43hyBMqGq90OhJYLLpW/o
	 eWebb5nDSCj0uJBrPXqrjZQ868bCo/RWQ5kEqHnzGFBF2JalRpdoo+cfv+QYF8KJA2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NIFJ9vZC;
	arc=none smtp.remote-ip=74.125.229.133
Received: from mail-dl2-f5.google.com (mail-dl2-f5.google.com [74.125.229.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB4F1606A32F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 09:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB4F1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NIFJ9vZC
Received: by mail-dl2-f5.google.com with SMTP id a92af1059eb24-19305bcb6d5so347277c88.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 01:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796464078; x=1797068878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v9aCIWjSc1SiEsV0v2DpVxO2Zk9j3bb/CJxIt4wDFWo=;
        b=NIFJ9vZCbvc5mVm1O4BN49jJ6zR+lHPcozBVH4pNs44ITlfVvgIxxKPJ6LHuorGR4n
         YZQbm2sAy4w2Kgp9rRF8djksjGR1nOd4DOYWTDOy0+fEs4DyZCR/b5W3JGUrFB0zVqzF
         9ZuMhi26R9h1B4afsKQDAemIE1BZ4536NEhMdgYEaiFb0YiFgmz99WzJBtQ3rfS76wqx
         z6eTs2bpRS0HWcI6UQaVhUFF8KrVjds+IPx7TzFXCSfCFEdAz0AXXpQI3LU8ULbAOENG
         TfT7QzaPyf9sPh6o8KKRZzXtLtYuF41TTgTJboJJQgB7TQIaq0FWtjfiSlxRlcaGKyFP
         Qxkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796464078; x=1797068878;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v9aCIWjSc1SiEsV0v2DpVxO2Zk9j3bb/CJxIt4wDFWo=;
        b=1VwY24iRRTDWi9YACnmekibgCnSFD/TiCS2mhT+qLK6sbMqD+uEO1M3X1VqNgQteI2
         WDNV8AlHsvE7zl+vHSu6XSXkvrokI0eqJIl44duK+Gf+eR3Bll6QaMf50Ko16aWGi7vr
         T5er1taq63JOpcR3uO+zagw3IF9WGS0DDl0OWbT6SEWcSaJbiRYdMzX3iLimqpyfnU3w
         vms1ZU2nMTLAjO7LszG4Qcx8xX1fFvBkDs75OZ9hucOnMk8YpGhqtxpg03QPz/Lw5aJF
         bwrO/kINxM5GT4ooy0R0JhYQBtLhbHZ1wUsHuroc+a2JAYhZdwqZ8qGthz/ucr1XRz16
         gAJQ==
X-Forwarded-Encrypted: i=1; AL+hErFOv7dXFUUbHVA7rXSFZ+RT/8X8Lq95V0tz7xfiHTzPyeUSKgLYazV8u2NmaLAdlzZyJ646Ujg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+T/mMq3bIZHxjGhhtTJOjrrV6BLZq+z8MpsbdONQ9m0e2z6SpW
	rAzfs83BgKr5kAN1jeO7gcyWQW95RBuTdUn3MaCAiLwYX7BP4b12ZmHP
X-Gm-Gg: AZFdTZc4pntyCYa+2E7ya+Hc+9FApZZIHwjiUsWV4kuKs1GZvzTmSakdUECN4/gbYzm
	gmrTJD6fYyATXkz8/H5FpAtAVhYBXpjHaCF0nt9p7o9kzZwfyaBkmxECwVLz4YTmsv6ByrnNKht
	c49m1e7XDYIy2tq6PyQFhx+qSzT0Er6C3xi/vvmIN/kQcjvMvN1h5pILUpInXHot/ZsoIMEdz0C
	SUGtnsx2ib2mucKeSfF8LA4u0X39R+fsWsKjZpxe1q4usIKhQOgG4C35d7VMEKnH5Kpp5rdOD8C
	yY/BN8WgriPgYEG+3XLsGb6Yjx/DIauvBvsG8ILlY1A/p/5Luy3/tARMGA+24dzdD0qO4xigVXp
	89pGDjGmaPO9T5ukvZ6wwJta5xCvM8PZT3TILF7gxuSVGzVC+BqKC/n938Ps1jdG7tnQm+M4EnY
	PCGW9IhmMvwCP0Fl4+vfyj9ZZw8BITmEQn1I0fDc2aXWPaMahkhJBskjl204pCnNTcEgR76c4ND
	ncH73mIqDOaGqvot+kReToqy7HjzLCcazmK6ssd82zcYET3pU1IZ9Hv7EJq2Oh+s3EOfsaO+dfF
	f5R6duJSfdJoaTsvTTg57h5wQWdlrb84CIvrvpySJ15WkyNvl/cUiV3CySsO33OURH0A38kAAtT
	PI9gwdBonGC4sTuVLIoJmqEpMvHpPRgAZ7D5LncB5
X-Received: by 2002:a05:701b:2812:b0:1b2:4c54:d976 with SMTP id a92af1059eb24-1b5d7253e1fmr3619549c88.31.1796464077915;
        Sat, 05 Dec 2026 01:47:57 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm14768310c88.7.2026.12.05.01.47.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:47:57 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>
Subject: [PATCH can v3] can: gw: reject frame format changes in UID updates
Date: Sat,  5 Dec 2026 09:47:41 +0000
Message-ID: <20261205094741.38176-1-dennylin0707@gmail.com>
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

UID updates replace only the modification rules of an existing gateway
job. The job keeps its original flags and hop limit, while cgw_parse_attr()
selects modification functions using the flags supplied with the update.
A request that changes CGW_FLAGS_CAN_FD can therefore install CAN FD data
operations on a Classical CAN job.

As in cgw_remove_job(), require both the flags and the hop limit to match
when updating a job by UID. Changes to either setting are ineffective
because the job keeps its original settings.

Fixes: 456a8a646b25 ("can: gw: add support for CAN FD frames")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
Changes in v3:
- Also require the hop limit to match on UID updates, as suggested by
  Oliver Hartkopp.
- Add the stable Cc trailer and use the CAN tree subject prefix.

 net/can/gw.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/can/gw.c b/net/can/gw.c
index 8a5327d8a00e8..a46f781aa67fe 100644
--- a/net/can/gw.c
+++ b/net/can/gw.c
@@ -1123,7 +1123,9 @@ static int cgw_create_job(struct sk_buff *skb,  struct nlmsghdr *nlh,
 				continue;
 
 			/* interfaces & filters must be identical */
-			if (memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
+			if (gwj->flags != r->flags ||
+			    gwj->limit_hops != limhops ||
+			    memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
 				err = -EINVAL;
 				goto out_free_cf;
 			}
-- 
2.50.1 (Apple Git-155)

