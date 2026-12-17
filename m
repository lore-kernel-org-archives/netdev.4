Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531449;
	b=yBel/p+5PC8WZ1md+mxHjQIWPnkJKDgmwkiAj60hDMEwuR9HUihShP4A4UDhVsPu6IeX
	 Y9ey/KYuEPcDjgBEHJaC6WQkciojvNFJPv0uDx0lPSFD5F/QccibR35pNxQXg23K2yT3I
	 GWjdtHpoZpR+/1T6U1GHfjQ/RXJKzF3airW9G4BBic6XNTEE0ODexJQPE/IPY80d4MkqM
	 0nfonv4pS6R6Dz2ZlUmQP1lhGwqQlPJdZ1LKXn/p/2U3S4TO3ekqX3hyAj9wI1h8vUzmP
	 rHTqnNsfdwTrG19pG7UwJ2tx878OmrfgEG2BUPhQF29OybJrebKTQRdtYfieIc+moSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GMPeJ9AQcE7lpfmQWsr5q0ZTm5CaSR3tlxNgr5QqDN8=;
	b=iPXc5uiaaxS6rzOSqO7rihQbMmTTwjm/IJlI89u4AtZyvJNaF8gYeLOJy+Ktk9/UcjJe
	 ZilV2OjpO3GlwOuXzy0ExyLfp/fBLRmDNMZF2qrYKIwiJpm0J9wD/fI/ZVqKVDtkhg2MZ
	 UWMuwxbDCRKxl9f38MyEB5aj+NwQMmlDaZUFk32uf7x/Ab+YfUJV3YhqMfxHrBhaHv/jz
	 QZDtx1k9tExIaJlH4TbqdJm3wzgRzoG+Hos/Pt0wBQetp8wQ+7l6QJDvbGjzmECSRngVd
	 5QLTBUGb0IjZ3QtBbo44Q0Y8hnHsJlejoZFH0HZAt+wNpqi/4RatTPCWBZ4S/T4qWyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EJDTqoU2;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A461606A33C
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A461606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EJDTqoU2
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so1040082a91.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:17:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797531449; x=1798136249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GMPeJ9AQcE7lpfmQWsr5q0ZTm5CaSR3tlxNgr5QqDN8=;
        b=EJDTqoU2Cy+1pJ+h5Z/7hB5P91TdPBxx1zxHlkFW5MTRlAcmRjzWwcFIHrIjAjJps/
         +UGLq+dRMprbpB+T5O95H4L8VrRiQsg9eXEUMDdgqlcT95CJuRT8Vq7g2JDsPMgloI7F
         dPtuSihJ/4y6BuDhwbpsu3+Kb+2z3B/D2QoioKSDP4ftlCFcqLy67njD/yQAetXN5D0M
         5oAgPyo73BHxNbEJMvJjXSRErRyyDkHSqK2XUU8BKhDteIltfHr93VvOBaTTFPQR+lOM
         CxQCwg+VC0guVI8LyhQEsXYtGmuBkhIXPbM7tZBevlNef/sx2e9V9MKHJtW4Ky1P0WQg
         OY2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531449; x=1798136249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GMPeJ9AQcE7lpfmQWsr5q0ZTm5CaSR3tlxNgr5QqDN8=;
        b=U/WAEzik1N2ze/w2+moaeVQJlqfh/ozEBW5bG+yXcSm42W4nZqdT7j1lWqH4wJ8FuD
         7KDluCm0nomdPlDzaWHjZ5CceKQdfMYP9vBX09M/OjaS1RYcJw7mPBoGXDxzaS4aAAZK
         EN0fop7rvi53sxeCUVTNoK4AW8Lq7Dh5Noss8iW2iCmQecz8Jgr4D0ZyyMNYHedj4tMU
         krHPm9Dx0xOZT/2O7kWp6r5ZyVzM95vp4S/L3DYHjCDUfoq9hcQc7pxmeWTT1R/Mhkan
         CZY0izwLX68yLFgYQXCNIIabXlZ5PCGrVsCIFhS5HUsIBjtGLVG7KOuW+AZEwLopMQd9
         BSmQ==
