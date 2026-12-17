Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531443;
	b=A/Cjejl0Ftl4NbWFdZ/V+gHULAmMf/QHM/9lsBF/yq/hI/f7jGAaY2VBHbZB9/t42oob
	 /t9K7h+rZIjeNOBH73tyirC2eNq8PQw5oqaUA/AA/jk0x2YHPMifufyPZIzF3b+WcB+eW
	 RtkvaUWeoWE0YifSzPxNVpDCvd+2BuVHHLwiFPGFOlCCKr3fMo4MNibqCCJ+j7DiBSNbC
	 UhdQ0TfxnnbHCD0KjEhZD5RILK9gGpLPI2bqZdq5YRsKqz9SWWLz0Q9s9aPwc+GkbkEMj
	 g5r259J3G5nhX30JVYHorN6HUhpJp5fS+K0iUGU7prCTVgdcnlJNd1me1SPiV3PD8Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v9dD9HaLpPglQCPXlfljYubO3SdoROh2SJwXX0y1x3I=;
	b=WOTOrll7lR63OfR98pw9YDtfJSL113Z/xknzEm44hcF0eSzpLBFnDWJOepVma44ItvAL
	 2S/nBctFZBKNPioMAlkDJXjnl0GSsKH+N+n6Fid9ACa1CljuQGeOW9BLHNgGLe4rlb2e4
	 wuA2T+yC5j7lfoUuZzncxfhSySS67orE2u7rvBAnPcIP8CL0CYTn/if8c597w0GiTvXae
	 54g3EqibhYBy5RxFxhe2kCd0bOfG7reM7r+olweyPHrROteVgeVpYQTS61zYpJHO07dTB
	 kdq8JG9Y67awVFZcLShAlDJIaN40eSOT3gok9ZAnaVmCY4AKaXU8ZqtOLuj2n6UWIQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ciM4XOGM;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FBA606A339
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69FBA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ciM4XOGM
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so511497b3a.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797531443; x=1798136243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v9dD9HaLpPglQCPXlfljYubO3SdoROh2SJwXX0y1x3I=;
        b=ciM4XOGMmK0UEZpqhdqUzbOaEH36vsV03gxo0a/qdLApXyFQEwdMhcIm0z1wq86LDW
         7pWte7pZX6o6A3SXAjKNn/5u5z0zNKa/mzxt78wTpJhaPOAJjsEjuhaeUDPOd1r2Snw9
         2LBraF+2OHEcolAhLdoxuS4ExBlXwBzWstuTgg2Hyex5Rl2S+9xt4hXVJJCpNNj02oOv
         aHpQ/palxzd6tRxhOZuiNCAXs8WTPaxJUZIPR0yzRmQGPht2NjMVzAFaDE8sb0sqcxQm
         Bsw4I1RabfoWj+vL2noYFDrIQWULnLBjQeNW13JNYUqj+4WXu7InD2M+r9bu2/LO2xMa
         Z3/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531443; x=1798136243;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v9dD9HaLpPglQCPXlfljYubO3SdoROh2SJwXX0y1x3I=;
        b=bbAfnpmqdCYlTGn/KEmNITLRG/9RdoHfsvKO9JAWjKIzI+fj7im92t+g0VbXVZ8gJM
         U2QW5O6x36bO/taUkziMT1D2iLkKwOC5jcpxZ8QmF95uYf1kQsRL56mfpktr9RGpYpN4
         UXc3FjUWRaGntN2VSLDyIrMVCYUFnpL6TchnoM8Z88jSBD8G16PHLTzoAX7N0A1n8w3F
         UlgZna0nI/SlBH0D0bS2+DpLI1BMAVbLeshpaPGtUjY5ejPmsj31Rl4lKb5Da5TzI3SP
         kS1EBgg1nudUWHPkycQVE7zm3E5eGGtCKC1syRbsv58EqTaTfbvyhPG0TEeH+zKY18Hw
         hlSA==
X-Gm-Message-State: AB4q+uGDgJ6/Gtw4JLED4lzziFm/xOo4FeOaAzg+3/6YIZLTyHUI4j5d
	dghZW9ZEWhIMoSdByFF4DBjo7wR7E7EvbVicHzqai91yWnzDZz/3eIkMgYYPTuh/oc3s5Wb6Z1B
	MSUSMBEM=
