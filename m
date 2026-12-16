Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447391;
	b=JH0qTQJGIPVJEXDWYtNKlzCF4GABzBz0Kv8j9RR9kV61OlHaD96PPu0eCwwd4Aea7iVc
	 B4jqyeHNl/yn9IeOzBHeyMfV97PK97fdrJrTxPe+BMXZJvm6syhr22nfT0bthkuMIWbcG
	 mqgLDlrnYoCyYxotBDEbRgUJPERVzk5mRSc8xZLfTu0rRDtiQIzmhmRBPfBXKZHqv7EDc
	 N2M2y8dz6BQFny4R7ZLSG6sLGWhfGbNNAJPX2n32szNTYX0Z9+RAsW9ko8KC7siPPvrqx
	 +MWzaRmWvTOssKG7ScWoJaefNdRUDWgxeaC4M4B6cDFGHDtXg9/myILonP1gLUaAWEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6mffhUChzA8Mch3XYHT1eUNNiuwhbH4BLkw56jJr8y0=;
	b=YTPE54B7OlbK0+sWGvZo4EArNCT2+y+K6LJ/WL7Bqy3RBS9rwFi3c7SsTTMxD/nYR485
	 iUYzHobObZAfEAGX4SDbZ7tsNGmJ0F+gfj7GQjflLXNh1TezuQP/37xCihIt9i0kVY++d
	 zFuMQsvpWvJ7aYlamHKl8LR0DCX5zGkDtDs3sStuV8mxMrQexStSPEkdbWt9MtVOJIH/A
	 JT17iDk18K2yG+NISpDfWXtsEZm8EYirRLAZ1PPqgPAdt5K7qYbGIXZYLYHxKaygNnzlp
	 nL2JFVpQ48jCsqHJgdtWrCc/eEOCY6oNQ+NoB4QpDC73h5XALzkyJiLW6IpkRUSCtcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Wn3XT76p;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC09606A6AE
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EC09606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Wn3XT76p
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f47a86637fso13648935ad.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797447391; x=1798052191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6mffhUChzA8Mch3XYHT1eUNNiuwhbH4BLkw56jJr8y0=;
        b=Wn3XT76pRW62Td21rtbZysily+TG6vUthHxIq/z8UP+b0ZQ6S0pdrzPd7Ca7Jv+7v4
         +ZKOlrklfU25aTN2M0QFKGYLLePVa68NbPhm8Hadzi9pJsrJhQ7ZuwWk98V9917kNXTB
         a1Mt2MzM0p4WGMLLvFDOaHNG9pYyiTZmAC5Ke1rd3xpEUrwgbwEhRwuQXLGDTFoIrO7K
         9zOSlQMzpYzpSWwPlxZElG8B6N/krJWlGnXTMOas++5/nTK2/WqxcluM5akoXca2iKEI
         SxNpCn1VFKCUKKKl9wXwJfo6LWBajcr8zX2IvDln4N4Wkh/6nVU6JCmhDUIRePMplqA/
         ZLQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447391; x=1798052191;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6mffhUChzA8Mch3XYHT1eUNNiuwhbH4BLkw56jJr8y0=;
        b=CwUSEp7D6T6ccqE8rK+rCGyAiBjOclv6Rs/mYEPLeM+hPqVgL1rTOZGkHZJ1tqpTAS
         PsWyItpGvK9mtSvNaEuS0Exg5jzB7LOIhpovr6KYVMcaBJ2mf/g3QEpemLCUek0+prMi
         aP/H2JPa5XbjrC1cjnQCC26ZJgxemwAH+59PXNNIi4uhbuSB6etyD04q1NGwkmrPycmw
         z/h5FfjHqDzWuXruRKFmykckHxI+P6cUnEeSQKnE8ILoV7Hd920nzAszar8zB2VECWwZ
         LE9VNolUPHlUNROIwLh3O4f496nRqRk89S3fZ59OE2FwjbMbDO8cu/EEVNvV8qkw7Xbi
         6yGQ==
X-Forwarded-Encrypted: i=1; AL+hErHKpFSUdODxxNh7FQ7r0UZuA1v2gYGzyD/kiGX7HczuaZ/nDaINkPB4nD3sKCHSTnmIwBKbYqQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlOeye2bsZ9XCyQJwiDW2pLW37NW525VHGv5C9EY5OfoVltuln
	HkU0605TMUhHRXhyoWkB5dkrp9P8NBqRo1Jy4zFESLkq/uSp4ccavzNuzasOSzFZyqc=
X-Gm-Gg: AZFdTZdSpkMAZXE1P3SZZFCJQwt1y+CX0aDxWL89QbyS+B3GurEqlWf6OiD5THCzZ87
	AJKQ5gmnUp2B2dkrfG9mZ+iN6Qjav1+L6Kzpkf4tdMeya96gr4M51GTzVtMw0i7kfS92T+ZRGU8
	UiLorq+waO6/8+CDrJCFmPS7V2+E9IumIa3CFw3f4Sw0srlmLgnMEFVP9Yl68BBKzcr9TEAQtu+
	KmobnRFKOetu7SoaEyVe4dlNrpuEF2jVgucO5LhNNvbLTPagLai5/cOdnhfSNiC0FH/OTl5LKqL
	JjF8pJd7n6btghEpkiYVYXonUfVeosYmVYr2tSEYW1y35xwlYczl5Hx0mtwhEmh3GtJILP/ktKb
	LBA4Wg2gwVJ+WIrLtUkcvpPFTJOmmF3hA8spY4u+IiZ2YiILnkC/VTJZuPgp0H0mIis6+QvWSyE
	xKGF1SktdZ8sglGtURkoPXfnGAI/cTrma25M3C/O2JW9MZlXlfN11NF0bnYukZjZi97W/2KvTpb
	OcF5xxA6pEkzHul7n2FJsIOGKFdYEcThDKjlhSrQcCIn0OvE/14r4c5Reiju8oyUO85gp3NXXbP
	rJuW1iA8suCtx2XcXBIn5ajlKDdoehDPdmPkI6bp7FM4kQ6JI8tZx+y4CrAb1k1iF2z6EKTV0s2
	JNd02qAwsfsmwfg==
X-Received: by 2002:a17:902:d4c1:b0:2e4:adb3:c776 with SMTP id d9443c01a7336-2f51f42a25dmr38784695ad.24.1797447390701;
        Wed, 16 Dec 2026 10:56:30 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm53914515ad.39.2026.12.16.10.56.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:56:30 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: gsmecher@t0.technology,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH bpf 7/9] gve: free the frame copy when XSK zero-copy XDP_TX fails
Date: Wed, 16 Dec 2026 10:56:20 -0800
Message-ID: <20261216185622.5655-8-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216185622.5655-1-gsmecher@t0.technology>
References: <20261216185622.5655-1-gsmecher@t0.technology>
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

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
copy is leaked. Free it.

Compile-tested only.

Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index b4dbfb1ba39b..a2dce3f01e2a 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 	err = gve_xdp_xmit_one_dqo(priv, tx, xdpf);
 	spin_unlock(&tx->dqo_tx.xdp_lock);
 
+	/* With zero-copy, xdpf is a copy and the XSK buff is already released */
+	if (unlikely(err) && rx->xsk_pool)
+		xdp_return_frame(xdpf);
+
 	return err;
 }
 
-- 
2.47.3