X-Gm-Message-State: AB4q+uG+V9AP12+IprDRMsh+gQCeJbr9vyp/6ETUdQvSZS2q20CzI0jE
	Y4tdWU7DELqHKgVNGZ8I1Ig5iQ6BaZYUWgv6YNT/AoZfh7sRUe4cGreQShw5USgO8/WQGcd3apV
	BrLyo
X-Gm-Gg: AZFdTZeM/X03uqmexVxOki/BUcRbGMHm0K3JUpaMVA/P5WJ4sSO6i9HRzy0Ku82K+tS
	9VNbtRoVRa16NuL0H9O7imUErKXMWYfs/J9kBUIQF4Cm3iKmJCVB6mIULo4HXQNRpOwcnv3H7AB
	K2CeNSoBRBQTD3tqGeWKYUujOMrzWwJ3cS6FNPLoYBBQwPsdKrGpItji7BHfyIOS7Ae4HgrSP5N
	iLd72CDteWD922nqTK7oHO13xEScX8uKnMWA0mf6BFhwLXxL8SUdYV2T9VsWIYob2xZZPw48z1d
	PkEOV2zmvZyHUd0k77O23jemBDX4I4AzW/QxohPFDsobGw/ZaN3gLx7dqjhy77syiGWoHtVtw/7
	L1ztv6fN8JmFl1sve+JAGSb0ezOaU3lUTiC8b8W6BUirKdOdLygt9tVa4SLRpmEbqa5flK81oYC
	hrfTt1YRg+1n5LRdWd3hb88PXYwe7/XCkB6FmavEF29u5Px+TNz4xqgS+ing28wHA54izxD/wAl
	Sm68sXQo5F7hV6za86DklI733eJlA4fKbxEye2Sdz2rEliLzXUshS9tthAN59mBiXj0gEfmEdON
	mRtt9H7A1X7Jia42Ptk298eNj1ydNztl7/HlHPFwj4kuxNmgIAWr8EM7MfSC/wL736faD4XQLBP
	kJLxJfME18j7qpw==
X-Received: by 2002:a17:90b:4d09:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b96f55b2a7mr2228240a91.5.1797531444869;
        Thu, 17 Dec 2026 10:17:24 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b958b0cc91sm9255114a91.12.2026.12.17.10.17.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:17:24 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 04/10] ip xfrm: JSON and color output for xfrm_tmpl_print
Date: Thu, 17 Dec 2026 10:15:45 -0800
Message-ID: <20261217181719.309782-5-stephen@networkplumber.org>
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

Convert the tmpl code to support JSON.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 ip/ipxfrm.c | 86 +++++++++++++++++++++++++++++------------------------
 1 file changed, 47 insertions(+), 39 deletions(-)

diff --git a/ip/ipxfrm.c b/ip/ipxfrm.c
index 90dd20f4..9a1fb688 100644
--- a/ip/ipxfrm.c
+++ b/ip/ipxfrm.c
@@ -275,6 +275,20 @@ static const char *strxf_mode(__u8 mode)
 	return str;
 }
 
+static const char *strxf_level(__u8 optional)
+{
+	static char str[16];
+
+	switch (optional) {
+	case 0:
+		return "required";
+	case 1:
+		return "use";
+	}
+	snprintf(str, sizeof(str), "%u", optional);
+	return str;
+}
+
 static void xfrm_id_info_print(xfrm_address_t *saddr, struct xfrm_id *id,
 			__u8 mode, __u32 reqid, __u16 family, int force_spi,
 			const char *prefix, const char *title)
@@ -614,69 +628,64 @@ truncated:
 		strxf_algotype(XFRMA_ALG_AUTH_TRUNC));
 }
 