X-Gm-Gg: AZFdTZdBKrBDRUvR780XqDXNvPYw7fH6SBmfQq5VVpjxOzy7mYelsWqfCtTXNDVMEyj
	xU2m8JT92F2BmGGui1U4e56wiF9za3FHa00EvnoZKsZBX/YuDr5Cs9VI8HLitVSkr0XlIMqFe+N
	FNzUZR4nEfVJBRiMkvZ1DHTwNX1iTRNdMX0+lDeBMlX6K+SSsNDd7LRERMzN9+1hlAeLRifGTb8
	JqmAVcJ5HO187VUpFRfJZH41QysG1IrL8QAY7YTsi3Y1miwCF/e/6bhPySJ96/1vTxW2+aL6vR1
	ojQTCtQvtkem2XGzoh9hgFjqd0ty+Mb5XqreykzuvCZgXPV2McK3eQaL1HQ7PAtySEBP1lhHn1h
	UHB62Rw4zWT+jwQ9bXmPWTG9cPQiyI69etyqAmZqFmhbR9cYUPHEo//8d5yxoCFDOm+XWlxdI9k
	upO086WVhobyXTxIB7EJslQ4e69qdWwy/2f5WkRPgae7kKsuhpErZJJEehXw++ITDXHDiNJOywU
	0gC5IBvhrO57NSjsRT4Huhc3J7+6FDwSrz7gDYMzWBuSjR5ZWdc9+LvsH+RJKnDsquicEKRZC3i
	sn8kKZzhFe0d7ua8dYDgQBulyf54C0HnZVMWGP0wwdYkFXB0WveQO7QClsn0km0TSQV4RvA3JBA
	4TRf35BM/EW5GMA==
X-Received: by 2002:a17:90b:2749:b0:3b0:9976:c1c6 with SMTP id 98e67ed59e1d1-3b970319956mr2146771a91.66.1797531442440;
        Thu, 17 Dec 2026 10:17:22 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b958b0cc91sm9255114a91.12.2026.12.17.10.17.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:17:22 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 02/10] ip xfrm: JSON and color output for xfrm_id_info_print
Date: Thu, 17 Dec 2026 10:15:43 -0800
Message-ID: <20261217181719.309782-3-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217181719.309782-1-stephen@networkplumber.org>
References: <20261217181719.309782-1-stephen@networkplumber.org>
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

Convert the SA identity helper (src/dst/proto/spi/reqid/mode) called
by state and tmpl printers. Adds strxf_mode() for the mode string.
SPI emits as a hex string via print_0xhex; show_stats decorations
remain text-only.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 ip/ipxfrm.c | 84 ++++++++++++++++++++++++++++-------------------------
 1 file changed, 45 insertions(+), 39 deletions(-)

diff --git a/ip/ipxfrm.c b/ip/ipxfrm.c
index 4374b673..1c5843bc 100644
--- a/ip/ipxfrm.c
+++ b/ip/ipxfrm.c
@@ -255,59 +255,66 @@ const char *strxf_ptype(__u8 ptype)
 	return str;
 }
 
