Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531448;
	b=1d/3OKyDgGugNqXuqPtXYMhFHaSPkw5J6DoK2ecuLxOyYI116Y0it0telaGKeUYu3ytP
	 xkaT587C3CDVWtvyRtvaecxEL+3HN3Hb6BqOsxqfMA0dtTpIwgbzP3XrAbhDA3iILDnAJ
	 hDhC0qg30rZPyfERQHFgQaax82bLKqmZXO56eahN3VmhU6T9y2xucdqQOW9SSpKLF6xy0
	 ml6m5gexXu6/j/4Sy/YB31AFEh/n18bd5NfpzNNJwaZMDLM1XxQJhzKGHANHBoSxLQnKS
	 Bc6pwCNxmqNl9/KjejNfZK3kDHQxiAHSVhQDT2gxlks9XOrCOhUtk0mtjxhqaQzIpwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=faZqxZN7tbAF9febcFur5jqCn/6hJX/rsj+BRweOHNs=;
	b=JjzbNuYaF3SXEfn+jghNTorcMhubFfmdHcG3m4iu95pDVFbdA3plE6nPdp2k4hez8wsq
	 zdVov25xMvJOXhV2ODtG12dz/zIyd07H2ljUxbBx1iaOrb5IaUlRL3m2aAHmXaEAUPAaD
	 rZLvUG1crm/mbqHzH5uXgLuSdUbdySLuToSnQaCh+BkiYCbQTwuDh/4XjO4KcL7P7mYXz
	 8c8MZxpALfU2/QBYgukEx1Qu5HINqEgAM5+lMHcto2cojeL0kkXqLDk0YwKHw5Ps0/PJG
	 BowAREDQTBGQkGwNRuQH/TS5hkTCfbeCPG4pwyhNFczvkj6fFrCu1R75ZbPIlRO9XtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LkEUQ032;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5C6606A323
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED5C6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LkEUQ032
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so469070b3a.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:17:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797531447; x=1798136247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=faZqxZN7tbAF9febcFur5jqCn/6hJX/rsj+BRweOHNs=;
        b=LkEUQ032T7GcjpWq4/CbEwxdu3Au37jsHK99wzG9WL9PcEsg4+f8Zwhb5iFEoomswS
         fgkb0LdbUToEDHVeIYRGQ+ZhJv+UWEZkbPp+FOhQPIOgP6+29iXdecoF4nvi5Kj4Cf9y
         t47rcpZ9antYh0QxdrtuDY05aCZ7GkVDfo+0x11hjm05uKZXoY9xpKCa0xUnS8XyC117
         Jrj1tOEAXbrPAkziGAHKkDSk+dXKxlG10MnxE8xLE4qT/aI0fp/0dcMMTL6I0AT7wAbC
         5seFHTe7u1rHcFPsMYguBl7b0dgknL57jYqbCIxtWcsMYSJHgHlhoME+/xR9VNUMcJfn
         IdgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531447; x=1798136247;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=faZqxZN7tbAF9febcFur5jqCn/6hJX/rsj+BRweOHNs=;
        b=rh3oHWq1s7rvXfnsUTc6+J6Cx/5RQmlciy4uCQ9nKGi/kwxQW9bro2c1Lh9e6hn46v
         3Qpf+QScU4MX+QXpmftD5AqWd7izIp+vE2xywM9FIpqj4K0ZkNnfs+lpqOit7cfGdYzA
         FhDgLdRMe2xQhHnM+On+72GRxiWCY8/o8Zf0RqcE/1PLAtgg1eL/z96iUOTS+CcFKNL3
         G5T4hrYIQxdVc3LyPTkKwsb8VaBp7QYmPkmKzcIRZTfeizM5VaH1EkkNxDgpMw0WTOSQ
         sfxsD7ksqcjWsD6AQbiPRcmI502/aMSLDHQPQlIu4krkag2L9XZF547e/63nvH2ZKlWq
         6R9w==
X-Gm-Message-State: AB4q+uFdJfOtMFfZ1EmddSq11D3u5on62iICzP7kZOuPVX59shNcN6YX
	o5t0Loku+qGLjCoBAnZKSCy85lhwZNugMxF1fKeG6nBCg0BHoADcdfZ9oSj8YvhIcoI/2FAjAP+
	WKaNDuv8=
