Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531449;
	b=dzMEY3R+47hMVyKb41EA81MkHImaHFzWPdbZ0zXqDElUBF3dyS6kU5e1fSucEQz9mm2d
	 nN9VLPGsh4UJ241wT/wyADrpGhDYLzy7ss1EGdBhdGxEbcwWx/Dp/wbziO0QVRWRyVr2b
	 0u2PXNAMuYWpmiU5Dphzw/YE/dpyS2JCZyUajqvRU1oivS6KhVKREN+pAnsW0zRb0DweB
	 DhptruJuxGxTmYsMxhtYhmCzz9UMOQEmcEjh1uLivZCcv7UQPpVzHX06CaR0TcC5ZqexF
	 9AFyztLkYGNIxL35x66CM5ruE9iTVEYYt4fpWOZ8n9h4r7EUkG2i4OIa4TjECLsZcPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pbFdy4s10+Ty9b8uG2fFmldRflHfnWbNY2B2n0oJk/0=;
	b=iNPbbnQEGl6mQJB769XvEdF5ybmrg2qu8BwhjRo9yAPqTrhMjJqaVFEA43ss/F1Xg6u2
	 AOeoiVGgWY33I9V9cf8wuyhmghIJooc4EoZGLkqZWQDJIA2N//xwdQJMMW4F67a3ETaDz
	 kMWp0jboLc19YOcMjiBRzseAYXmrK36qw+3VSf4Nqqyzv8Tq1dkjGMhMYAMrdjqeLJlDU
	 1zJZZIdwpfMIC9AbRwfDwwOIPNwVD/dYZANaj9x74eDEP47QWPfHyIYpZpq3CeoKvuc0x
	 WE/ejnz67R/OvDL8FUQSpcsvQNwcgMHmzhY/fqD5TucJjok34sxkat6IGrVHw3OAdbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Opf0nc4s;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 325B9606A338
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 325B9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Opf0nc4s
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b931543721so672765a91.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:17:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797531448; x=1798136248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pbFdy4s10+Ty9b8uG2fFmldRflHfnWbNY2B2n0oJk/0=;
        b=Opf0nc4sWrjnjX1EJIXOtOqu4wvDV3Lvce521upmeF4sk6/r3yGXyfyYwTd1wunzH+
         FUn9sPMGdl1WJoUPer0PVcC4x7VTUflQaIldkydWIa69cY4ljO1ntl0SWZm3QIE4c0OV
         dyqdTWdptSrc0ISPeuLnDoh4iYCrRJyFs2SAugODEKIJPwbQA4O6TXDd3GVFw7GP2roR
         SUEtDbm0kaCtid5oIX2yuZCgNGHWuzDSepWgrHU6LEGlxJ9Jro+T468PxUsuq9ZZXMha
         dgMywjspt3hZuNhvjcYlnPhrwQYmQvR9pT5f8lY9FuMFE8bsPlx6Q8UE536Va3C9efoj
         E9cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531448; x=1798136248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pbFdy4s10+Ty9b8uG2fFmldRflHfnWbNY2B2n0oJk/0=;
        b=CnsppKw46lo+GyJqJPQbNlyyK+wFhCJvPbWQ2fDyWzitiTqvevm0ZrrV+rsqpk079U
         Krrl8vsLWoh40s1b7Adtu2qUWcIS7zon1Feex8VEfi/Cunb764GRo0e45wTyjOJ4T62I
         0VGVWUSSP8hyXISdASPDMEGE403hoaXLb7wdg+I7UQ3AZD7d8RVug18aqoVQAp93CaQo
         ARUStH1FUXWT//HPLu1qaJ35j3YzpwOVPxj4uC21neUc/F5NqSp5fwakYNjKOqei8Dg1
         vRMDbwR4vVpfzmWn03ozTN/QeJp8ZHpBc+9I6y0Et8pYchOTUSYeaB4g6+M0JyvBVhQP
         4Vrg==