+static const char *strxf_mode(__u8 mode)
+{
+	static char str[16];
+
+	switch (mode) {
+	case XFRM_MODE_TRANSPORT:
+		return "transport";
+	case XFRM_MODE_TUNNEL:
+		return "tunnel";
+	case XFRM_MODE_ROUTEOPTIMIZATION:
+		return "ro";
+	case XFRM_MODE_IN_TRIGGER:
+		return "in_trigger";
+	case XFRM_MODE_BEET:
+		return "beet";
+	}
+	sprintf(str, "%u", mode);
+	return str;
+}
+
 static void xfrm_id_info_print(xfrm_address_t *saddr, struct xfrm_id *id,
 			__u8 mode, __u32 reqid, __u16 family, int force_spi,
-			FILE *fp, const char *prefix, const char *title)
+			const char *prefix, const char *title)
 {
+	enum color_attr color = ifa_family_color(family);
+
 	if (title)
-		fputs(title, fp);
+		print_string(PRINT_FP, NULL, "%s", title);
 
-	fprintf(fp, "src %s ", rt_addr_n2a(family, sizeof(*saddr), saddr));
-	fprintf(fp, "dst %s", rt_addr_n2a(family, sizeof(id->daddr), &id->daddr));
-	fprintf(fp, "%s", _SL_);
+	print_string(PRINT_FP, NULL, "src ", NULL);
+	print_color_string(PRINT_ANY, color, "src", "%s ",
+			   rt_addr_n2a(family, sizeof(*saddr), saddr));
+	print_string(PRINT_FP, NULL, "dst ", NULL);
+	print_color_string(PRINT_ANY, color, "dst", "%s",
+			   rt_addr_n2a(family, sizeof(id->daddr), &id->daddr));
+	print_nl();
 
 	if (prefix)
-		fputs(prefix, fp);
-	fprintf(fp, "\t");
+		print_string(PRINT_FP, NULL, "%s", prefix);
+	print_string(PRINT_FP, NULL, "\t", NULL);
 
-	fprintf(fp, "proto %s ", strxf_xfrmproto(id->proto));
+	print_string(PRINT_ANY, "proto", "proto %s ",
+		     strxf_xfrmproto(id->proto));
 
 	if (show_stats > 0 || force_spi || id->spi) {
 		__u32 spi = ntohl(id->spi);
 
-		fprintf(fp, "spi 0x%08x", spi);
+		print_0xhex(PRINT_ANY, "spi", "spi 0x%08x", spi);
 		if (show_stats > 0)
-			fprintf(fp, "(%u)", spi);
-		fprintf(fp, " ");
+			print_uint(PRINT_FP, NULL, "(%u)", spi);
+		print_string(PRINT_FP, NULL, " ", NULL);
 	}
 
-	fprintf(fp, "reqid %u", reqid);
+	print_uint(PRINT_ANY, "reqid", "reqid %u", reqid);
 	if (show_stats > 0)
-		fprintf(fp, "(0x%08x)", reqid);
-	fprintf(fp, " ");
+		print_0xhex(PRINT_FP, NULL, "(0x%08x)", reqid);
+	print_string(PRINT_FP, NULL, " ", NULL);
 
-	fprintf(fp, "mode ");
-	switch (mode) {
-	case XFRM_MODE_TRANSPORT:
-		fprintf(fp, "transport");
-		break;
-	case XFRM_MODE_TUNNEL:
-		fprintf(fp, "tunnel");
-		break;
-	case XFRM_MODE_ROUTEOPTIMIZATION:
-		fprintf(fp, "ro");
-		break;
-	case XFRM_MODE_IN_TRIGGER:
-		fprintf(fp, "in_trigger");
-		break;
-	case XFRM_MODE_BEET:
-		fprintf(fp, "beet");
-		break;
-	default:
-		fprintf(fp, "%u", mode);
-		break;
-	}
-	fprintf(fp, "%s", _SL_);
+	print_string(PRINT_ANY, "mode", "mode %s", strxf_mode(mode));
+	print_nl();
 }
 
 static const char *strxf_limit(__u64 limit)
@@ -629,7 +636,7 @@ static void xfrm_tmpl_print(struct xfrm_user_tmpl *tmpls, int len,
 			fputs(prefix, fp);
 
 		xfrm_id_info_print(&tmpl->saddr, &tmpl->id, tmpl->mode,
-				   tmpl->reqid, tmpl->family, 0, fp, prefix, "tmpl ");
+				   tmpl->reqid, tmpl->family, 0, prefix, "tmpl ");
 
 		if (show_stats > 0 || tmpl->optional) {
 			if (prefix)
@@ -1008,8 +1015,7 @@ void xfrm_state_info_print(struct xfrm_usersa_info *xsinfo,
 	int force_spi = xfrm_xfrmproto_is_ipsec(xsinfo->id.proto);
 
 	xfrm_id_info_print(&xsinfo->saddr, &xsinfo->id, xsinfo->mode,
-			   xsinfo->reqid, xsinfo->family, force_spi, fp,
-			   prefix, title);
+			   xsinfo->reqid, xsinfo->family, force_spi, prefix, title);
 
 	if (prefix)
 		strlcat(buf, prefix, sizeof(buf));
-- 
2.53.0