X-Gm-Gg: AZFdTZfSsmAMOlCejSZH5mzDybu3ERpTxX8CpGKJcS4fZSnW8RsBACBvxe7GcS52NLO
	fUX6w/gmfVbwTTGAVEzeD71bdrg8DAcPPdMg4Ts18kO57n20lJtwGFZiSg2DvI7cIc+9JALC1f0
	rDW0vo2VB8LCRfHwmsGP0UcIDhqHVpVjwn2PmO4zdN+j0W/CU4ZSJL03fbZrBMAduXVZ+OnNE7H
	7/bVfxUqK0PGnKnzPBHG8oiD4AuO4ub+rHKp2d371pmwSDc9yToVl78EQSSO10Em2jYqlg95S/V
	39N1FqRF6VmQJU5/hB0a0+eHgLJ+2Z7XNAhCZe/RtD7W7msnSidG4yeoYGm824ZGhzlAWhx2XUM
	ksynD8T1lQrb5fckT61oEHNtGdDp4a+YtTYTqTOyld3Oq8GHKg7n7MBr8afafHbAp09j6IPPTjg
	vr6YSXzSoGa1Dg9cH/ylYE1BhvfPeniGDDmx2X2G4IAQS8BlqNe8Hqj8Y0yqXcuhP5gv43sWDuf
	II9YGS/8OrsMiWUjQiR6D5zfErnkrJj3baPzoSC/0wIt8zPtv5FaxRcY5dqc24CM+4E0Qmqz0hA
	wOlwpELIwoCBsG+hp0mrIeJzBUzf2AjdPO7k4KZiluE/bCkEaRrcSGdSKzc/yv2LerbRayjg3wF
	OCc9JR30ZiKfyag==
X-Received: by 2002:a17:90b:4a49:b0:3b4:402:b3fa with SMTP id 98e67ed59e1d1-3b9701f98b4mr2204531a91.18.1797531447102;
        Thu, 17 Dec 2026 10:17:27 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b958b0cc91sm9255114a91.12.2026.12.17.10.17.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:17:26 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 05/10] ip xfrm: JSON and color output for remaining leaf helpers
Date: Thu, 17 Dec 2026 10:15:46 -0800
Message-ID: <20261217181719.309782-6-stephen@networkplumber.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Convert xfrm_output_mark_print, xfrm_stats_print, xfrm_lifetime_print,
and xfrm_sec_ctx_print.

Stats and lifetime open their own JSON objects ("stats", "lifetime")
with lifetime nested into "config" and "current" sub-objects, keyed
by the CLI vocabulary (byte-soft, time-use-hard, etc.).

Byte and packet limits go through strxf_limit, so they render as
strings in JSON — "(INF)" or decimal — preserving the kernel's
XFRM_INF sentinel losslessly. Time expires and current byte/packet
counters emit as plain u64 via print_u64.

xfrm_sec_ctx_print now returns early on truncation (the original
printed an error then dereferenced the garbage sctx), and it
strndup's the non-NUL-terminated context payload before emitting.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 ip/ipxfrm.c | 163 ++++++++++++++++++++++++++++++++++------------------
 1 file changed, 106 insertions(+), 57 deletions(-)

diff --git a/ip/ipxfrm.c b/ip/ipxfrm.c
index 9a1fb688..ec27c20a 100644
--- a/ip/ipxfrm.c
+++ b/ip/ipxfrm.c
@@ -343,17 +343,23 @@ static const char *strxf_limit(__u64 limit)
 	return str;
 }
 