X-Gm-Message-State: AB4q+uEhGH/g81LA5qiiYQ8V/gNm0mxcOqN42qLHuI9XZHU84+8w8etS
	kgyG7gyCA+QC7jTupHQsPtv1+tpBZSWjn5O7VmL3L/P1+x9cEsFT5KTzrM+aOlrWbPpL3aivVMv
	gDGU0ZAQ=
X-Gm-Gg: AZFdTZemy0b4Jk+W5LQy8U9S9rYdqHlAVcPjtwC6PyfRr42/NLFti8wZAwwc9lZ5iZ1
	n6RGMjv8qj6F6Trf+NgNFimJYM1tW+oaQEI96gnwlEaQF0DkRj0DTzRVgD2p0bP3jYtSmxx+LUW
	TYtlT2T7xL2M+6O3BecmM4KL/KtouHJERRCG5b83GKsJC4p3hIUDpfJ1ULS2Bq/ZHh2q4/kG1Si
	5lNUeQ37ObKcEz7apDsyRAy62RdKNf+b9auL1wrSlRaO21plAJ8E9ZJ8c9JXisaXru+2b4EHECa
	gxg3km2X2C+kBOjXRX8YGLk+flrxNDjV5KTYTWZqOQ4JJwo41G5ASjk57VGGH6TIUFbpaDh4F8l
	LZXFD4ug5XBf4Czw8Xkk9DQxt8Qm1G4hGKpjm5TQ1S46Ff6aOLwXWhyLJCKu6UdDwySsF+2mjUK
	vZtN/TTOEKj3jSzaKyuszZzZJeU7We3/Rm/2Slk8RjYtCIZiR0CtXBifqG9ZlH/nRlNCdjF/lce
	OGwMobjR2jn76Mrd324gWjTs+N2BJSQxhaZTpm4z/wymMYC+HakznwO4JPHAnbkK/7Ca9qUtH4R
	mlct5OktHQmKKazQq8RxvMhIQWpHUYJj5kKUheIpQHrs1sRN3IgYvX5EJdQ7ZLzzZYgI4UefFnv
	AvM9SV0RgYRj1Ng==
X-Received: by 2002:a17:90a:e18d:b0:3b8:b825:eaa6 with SMTP id 98e67ed59e1d1-3b96fe688bdmr2076779a91.23.1797531448497;
        Thu, 17 Dec 2026 10:17:28 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b958b0cc91sm9255114a91.12.2026.12.17.10.17.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:17:28 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 07/10] ip xfrm: JSON and color output for state/policy wrappers
Date: Thu, 17 Dec 2026 10:15:48 -0800
Message-ID: <20261217181719.309782-8-stephen@networkplumber.org>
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

Flags emit as JSON arrays via an updated XFRM_FLAG_PRINT macro.
Policy socket scope becomes a "socket" boolean. Under show_stats
the raw bitmap is exposed as "flag-mask". The XFRMA_POLICY_TYPE
block no longer dereferences upt after a failed truncation check.
Record-level new_json_obj/open_json_object wrapping is deferred
to the xfrm_state.c / xfrm_policy.c callers in later patches.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 ip/ipxfrm.c | 147 ++++++++++++++++++++++++++++++++--------------------
 ip/xfrm.h   |   7 ++-
 2 files changed, 96 insertions(+), 58 deletions(-)

