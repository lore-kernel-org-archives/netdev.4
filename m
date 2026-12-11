Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007758;
	b=QT3AczWQDhdNpwgzkAbSM+XaM9xeIELSjJzkpe4B03s23qoHW5fxz1UBnV45XWJwzu47
	 7cUui3htbdJPBIAWFaNbNPxRbgFUX7ST7r6h3cCAwb63FRK35FsiuD6TUj714lGpfR0sB
	 CDjvpbyJ35i2p/MoyeTAjXmcYzFHFpBeU0Jq+0YdkuN6Vw6tVurjnFLdpad/jjE41jMi1
	 JsD9NazQ47WC0cPvm9N2sdjdcIhafJlMTQoyJ7AaYfixeH19GtzebEC2J+zkikhwEAQ8t
	 y2n5+KxWeVbwgg+rlYG9gqgdoaew8bq9nOrsIfl/rVoD8OAVsmx2+tqHiDbZLM5qR6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wnvZAGJNwZ7WLGv03CaRnJFkU+fkxJX2w+/YfP7KDvY=;
	b=gXFJRe/WciIYS0upF1/YN23NCbaysh7Q3A5l9/DBXMsdzwvpxOTtdlH7tLTak4vxaN1V
	 zJkJlBw93avT2pDWfsVCPAGSUibtJL4siBUm/aotuD5zvZCAQ7xmd5yaGN7r9h0+41EQ9
	 CUyU1fzDL9Wf8cmlUlucCmeswFoMQegd7DPDqGJZh6rlMhTd4QOV4jaDGHuBxQQWWmZ1P
	 uzH7mzk3/T/Q2kCevN/ctusV/on/5xI8fSiVoFOsDu4j4HncAG503X+4wJZtCupL0ly4/
	 y8ND6X15qqZD4KGoUGSRlzHqIiyWk8kayH5tH0zwX4YTBhahoQzLh6n1IkC2I0b8iCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2qd1yrn;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B9DB606A6AC
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 16:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B9DB606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2qd1yrn
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71ad047710aso562172eaf.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007757; x=1797612557; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wnvZAGJNwZ7WLGv03CaRnJFkU+fkxJX2w+/YfP7KDvY=;
        b=t2qd1yrnMLFjqr5HVljjOIKwJYAQwcPzrf6eWMAZat7Z3yRgOXipPata9oj1K2jC/w
         G4mjeo9kJcFyI5fllaVcdOFpO5PjB8z7tSFi/vMKZZ//mgmvkGcP+RXL/fZHkxhMJICw
         1pFyHA1ZN/3wMwU/nr7Cs5sHYihzDjF7M3ftp2arK6WSMX9bvYL5Vx+qqAYK2JgHbcWd
         kEw63Z5MNNl3KQSN8cpCEH1/Kxs2GMuMVetXm4s9ASiyhlAw8I+L4Bd43B2iesgtfwTh
         6Tn4ZH7XAGdX9dNVWGHOCLPq1DCShKLjgaAy79+gq9zqaNEDYrdyASDRtLJdAGeXqUi2
         nQbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007757; x=1797612557;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wnvZAGJNwZ7WLGv03CaRnJFkU+fkxJX2w+/YfP7KDvY=;
        b=g8M/d3GVbXTHPT5PDujN6g/SzXHJLC+k2Q4CI337uCf2rF4gByDer4y/LMK0eGmLV5
         tTm6cAKaWl82lSjrs7ckBkO2lhqZzSSeuKCkNjOIfq7RIB8XOZOtHGozHxUDV9lbBU5z
         PbVEb1El14+plidsLPOwCZPySynE5HnUQzpZjpydJJar0piDc6ztcNbS0N/8dBeKpFsk
         doT6oPVJeqypzpr0j4TaU9+BQERmYpRrF4T4aZCsozRiyjH7bZYRR1xrRDxAym+t8M9g
         PxwGvDyU5WBSnZmmGjnoJYbU+cYxR4ZzURISOXQiLfK1SyVtF2uOhfcfUaYYoK8I1VFS
         bifQ==
X-Forwarded-Encrypted: i=1; AL+hErGeIDN11omPT0UcId+3NVDUBK2BeP+5tjjDy8AW3U+IvcY+v1iNNnj9nB6BOQxRDSD8Tbbb20Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mmna9+VM5nUPnZnAv+D1wYmOieNpXstHiGMyqGLT/4fXPhkAd
	RtGxYSauHePZ/m/aQYy2FcEu/JrQgBFGGg4fJIHNVrIFrrZ8qRzCJp0e