-static void xfrm_stats_print(struct xfrm_stats *s, FILE *fp,
-			     const char *prefix)
+static void xfrm_stats_print(struct xfrm_stats *s, const char *prefix)
 {
 	if (prefix)
-		fputs(prefix, fp);
-	fprintf(fp, "stats:%s", _SL_);
+		print_string(PRINT_FP, NULL, "%s", prefix);
+	print_string(PRINT_FP, NULL, "stats:", NULL);
+	print_nl();
 
+	open_json_object("stats");
 	if (prefix)
-		fputs(prefix, fp);
-	fprintf(fp, "  replay-window %u replay %u failed %u%s",
-		s->replay_window, s->replay, s->integrity_failed, _SL_);
+		print_string(PRINT_FP, NULL, "%s", prefix);
+	print_string(PRINT_FP, NULL, "  ", NULL);
+
+	print_uint(PRINT_ANY, "replay-window", "replay-window %u ", s->replay_window);
+	print_uint(PRINT_ANY, "replay", "replay %u ", s->replay);
+	print_uint(PRINT_ANY, "failed", "failed %u", s->integrity_failed);
+	close_json_object();
+	print_nl();
 }
 
 static const char *strxf_time(__u64 time)
@@ -382,59 +388,92 @@ static const char *strxf_time(__u64 time)
 }
 
 static void xfrm_lifetime_print(struct xfrm_lifetime_cfg *cfg,
-			 struct xfrm_lifetime_cur *cur,
-			 FILE *fp, const char *prefix)
+				struct xfrm_lifetime_cur *cur, const char *prefix)
 {
+	if (!cfg && !cur)
+		return;
+
+	open_json_object("lifetime");
+
 	if (cfg) {
 		if (prefix)
-			fputs(prefix, fp);
-		fprintf(fp, "lifetime config:%s", _SL_);
+			print_string(PRINT_FP, NULL, "%s", prefix);
+		print_string(PRINT_FP, NULL, "lifetime config:", NULL);
+		print_nl();
+
+		open_json_object("config");
 
 		if (prefix)
-			fputs(prefix, fp);
-		fprintf(fp, "  limit: soft %s(bytes),",
-			strxf_limit(cfg->soft_byte_limit));
-		fprintf(fp, " hard %s(bytes)%s",
-			strxf_limit(cfg->hard_byte_limit), _SL_);
+			print_string(PRINT_FP, NULL, "%s", prefix);
+		print_string(PRINT_FP, NULL, "  limit: soft ", NULL);
+		print_string(PRINT_ANY, "byte-soft", "%s", strxf_limit(cfg->soft_byte_limit));
+		print_string(PRINT_FP, NULL, "(bytes), hard ", NULL);
+		print_string(PRINT_ANY, "byte-hard", "%s", strxf_limit(cfg->hard_byte_limit));
+		print_string(PRINT_FP, NULL, "(bytes)", NULL);
+		print_nl();
 
 		if (prefix)
-			fputs(prefix, fp);
-		fprintf(fp, "  limit: soft %s(packets),",
-			strxf_limit(cfg->soft_packet_limit));
-		fprintf(fp, " hard %s(packets)%s",
-			strxf_limit(cfg->hard_packet_limit), _SL_);
+			print_string(PRINT_FP, NULL, "%s", prefix);
+		print_string(PRINT_FP, NULL, "  limit: soft ", NULL);
+		print_string(PRINT_ANY, "packet-soft", "%s", strxf_limit(cfg->soft_packet_limit));
+		print_string(PRINT_FP, NULL, "(packets), hard ", NULL);
+		print_string(PRINT_ANY, "packet-hard", "%s", strxf_limit(cfg->hard_packet_limit));
+		print_string(PRINT_FP, NULL, "(packets)", NULL);
+		print_nl();
 
 		if (prefix)
-			fputs(prefix, fp);
-		fprintf(fp, "  expire add: soft %llu(sec), hard %llu(sec)%s",
-			(unsigned long long) cfg->soft_add_expires_seconds,
-			(unsigned long long) cfg->hard_add_expires_seconds,
-			_SL_);
+			print_string(PRINT_FP, NULL, "%s", prefix);
+		print_string(PRINT_FP, NULL, "  expire add: soft ", NULL);
+		print_u64(PRINT_ANY, "time-soft", "%llu",
+			  (unsigned long long)cfg->soft_add_expires_seconds);
+		print_string(PRINT_FP, NULL, "(sec), hard ", NULL);
+		print_u64(PRINT_ANY, "time-hard", "%llu",
+			  (unsigned long long)cfg->hard_add_expires_seconds);
+		print_string(PRINT_FP, NULL, "(sec)", NULL);
+		print_nl();
 
 		if (prefix)
-			fputs(prefix, fp);
-		fprintf(fp, "  expire use: soft %llu(sec), hard %llu(sec)%s",
-			(unsigned long long) cfg->soft_use_expires_seconds,
-			(unsigned long long) cfg->hard_use_expires_seconds,
-			_SL_);
+			print_string(PRINT_FP, NULL, "%s", prefix);
+		print_string(PRINT_FP, NULL, "  expire use: soft ", NULL);
+		print_u64(PRINT_ANY, "time-use-soft", "%llu",
+			  (unsigned long long)cfg->soft_use_expires_seconds);
+		print_string(PRINT_FP, NULL, "(sec), hard ", NULL);
+		print_u64(PRINT_ANY, "time-use-hard", "%llu",
+			  (unsigned long long)cfg->hard_use_expires_seconds);
+		print_string(PRINT_FP, NULL, "(sec)", NULL);
+		print_nl();
+
+		close_json_object();
 	}
 	if (cur) {
 		if (prefix)
-			fputs(prefix, fp);
-		fprintf(fp, "lifetime current:%s", _SL_);
+			print_string(PRINT_FP, NULL, "%s", prefix);
+		print_string(PRINT_FP, NULL, "lifetime current:", NULL);
+		print_nl();
+
+		open_json_object("current");
 
 		if (prefix)
-			fputs(prefix, fp);
-		fprintf(fp, "  %llu(bytes), %llu(packets)%s",
-			(unsigned long long) cur->bytes,
-			(unsigned long long) cur->packets,
-			 _SL_);
+			print_string(PRINT_FP, NULL, "%s", prefix);
+		print_string(PRINT_FP, NULL, "  ", NULL);
+		print_u64(PRINT_ANY, "bytes", "%llu", (unsigned long long)cur->bytes);
+		print_string(PRINT_FP, NULL, "(bytes), ", NULL);
+		print_u64(PRINT_ANY, "packets", "%llu", (unsigned long long)cur->packets);
+		print_string(PRINT_FP, NULL, "(packets)", NULL);
+		print_nl();
 
 		if (prefix)
-			fputs(prefix, fp);
-		fprintf(fp, "  add %s ", strxf_time(cur->add_time));
-		fprintf(fp, "use %s%s", strxf_time(cur->use_time), _SL_);
+			print_string(PRINT_FP, NULL, "%s", prefix);
+		print_string(PRINT_FP, NULL, "  add ", NULL);
+		print_string(PRINT_ANY, "add", "%s", strxf_time(cur->add_time));
+		print_string(PRINT_FP, NULL, " use ", NULL);
+		print_string(PRINT_ANY, "use", "%s", strxf_time(cur->use_time));
+		print_nl();
+
+		close_json_object();
 	}
+
+	close_json_object();
 }
 
 void xfrm_selector_print(struct xfrm_selector *sel, __u16 family,
@@ -688,14 +727,15 @@ static void xfrm_tmpl_print(struct xfrm_user_tmpl *tmpls, int len, const char *p
 	close_json_array(PRINT_JSON, NULL);
 }
 
-static void xfrm_output_mark_print(struct rtattr *tb[], FILE *fp)
+static void xfrm_output_mark_print(struct rtattr *tb[])
 {
 	__u32 output_mark = rta_getattr_u32(tb[XFRMA_OUTPUT_MARK]);
 
-	fprintf(fp, "output-mark 0x%x", output_mark);
+	print_0xhex(PRINT_ANY, "output-mark", "output-mark 0x%x", output_mark);
 	if (tb[XFRMA_SET_MARK_MASK]) {
 		__u32 mask = rta_getattr_u32(tb[XFRMA_SET_MARK_MASK]);
-		fprintf(fp, "/0x%x", mask);
+
+		print_0xhex(PRINT_ANY, "output-mark-mask", "/0x%x", mask);
 	}
 }
 
@@ -742,12 +782,12 @@ void xfrm_xfrma_print(struct rtattr *tb[], __u16 family, FILE *fp,
 		fprintf(fp, "\tmark %#x/%#x ", m->v, m->m);
 
 		if (tb[XFRMA_OUTPUT_MARK])
-			xfrm_output_mark_print(tb, fp);
+			xfrm_output_mark_print(tb);
 		fprintf(fp, "%s", _SL_);
 	} else if (tb[XFRMA_OUTPUT_MARK]) {
 		fprintf(fp, "\t");
 
-		xfrm_output_mark_print(tb, fp);
+		xfrm_output_mark_print(tb);
 		fprintf(fp, "%s", _SL_);
 	}
 
@@ -997,21 +1037,30 @@ static int xfrm_selector_iszero(struct xfrm_selector *s)
 	return (memcmp(&s0, s, sizeof(s0)) == 0);
 }
 