-static void xfrm_tmpl_print(struct xfrm_user_tmpl *tmpls, int len,
-			    FILE *fp, const char *prefix)
+static void xfrm_tmpl_print(struct xfrm_user_tmpl *tmpls, int len, const char *prefix)
 {
 	int ntmpls = len / sizeof(struct xfrm_user_tmpl);
 	int i;
 
 	if (ntmpls <= 0) {
-		if (prefix)
-			fputs(prefix, fp);
-		fprintf(fp, "(ERROR \"tmpl\" truncated)");
-		fprintf(fp, "%s", _SL_);
+		fprintf(stderr, "(ERROR \"tmpl\" truncated)\n");
 		return;
 	}
 
+	open_json_array(PRINT_JSON, "tmpl");
 	for (i = 0; i < ntmpls; i++) {
 		struct xfrm_user_tmpl *tmpl = &tmpls[i];
 
 		if (prefix)
-			fputs(prefix, fp);
+			print_string(PRINT_FP, NULL, "%s", prefix);
 
-		xfrm_id_info_print(&tmpl->saddr, &tmpl->id, tmpl->mode,
-				   tmpl->reqid, tmpl->family, 0, prefix, "tmpl ");
+		open_json_object(NULL);
+		xfrm_id_info_print(&tmpl->saddr, &tmpl->id, tmpl->mode, tmpl->reqid,
+				   tmpl->family, 0, prefix, "tmpl ");
 
 		if (show_stats > 0 || tmpl->optional) {
 			if (prefix)
-				fputs(prefix, fp);
-			fprintf(fp, "\t");
-			switch (tmpl->optional) {
-			case 0:
-				if (show_stats > 0)
-					fprintf(fp, "level required ");
-				break;
-			case 1:
-				fprintf(fp, "level use ");
-				break;
-			default:
-				fprintf(fp, "level %u ", tmpl->optional);
-				break;
-			}
+				print_string(PRINT_FP, NULL, "%s", prefix);
+			print_string(PRINT_FP, NULL, "\t", NULL);
+
+			print_string(PRINT_ANY, "level", "level %s ", strxf_level(tmpl->optional));
 
 			if (show_stats > 0)
-				fprintf(fp, "share %s ", strxf_share(tmpl->share));
+				print_string(PRINT_ANY, "share", "share %s ", strxf_share(tmpl->share));
 
-			fprintf(fp, "%s", _SL_);
+			print_nl();
 		}
 
 		if (show_stats > 0) {
+			char key[64];
+
 			if (prefix)
-				fputs(prefix, fp);
-			fprintf(fp, "\t");
-			fprintf(fp, "%s-mask %s ",
-				strxf_algotype(XFRMA_ALG_CRYPT),
-				strxf_mask32(tmpl->ealgos));
-			fprintf(fp, "%s-mask %s ",
-				strxf_algotype(XFRMA_ALG_AUTH),
-				strxf_mask32(tmpl->aalgos));
-			fprintf(fp, "%s-mask %s",
-				strxf_algotype(XFRMA_ALG_COMP),
-				strxf_mask32(tmpl->calgos));
+				print_string(PRINT_FP, NULL, "%s", prefix);
+			print_string(PRINT_FP, NULL, "\t", NULL);
 
-			fprintf(fp, "%s", _SL_);
+			snprintf(key, sizeof(key), "%s-mask", strxf_algotype(XFRMA_ALG_CRYPT));
+			print_string(PRINT_FP, NULL, "%s ", key);
+			print_string(PRINT_ANY, key, "%s ", strxf_mask32(tmpl->ealgos));
+
+			snprintf(key, sizeof(key), "%s-mask", strxf_algotype(XFRMA_ALG_AUTH));
+			print_string(PRINT_FP, NULL, "%s ", key);
+			print_string(PRINT_ANY, key, "%s ", strxf_mask32(tmpl->aalgos));
+
+			snprintf(key, sizeof(key), "%s-mask", strxf_algotype(XFRMA_ALG_COMP));
+			print_string(PRINT_FP, NULL, "%s ", key);
+			print_string(PRINT_ANY, key, "%s", strxf_mask32(tmpl->calgos));
+
+			print_nl();
 		}
+		close_json_object();
 	}
+	close_json_array(PRINT_JSON, NULL);
 }
 
 static void xfrm_output_mark_print(struct rtattr *tb[], FILE *fp)
@@ -817,8 +826,7 @@ void xfrm_xfrma_print(struct rtattr *tb[], __u16 family, FILE *fp,
 	if (tb[XFRMA_TMPL]) {
 		struct rtattr *rta = tb[XFRMA_TMPL];
 
-		xfrm_tmpl_print(RTA_DATA(rta),
-				RTA_PAYLOAD(rta), fp, prefix);
+		xfrm_tmpl_print(RTA_DATA(rta), RTA_PAYLOAD(rta), prefix);
 	}
 
 	if (tb[XFRMA_COADDR]) {
-- 
2.53.0

