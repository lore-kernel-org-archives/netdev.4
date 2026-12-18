Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625199;
	b=xao3pPDN+ysgYAv9H7qWmg+8spvWYfaGO93dEBSg2zCSyv99Wj2SLhg5MfI2fel//YUg
	 9LAS7scdm14fqYp7VEd8UBLNYkcOYJop0K3kXl6CAX4/kNM4RdDzBSfgxSF5wUh2iQDJ6
	 /TINBMP7DM/xc84//COB4gyFQMfr0GGe9WJEetNUFKdNe+JvvjAw5VNOOzwxe29QmaS9i
	 RQJgNTgiUUtwC2u97BJg4PzxlV7vTG0uUu4wFYEv9dCCqNGNwU8sQdDBeHpIU0h7I4oKA
	 BZTTMM8OM3r5TF1uqDQ8wIgiWm3/K7QCHX07Ncf48G8dZIKoNs7YynC2IJif4vfUZxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yVqgBcvxV3qUCXv5ffL/lnA3FusgxACgOmPbXtvKoiI=;
	b=1BhA6DFDx9uQOuoB/X6t9HoiS8Agy6YKT9BEqEG8iPsyyyB4cLQpsrwEItvtkNLe3fS5
	 1DCfuraSsZm8ynEgt2xR9eWVWhGvgYXb0ekSmb7Gare+jk0MpAI92jOspHZeEQnkoHlfp
	 FD+c8N4RSbnK7YPfrylzbWiuJ1YYcoa0JEF3cgRhFIZyGrJeRgrhgwswYNOt/9A6LWgNq
	 9y+VBhabh5TFG6yYWfJ5sc6cZiPEM5ym4yJ49bfbL39ZCrj/vyKKx5HlyBpHNqN/h+RS2
	 yAT74Tew/Oc+W6wILt+41X9hR0S2UgzZ8xv5twt+niZT8b2kqJJ/IJfdclT+KVP4UYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TlatO5BH;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDE60606A332
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDE60606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TlatO5BH
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so23619835e9.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:19:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625197; x=1798229997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yVqgBcvxV3qUCXv5ffL/lnA3FusgxACgOmPbXtvKoiI=;
        b=TlatO5BHT02KtHCCzEmP1NCToHVFZ3Oc87DhDMr8VVzS874qs18OkCzq/jK+U+DnoY
         osGjFrsDGLZDPbCRiUL9rNOpSP26OFlWOin/6v/8jL1ppAHMjmVfCchNsZrbyRIANSah
         wFIAlmIb15en62Psw1ITQBCedAeaDvN46/dAfispMZWGLW6sPKdKEJfLr1zvRikHJECO
         ficaz+eNzV8axTvNtr/CL6y7ke4F/OQgE+DBr9R5utR1wayFjr+Aede22U1ywzfL0ydv
         MWJ7JI+9/mUYJacO5SeQqcN2+R4RaPo1Lq6VnWZ4zh0n66PasO12aaqZe2PiWjyKpWfW
         FQPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625197; x=1798229997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yVqgBcvxV3qUCXv5ffL/lnA3FusgxACgOmPbXtvKoiI=;
        b=qRZg6LXGeSpaKec5F3hR+1nhLOhhKW239i1gqulspLIw/4rF7i3DwMx3G4w5SUlPT9
         h+S7FIwhYF9HJoEt8PcaS5dxilY60C0fXpPiCEB/+7aUBrYrg5VOVivWbhjXefCmfJ/Z
         UxPgHSVufw9EP5Jytys2cJEN7BnDL2qT4hSkrjZUa6J+tOXGGjw31/4nCTH4XNOTxDoD
         BOKEWWrbqYk9DpKmiy0cb1fWxb3hOb2AyAvEopwek0z4xklCtfrfQ0z9oC4baYp8apbs
         5R2acLl8SLvcC9rYno47RSTqOw5RcVmtphDn1N1hlTkwlUJghbPv5IV8m+o4BWvGnfk8
         cVaw==
X-Gm-Message-State: AB4q+uFzUA0Z3Oe3qhLv+ITd6VWdCCCXOjRyH5YQxDqj4/fDY9R/eNgg
	a+ITSNi7QoK8d9CHZ35dk1YeRh+NhUB8Qa0y2GwK+9Fvpwyvfbuvt5giiLjMaEPT