-static void xfrm_sec_ctx_print(FILE *fp, struct rtattr *attr)
+static void xfrm_sec_ctx_print(struct rtattr *attr)
 {
 	struct xfrm_user_sec_ctx *sctx;
-
-	fprintf(fp, "\tsecurity context ");
+	char *ctx;
 
 	sctx = RTA_DATA(attr);
 	if (RTA_PAYLOAD(attr) < sizeof(*sctx) ||
 	    sctx->ctx_len > RTA_PAYLOAD(attr) - sizeof(*sctx)) {
-		fprintf(fp, "(ERROR truncated)");
-		fprintf(fp, "%s", _SL_);
+		fprintf(stderr, "security context (ERROR truncated)\n");
 		return;
 	}
 
-	fprintf(fp, "%.*s %s", sctx->ctx_len, (char *)(sctx + 1), _SL_);
+	/* The sec context payload is not NUL-terminated; copy it to a temp string. */
+	ctx = strndup((char *)(sctx + 1), sctx->ctx_len);
+	if (!ctx) {
+		fprintf(stderr, "xfrm_sec_ctx_print: out of memory\n");
+		return;
+	}
+
+	print_string(PRINT_FP, NULL, "\tsecurity context ", NULL);
+	print_string(PRINT_ANY, "security-context", "%s", ctx);
+	print_nl();
+
+	free(ctx);
 }
 
 void xfrm_state_info_print(struct xfrm_usersa_info *xsinfo,
@@ -1076,12 +1125,12 @@ void xfrm_state_info_print(struct xfrm_usersa_info *xsinfo,
 	}
 
 	if (show_stats > 0) {
-		xfrm_lifetime_print(&xsinfo->lft, &xsinfo->curlft, fp, buf);
-		xfrm_stats_print(&xsinfo->stats, fp, buf);
+		xfrm_lifetime_print(&xsinfo->lft, &xsinfo->curlft, buf);
+		xfrm_stats_print(&xsinfo->stats, buf);
 	}
 
 	if (tb[XFRMA_SEC_CTX])
-		xfrm_sec_ctx_print(fp, tb[XFRMA_SEC_CTX]);
+		xfrm_sec_ctx_print(tb[XFRMA_SEC_CTX]);
 }
 
 void xfrm_policy_info_print(struct xfrm_userpolicy_info *xpinfo,
@@ -1093,7 +1142,7 @@ void xfrm_policy_info_print(struct xfrm_userpolicy_info *xpinfo,
 	xfrm_selector_print(&xpinfo->sel, preferred_family, fp, title);
 
 	if (tb[XFRMA_SEC_CTX])
-		xfrm_sec_ctx_print(fp, tb[XFRMA_SEC_CTX]);
+		xfrm_sec_ctx_print(tb[XFRMA_SEC_CTX]);
 
 	if (prefix)
 		strlcat(buf, prefix, sizeof(buf));
@@ -1169,7 +1218,7 @@ void xfrm_policy_info_print(struct xfrm_userpolicy_info *xpinfo,
 	fprintf(fp, "%s", _SL_);
 
 	if (show_stats > 0)
-		xfrm_lifetime_print(&xpinfo->lft, &xpinfo->curlft, fp, buf);
+		xfrm_lifetime_print(&xpinfo->lft, &xpinfo->curlft, buf);
 
 	xfrm_xfrma_print(tb, xpinfo->sel.family, fp, buf, false, false);
 }
-- 
2.53.0