diff --git a/ip/ipxfrm.c b/ip/ipxfrm.c
index cc3e8b1c..30f579fe 100644
--- a/ip/ipxfrm.c
+++ b/ip/ipxfrm.c
@@ -1102,41 +1102,53 @@ void xfrm_state_info_print(struct xfrm_usersa_info *xsinfo,
 		strlcat(buf, prefix, sizeof(buf));
 	strlcat(buf, "\t", sizeof(buf));
 
-	fputs(buf, fp);
-	fprintf(fp, "replay-window %u ", xsinfo->replay_window);
+	print_string(PRINT_FP, NULL, "%s", buf);
+	print_uint(PRINT_ANY, "replay-window", "replay-window %u ", xsinfo->replay_window);
 	if (show_stats > 0)
-		fprintf(fp, "seq 0x%08u ", xsinfo->seq);
+		print_uint(PRINT_ANY, "seq", "seq 0x%08u ", xsinfo->seq);
 	if (show_stats > 0 || xsinfo->flags) {
 		__u8 flags = xsinfo->flags;
 
-		fprintf(fp, "flag ");
-		XFRM_FLAG_PRINT(fp, flags, XFRM_STATE_NOECN, "noecn");
-		XFRM_FLAG_PRINT(fp, flags, XFRM_STATE_DECAP_DSCP, "decap-dscp");
-		XFRM_FLAG_PRINT(fp, flags, XFRM_STATE_NOPMTUDISC, "nopmtudisc");
-		XFRM_FLAG_PRINT(fp, flags, XFRM_STATE_WILDRECV, "wildrecv");
-		XFRM_FLAG_PRINT(fp, flags, XFRM_STATE_ICMP, "icmp");
-		XFRM_FLAG_PRINT(fp, flags, XFRM_STATE_AF_UNSPEC, "af-unspec");
-		XFRM_FLAG_PRINT(fp, flags, XFRM_STATE_ALIGN4, "align4");
-		XFRM_FLAG_PRINT(fp, flags, XFRM_STATE_ESN, "esn");
-		if (flags)
-			fprintf(fp, "%x", flags);
+		print_string(PRINT_FP, NULL, "flag ", NULL);
+		open_json_array(PRINT_JSON, "flag");
+		XFRM_FLAG_PRINT(flags, XFRM_STATE_NOECN, "noecn");
+		XFRM_FLAG_PRINT(flags, XFRM_STATE_DECAP_DSCP, "decap-dscp");
+		XFRM_FLAG_PRINT(flags, XFRM_STATE_NOPMTUDISC, "nopmtudisc");
+		XFRM_FLAG_PRINT(flags, XFRM_STATE_WILDRECV, "wildrecv");
+		XFRM_FLAG_PRINT(flags, XFRM_STATE_ICMP, "icmp");
+		XFRM_FLAG_PRINT(flags, XFRM_STATE_AF_UNSPEC, "af-unspec");
+		XFRM_FLAG_PRINT(flags, XFRM_STATE_ALIGN4, "align4");
+		XFRM_FLAG_PRINT(flags, XFRM_STATE_ESN, "esn");
+		if (flags) {
+			char hex[8];
+
+			snprintf(hex, sizeof(hex), "%x", flags);
+			print_string(PRINT_FP, NULL, "%s", hex);
+		}
+		close_json_array(PRINT_JSON, NULL);
 	}
 	if (show_stats > 0 && tb[XFRMA_SA_EXTRA_FLAGS]) {
 		__u32 extra_flags = rta_getattr_u32(tb[XFRMA_SA_EXTRA_FLAGS]);
 
-		fprintf(fp, "extra_flag ");
-		XFRM_FLAG_PRINT(fp, extra_flags,
-				XFRM_SA_XFLAG_DONT_ENCAP_DSCP,
+		print_string(PRINT_FP, NULL, "extra_flag ", NULL);
+		open_json_array(PRINT_JSON, "extra-flag");
+		XFRM_FLAG_PRINT(extra_flags, XFRM_SA_XFLAG_DONT_ENCAP_DSCP,
 				"dont-encap-dscp");
-		XFRM_FLAG_PRINT(fp, extra_flags,
-				XFRM_SA_XFLAG_OSEQ_MAY_WRAP,
+		XFRM_FLAG_PRINT(extra_flags, XFRM_SA_XFLAG_OSEQ_MAY_WRAP,
 				"oseq-may-wrap");
-		if (extra_flags)
-			fprintf(fp, "%x", extra_flags);
+		if (extra_flags) {
+			char hex[16];
+
+			snprintf(hex, sizeof(hex), "%x", extra_flags);
+			print_string(PRINT_FP, NULL, "%s", hex);
+		}
+		close_json_array(PRINT_JSON, NULL);
 	}
-	if (show_stats > 0)
-		fprintf(fp, " (0x%s)", strxf_mask8(xsinfo->flags));
-	fprintf(fp, "%s", _SL_);
+	if (show_stats > 0) {
+		print_string(PRINT_FP, NULL, " (0x%s)", strxf_mask8(xsinfo->flags));
+		print_uint(PRINT_JSON, "flag-mask", NULL, xsinfo->flags);
+	}
+	print_nl();
 
 	xfrm_xfrma_print(tb, xsinfo->family, buf, nokeys, true);
 
@@ -1146,7 +1158,12 @@ void xfrm_state_info_print(struct xfrm_usersa_info *xsinfo,
 		memcpy(sbuf, buf, sizeof(sbuf));
 		strlcat(sbuf, "sel ", sizeof(sbuf));
 
+		/* Nest the selector: it has its own src/dst, which would
+		 * otherwise collide with the SA addresses in the same object.
+		 */
+		open_json_object("sel");
 		xfrm_selector_print(&xsinfo->sel, xsinfo->family, fp, sbuf);
+		close_json_object();
 	}
 
 	if (show_stats > 0) {
@@ -1163,6 +1180,8 @@ void xfrm_policy_info_print(struct xfrm_userpolicy_info *xpinfo,
 			    const char *title)
 {
 	char buf[STRBUF_SIZE] = {};
+	const char *dirstr;
+	char dirbuf[16];
 
 	xfrm_selector_print(&xpinfo->sel, preferred_family, fp, title);
 
@@ -1173,74 +1192,90 @@ void xfrm_policy_info_print(struct xfrm_userpolicy_info *xpinfo,
 		strlcat(buf, prefix, sizeof(buf));
 	strlcat(buf, "\t", sizeof(buf));
 
-	fputs(buf, fp);
+	print_string(PRINT_FP, NULL, "%s", buf);
 	if (xpinfo->dir >= XFRM_POLICY_MAX) {
 		xpinfo->dir -= XFRM_POLICY_MAX;
-		fprintf(fp, "socket ");
-	} else
-		fprintf(fp, "dir ");
+		print_string(PRINT_FP, NULL, "socket ", NULL);
+		print_bool(PRINT_JSON, "socket", NULL, true);
+	} else {
+		print_string(PRINT_FP, NULL, "dir ", NULL);
+	}
 
 	switch (xpinfo->dir) {
 	case XFRM_POLICY_IN:
-		fprintf(fp, "in");
+		dirstr = "in";
 		break;
 	case XFRM_POLICY_OUT:
-		fprintf(fp, "out");
+		dirstr = "out";
 		break;
 	case XFRM_POLICY_FWD:
-		fprintf(fp, "fwd");
+		dirstr = "fwd";
 		break;
 	default:
-		fprintf(fp, "%u", xpinfo->dir);
+		snprintf(dirbuf, sizeof(dirbuf), "%u", xpinfo->dir);
+		dirstr = dirbuf;
 		break;
 	}
-	fprintf(fp, " ");
+	print_string(PRINT_ANY, "dir", "%s ", dirstr);
 
 	switch (xpinfo->action) {
 	case XFRM_POLICY_ALLOW:
 		if (show_stats > 0)
-			fprintf(fp, "action allow ");
+			print_string(PRINT_ANY, "action", "action %s ", "allow");
 		break;
 	case XFRM_POLICY_BLOCK:
-		fprintf(fp, "action block ");
+		print_string(PRINT_ANY, "action", "action %s ", "block");
 		break;
-	default:
-		fprintf(fp, "action %u ", xpinfo->action);
+	default: {
+		char actbuf[16];
+
+		snprintf(actbuf, sizeof(actbuf), "%u", xpinfo->action);
+		print_string(PRINT_ANY, "action", "action %s ", actbuf);
 		break;
 	}
+	}
 
 	if (show_stats)
-		fprintf(fp, "index %u ", xpinfo->index);
-	fprintf(fp, "priority %u ", xpinfo->priority);
+		print_uint(PRINT_ANY, "index", "index %u ", xpinfo->index);
+	print_uint(PRINT_ANY, "priority", "priority %u ", xpinfo->priority);
 
 	if (tb[XFRMA_POLICY_TYPE]) {
 		struct xfrm_userpolicy_type *upt;
 
-		fprintf(fp, "ptype ");
-
-		if (RTA_PAYLOAD(tb[XFRMA_POLICY_TYPE]) < sizeof(*upt))
-			fprintf(fp, "(ERROR truncated)");
-
-		upt = RTA_DATA(tb[XFRMA_POLICY_TYPE]);
-		fprintf(fp, "%s ", strxf_ptype(upt->type));
+		if (RTA_PAYLOAD(tb[XFRMA_POLICY_TYPE]) < sizeof(*upt)) {
+			fprintf(stderr, "(ERROR truncated)\n");
+		} else {
+			upt = RTA_DATA(tb[XFRMA_POLICY_TYPE]);
+			print_string(PRINT_ANY, "ptype", "ptype %s ",
+				     strxf_ptype(upt->type));
+		}
 	}
 
 	if (show_stats > 0)
-		fprintf(fp, "share %s ", strxf_share(xpinfo->share));
+		print_string(PRINT_ANY, "share", "share %s ",
+			     strxf_share(xpinfo->share));
 
 	if (show_stats > 0 || xpinfo->flags) {
 		__u8 flags = xpinfo->flags;
 
-		fprintf(fp, "flag ");
-		XFRM_FLAG_PRINT(fp, flags, XFRM_POLICY_LOCALOK, "localok");
-		XFRM_FLAG_PRINT(fp, flags, XFRM_POLICY_ICMP, "icmp");
-		XFRM_FLAG_PRINT(fp, flags, XFRM_POLICY_CPU_ACQUIRE, "cpu-acquire");
-		if (flags)
-			fprintf(fp, "%x", flags);
+		print_string(PRINT_FP, NULL, "flag ", NULL);
+		open_json_array(PRINT_JSON, "flag");
+		XFRM_FLAG_PRINT(flags, XFRM_POLICY_LOCALOK, "localok");
+		XFRM_FLAG_PRINT(flags, XFRM_POLICY_ICMP, "icmp");
+		XFRM_FLAG_PRINT(flags, XFRM_POLICY_CPU_ACQUIRE, "cpu-acquire");
+		if (flags) {
+			char hex[8];
+
+			snprintf(hex, sizeof(hex), "%x", flags);
+			print_string(PRINT_FP, NULL, "%s", hex);
+		}
+		close_json_array(PRINT_JSON, NULL);
 	}
-	if (show_stats > 0)
-		fprintf(fp, " (0x%s)", strxf_mask8(xpinfo->flags));
-	fprintf(fp, "%s", _SL_);
+	if (show_stats > 0) {
+		print_string(PRINT_FP, NULL, " (0x%s)", strxf_mask8(xpinfo->flags));
+		print_uint(PRINT_JSON, "flag-mask", NULL, xpinfo->flags);
+	}
+	print_nl();
 
 	if (show_stats > 0)
 		xfrm_lifetime_print(&xpinfo->lft, &xpinfo->curlft, buf);
diff --git a/ip/xfrm.h b/ip/xfrm.h
index e6393a52..75d31f7c 100644
--- a/ip/xfrm.h
+++ b/ip/xfrm.h
@@ -38,11 +38,14 @@
 #define XFRMREP_RTA(x)	((struct rtattr*)(((char*)(x)) + NLMSG_ALIGN(sizeof(struct xfrm_user_report))))
 
 #define XFRMSAPD_RTA(x)	((struct rtattr*)(((char*)(x)) + NLMSG_ALIGN(sizeof(__u32))))
-#define XFRM_FLAG_PRINT(fp, flags, f, s) \
+
+#define XFRM_FLAG_PRINT(flags, f, s) \
 	do { \
 		if (flags & f) { \
 			flags &= ~f; \
-			fprintf(fp, s "%s", (flags ? " " : "")); \
+			print_string(PRINT_ANY, NULL, "%s", s); \
+			if (flags) \
+				print_string(PRINT_FP, NULL, " ", NULL); \
 		} \
 	} while(0)
 
-- 
2.53.0