X-Gm-Gg: AZFdTZfuM/tX0qAUX7oq1staEfqsx9lji+Nte4qvVE8f+Na6WOgCsqDNLmKrM6U/T7u
	VmMaWEFWQ8mZkBbn2YW7nS/RmimubWmTtqzsmgw6AX3gbVi1n4Py7jGENWe2hgn7zp8bk7QNjfj
	2jkhLx9jdHzX6knNuH035HeRvOORNmXDGLXUYLeJNizDE4dFWuE+jArMITJk6wkTqbfabgAiSt7
	Rhds84q3VWGCdoemXXlt4UqBTjcpQlfOXpEGiTzifRh6YEI+cR3PJyjMYlInWFyxqm3TEfp2d1Y
	QPoZ1Cpeh7/vmMLfWJayoazfuctf+P5AFMyfTAbjYyxK6P3YPCapYInr5QR02t4/DKVZssIVato
	QXTuQhWz0iFxjfHvvlYjniRHkLCZqvy76rVkWfrg/37ygJEzRAFDCkPso0MA/6P0q/ackc+pESr
	z8XYHXMmiZ1HDR4PVO/7bclJWSYXnu0cvyBQjRJPtKMY9qT3Jd9YLmu60gCVFxSFwyxaKZbCWd2
	CNZvxhk3N4SVRQc2fd/L/nOjFIRuJvhcKNapOOmN756Moq5bslaNT757dgubF36AzSnENHF7urd
	C+vdTZwu8VrmBIFwNjiXOPkOPOoItqyJRTtdzbYJQK9KpRR415swf00rN//i7TgGvZTPFAIDUFD
	iQEGMlaYVHiOdoiyyMY+/RAfWIXzJztg1NAgqxzSLou8xtGv53HAMrH2wRcCMcO5dLKbw25tbM2
	vP3HBuSVNnr5+4i0zaEOBfFWTvtgK3QEDN8mfMdCwOrlXwkuSokAQxBD0Se4Wrzr/1MAvzQOscr
	fU=
X-Received: by 2002:a05:6820:2214:b0:6f5:4c5c:7a72 with SMTP id 006d021491bc7-71c4cecfd58mr2412883eaf.35.1797007757272;
        Fri, 11 Dec 2026 08:49:17 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c507906eesm2331352eaf.7.2026.12.11.08.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:49:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 17:17:56 -0700
Subject: [PATCH net-next v7 2/3] ethtool: document PHY-dependent receive
 counter coverage
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-acx00-phy-stats-v1-v7-2-d32bb6de5669@gmail.com>
References: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
In-Reply-To: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

A PHY can count a frame with a bad FCS in its receive frame, byte and
error counters. In particular, a frame error count does not tell us how
many bytes were in the damaged frames. Describing both rx_packets and
rx_bytes as successful traffic implies a guarantee that these hardware
counters cannot provide directly.

Document that RxFrames and RxOctets may include errored traffic and that
RxErrors can overlap RxFrames. This also covers PHYs that count only
successful frames, without changing the values their drivers report.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/networking/ethtool-netlink.rst | 5 +++++
 include/linux/ethtool.h                      | 6 +++---
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/Documentation/networking/ethtool-netlink.rst b/Documentation/networking/ethtool-netlink.rst
index 8659761ebc69..b07b03610dbb 100644
--- a/Documentation/networking/ethtool-netlink.rst
+++ b/Documentation/networking/ethtool-netlink.rst
@@ -1668,6 +1668,11 @@ the ``ETHTOOL_A_STATS_GROUPS`` bitset. Currently defined values are:
  ETHTOOL_STATS_PHY      phydev   Additional PHY statistics, not defined by IEEE
  ====================== ======== ===============================================
 
+In the ``phydev`` group, ``RxFrames`` and ``RxOctets`` count frames and bytes
+received by the PHY. Depending on the hardware, these counters may include
+frames that the PHY counts in ``RxErrors`` and the bytes in those frames.
+Do not assume that adding ``RxErrors`` to ``RxFrames`` gives a total.
+
 Each group should have a corresponding ``ETHTOOL_A_STATS_GRP`` in the reply.
 ``ETHTOOL_A_STATS_GRP_ID`` identifies which group's statistics nest contains.
 ``ETHTOOL_A_STATS_GRP_SS_ID`` identifies the string set ID for the names of
diff --git a/include/linux/ethtool.h b/include/linux/ethtool.h
index c3a41fbd5426..746ed3a8b4b7 100644
--- a/include/linux/ethtool.h
+++ b/include/linux/ethtool.h
@@ -480,9 +480,9 @@ struct ethtool_eth_phy_stats {
 
 /**
  * struct ethtool_phy_stats - PHY-level statistics counters
- * @rx_packets: Total successfully received frames
- * @rx_bytes: Total successfully received bytes
- * @rx_errors: Total received frames with errors (e.g., CRC errors)
+ * @rx_packets: Frames received by the PHY, which may include errored frames
+ * @rx_bytes: Bytes received by the PHY, which may include bytes in errored frames
+ * @rx_errors: Frames the PHY counted as errored (e.g., due to a CRC error)
  * @tx_packets: Total successfully transmitted frames
  * @tx_bytes: Total successfully transmitted bytes
  * @tx_errors: Total transmitted frames with errors

-- 
2.53.0