X-Gm-Gg: AZFdTZcdDS9CfKsmgu9IoBAHFMpI216Zofl13ww3VFl1r6Me+PJKmyyDvp7YqSQ9Fcn
	VjHRPTHwQyXxV3yLnIPzG1xJl5/aRNdmLEXHfDtFKcKGc3Zj2Hss+CeakQrTIW/HmLV1mZWjwjz
	tWflkiQAqR+zS2l0GOxlDzRihzd9iv801PlZeqf7IEQqRq4xHP3g7JgnnC51pHZDv8jsWG/Xde8
	1EVUJEM9NABSWaeBQa/CM9Wk6KlpFXYrYRen//OWDCV3IVfj2DOVveoQs6UYujF3nfPDr4g1dU/
	LLPXS1kWISflx+GzQO8DoSOdrMKpGdebg/nGfmecv6hth9o+aHdzBRIli6DxXTONvHwMHPtsWRZ
	AOOq9k8F5/Mrw3Op9r9vShuOCSIMDB51tIpoO3Px47Ei1GSFQ6Xyv201jl2fkuGJufBy3M5vfTu
	mox+bUzlnv1OMkfxT+dg0PSNFuHitySamd8pUxFShMi1EkLSHvYxrwr15YcSIuho/1jgD8PAYv7
	L7gENS5Tfa7H8WYH6Ty96olglEtXS3a/o5tpWv8bhnqS7vTLGny5fnAXwM/i/eeyXT3a3rHSEEW
	bfUOk+sH1OpmTHTQYIIPvjLEdW/6ZpnIwt6ZsqInAyxVDxRdeRBHfKivXLm7JFCgP8FVkPi24DV
	cfqQ2he8L1XYkwen6
X-Received: by 2002:a05:600c:871a:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bd9e0a5ed6mr121096855e9.9.1797625197260;
        Fri, 18 Dec 2026 12:19:57 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm16844001f8f.25.2026.12.18.12.19.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:19:56 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [RFC net-next v2 4/5] NFC: nci: Use skb_peek_linear_obj() for notification headers
Date: Fri, 18 Dec 2026 20:19:26 +0000
Message-ID: <20261218201927.1956829-5-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
References: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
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

After stripping the NCI control header, four notification handlers
check skb->len and cast skb->data to the type named in the check.
Use skb_peek_linear_obj() to derive the size from the destination
and require the entire structure to be in the linear head.

Keep the existing -EINVAL path for short payloads. Leave the credit
notification alone because its size depends on the number of entries.

OpenAI Codex identified these callers and drafted the changes and
changelog for KSPP #140.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 net/nfc/nci/ntf.c | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/net/nfc/nci/ntf.c b/net/nfc/nci/ntf.c
index f5c9a8ab7..c16eb7907 100644
--- a/net/nfc/nci/ntf.c
+++ b/net/nfc/nci/ntf.c
@@ -33,11 +33,10 @@ static int nci_core_reset_ntf_packet(struct nci_dev *ndev,
 	/* Handle NCI 2.x core reset notification */
 	const struct nci_core_reset_ntf *ntf;
 
-	if (skb->len < sizeof(struct nci_core_reset_ntf))
+	ntf = skb_peek_linear_obj(skb, *ntf);
+	if (!ntf)
 		return -EINVAL;
 
-	ntf = (struct nci_core_reset_ntf *)skb->data;
-
 	ndev->nci_ver = ntf->nci_ver;
 	pr_debug("nci_ver 0x%x, config_status 0x%x\n",
 		 ntf->nci_ver, ntf->config_status);
@@ -123,11 +122,10 @@ static int nci_core_conn_intf_error_ntf_packet(struct nci_dev *ndev,
 {
 	struct nci_core_intf_error_ntf *ntf;
 
-	if (skb->len < sizeof(struct nci_core_intf_error_ntf))
+	ntf = skb_peek_linear_obj(skb, *ntf);
+	if (!ntf)
 		return -EINVAL;
 
-	ntf = (struct nci_core_intf_error_ntf *)skb->data;
-
 	ntf->conn_id = nci_conn_id(&ntf->conn_id);
 
 	pr_debug("status 0x%x, conn_id %d\n", ntf->status, ntf->conn_id);
@@ -918,11 +916,10 @@ static int nci_rf_deactivate_ntf_packet(struct nci_dev *ndev,
 	const struct nci_conn_info *conn_info;
 	const struct nci_rf_deactivate_ntf *ntf;
 
-	if (skb->len < sizeof(struct nci_rf_deactivate_ntf))
+	ntf = skb_peek_linear_obj(skb, *ntf);
+	if (!ntf)
 		return -EINVAL;
 
-	ntf = (struct nci_rf_deactivate_ntf *)skb->data;
-
 	pr_debug("entry, type 0x%x, reason 0x%x\n", ntf->type, ntf->reason);
 
 	conn_info = ndev->rf_conn_info;
@@ -969,11 +966,10 @@ static int nci_nfcee_discover_ntf_packet(struct nci_dev *ndev,
 	u8 status = NCI_STATUS_OK;
 	const struct nci_nfcee_discover_ntf *nfcee_ntf;
 
-	if (skb->len < sizeof(struct nci_nfcee_discover_ntf))
+	nfcee_ntf = skb_peek_linear_obj(skb, *nfcee_ntf);
+	if (!nfcee_ntf)
 		return -EINVAL;
 
-	nfcee_ntf = (struct nci_nfcee_discover_ntf *)skb->data;
-
 	/* NFCForum NCI 9.2.1 HCI Network Specific Handling
 	 * If the NFCC supports the HCI Network, it SHALL return one,
 	 * and only one, NFCEE_DISCOVER_NTF with a Protocol type of
-- 
2.53.0

