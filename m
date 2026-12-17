Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531449;
	b=GOqEDfXAxZ83mwLs78fA4ONIHWoTjD8HUESfaVIp+D4YgO+AiczpXNYCam/CH5MkXDtp
	 RcztpMnHlTti/aW5p8SbxUNQJbkUGzai9Izbld0bXRsDdzD8r7QYzEYjSrQEe/xli12uz
	 /QNL4qGGGEmvV8O4AwWfyMqQfATaMkA3QPHuXQJ+iKKxNW0U8GjgAgJ8eaGBwtUbacDbv
	 i/s87SGGqZdy/K+95LIVkHVajjZ5r6cTL2XJu5pqaMkoPEVD/d8bqhweVkp4cxdUfQ5QJ
	 pjvBmgBpHinn2OJgJmRSlqphxtFm34iuRA2Z7WhievbMafcVDrp0t7upA8iaGEw0ONQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eY+38T1CgelqAplQkYkfM6TfWkKUHgZYt/87L2Nrr7s=;
	b=iyBz4QsWQBQ6C8Yg/p01t3JZQXmdfYu1cNJWYbOr3TBRleSufisaJ+UMBkXDR32HbK8k
	 E4isvn2yGcwWuPZv0VzdGWalK3KgpwQPHZ4Ks6qxh7hjSzKhE/GbZbt6V0aZIjVINprLl
	 8kQUP9+mxK8O7ahC0X6Ivp6a3wEHISRgIcnHL2OMmpQMkQB7FpEEd1/wlMGdhpZkkmTvX
	 4AQkuvx3S4d0c2kYDGCkUR5bRqQJc5ekHiyznogzY4CoeHS1jpf2szYZX5Mh8gXLJSkXa
	 JuNXg8rXbG60yA8IoH2XaHjZ8mLurdoKJ1iqhmAoeKVEmRWJbGR+5qWObX0jxLQgIEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Mrdz92bl;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9892F606A32F
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9892F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Mrdz92bl
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso509436a91.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797531448; x=1798136248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eY+38T1CgelqAplQkYkfM6TfWkKUHgZYt/87L2Nrr7s=;
        b=Mrdz92blG7PhIBS0xc7yRL8IaDDAyQ2EWiczdcU7l0xuZ8ktg9ltIXmezE8VP8Gdl9
         EPNvLi+R9+HzlA92wtwL9v6NNnbyPtjZ2cCeHTiInQsmV0I5yoxidq91+9jRbH1irECj
         SF0+28r63tDn8BIR9llUYmoVb6eEr0PcPh3q6DXFPUJVJZfUrHWeD86wjd8kwQ+Lvtt6
         vBMNMMn2Kn19BrGsfLSaxyPh+0NFhwtIFhlrncWiJUIvf4cKsVtNIcwgzmP13OnN40/U
         EC8IzEctktyRLFUpK/vG5SGtfOHbEitLmYOk7OOcPpoxfsan7L5oReFFdJw8oFqZIfnS
         gVMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531448; x=1798136248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eY+38T1CgelqAplQkYkfM6TfWkKUHgZYt/87L2Nrr7s=;
        b=LsOnQBNAZJpNUPTIksbBAMq5DyoiMkM/wqSO2bKtEdmIWVM3eXqQC7nXKQYd+BcYMT
         b7pVR9twWGM5nOGhOIWpFCqEtqefCZxQlJV7kX9ZO6G36Fwj9YEFnkKQbDC8YWecus/y
         Pry4vRLosH774gwBH/Fs8QExEb+Mip8zZFuscASLuqAKMu9edKf5+UzZ18j3UZ6La/xX
         xIxzPXtkEWQOnVMVRGqpl20ARzehU/FSv9AoO4P5XLtn6RxjeC+8vh9HPCWHgh7HgHqV
         Wj8LijB/iKXvc92yJLX9FFk92Z6PmRmM3lgTKGUf/oqTfTuUOR9JwbHSa1zeEI9xdJbR
         RkVw==
X-Gm-Message-State: AB4q+uEgkBsshBXiWmwRNRXOJldwGIWQ07jCJ5drIkHkB12eOBikZuL6
	pPpx1zpsIZALLIU+HZ6MEN4tjl2BNiNFUaGPe+Ak2c1nc/+2ku2ZdTjr4zLMjQSy6ppZBrTEL/z
	XhMLk
X-Gm-Gg: AZFdTZdT0sZBjLPzOgAG7E/BeTeJnM5fvrqr7HY/rnhPXurnhyuIVhFVhuPA06LpsdV
	/rVc2YcTptzoY6C3IzOVq9icuq6TyEpJS2X9Yqd/98es404m//+A7IFHWladgBa/oeRgeNsKTq0
	jMvJmxXlASRxJF0JmnMJoE/wV3Sr9acY8A4mLID1u/suwXMj/O+2PB1GF1PFpFwtVlZQsDthkDp
	BmLSc0Zw8DkQVHQXeiE4LKeB52yM/zE1yZy97ofTVcJ9CVI6ewmiV0e7e+krBAETDmpudJsi+4/
	bzAkG+YbKaDJG4sTXyRjSx2BRhjuh9lztuzqbPOJPHMaa6z9unG2zIxuDbrSNjM8CO5/ayDI9gP
	3ctMPq8jhH4M7WAG/r1KVKnvS9YCGlxr9PtC2wUynhFcpCTQYB0v2fQE5oJLToyxbov/XB1pCq7
	90BqnB2hGUaaIE6WGaCgVmmN3DHfHSubrvRPIJWdNULL7m6QoPhyDR2tReps0jL6e3B/LKapeoj
	NzauImNkJHF52rv6L1aS/Fe+jKqMY5G2hJyoiYSXAoUlE0ij5XAUsf/ySjKi9IJop/tM3dAJqBY
	A+XkOzzd0ydKfODH/y52EN3gbc3meWx9CIXNIQQrLZHkVTtUkC3TCfzjloSrxW1QPIlXdAkwPCm
	N14L0uGx+vaI83w==
X-Received: by 2002:a17:90a:e18e:b0:3b3:c45e:c715 with SMTP id 98e67ed59e1d1-3b9701d50bemr1856501a91.50.1797531447804;
        Thu, 17 Dec 2026 10:17:27 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b958b0cc91sm9255114a91.12.2026.12.17.10.17.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:17:27 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 06/10] ip xfrm: JSON and color output for xfrm_xfrma_print
Date: Thu, 17 Dec 2026 10:15:47 -0800
Message-ID: <20261217181719.309782-7-stephen@networkplumber.org>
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

Convert the xfrma dispatcher (mark, encap, coa, lastused,
replay-val, replay-esn, offload, if_id, tfcpad, sa_dir,
pcpu-num).

Encap, crypto offload, anti-replay context, and anti-replay ESN
context open nested JSON objects. The ESN bitmap becomes a JSON
array of hex words (matching the reverse-word order already used
by the text output). Mark splits into "mark" and "mark-mask" hex
strings, matching the output-mark / output-mark-mask pattern from
the previous patch.

Truncation checks are hoisted before any header is emitted; this
avoids leaving a dangling "coa " / "encap " / etc. on stdout when
the error is routed to stderr, and avoids leaking a half-opened
JSON object.

The SA_DIR block renames its local from "dir" to "sadir" to avoid
shadowing the "dir" parameter.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 ip/ipxfrm.c | 239 +++++++++++++++++++++++++++++-----------------------
 ip/xfrm.h   |   2 +-
 2 files changed, 133 insertions(+), 108 deletions(-)

diff --git a/ip/ipxfrm.c b/ip/ipxfrm.c
index ec27c20a..cc3e8b1c 100644
--- a/ip/ipxfrm.c
+++ b/ip/ipxfrm.c
@@ -772,23 +772,25 @@ done:
 	return 0;
 }
 
-void xfrm_xfrma_print(struct rtattr *tb[], __u16 family, FILE *fp,
+void xfrm_xfrma_print(struct rtattr *tb[], __u16 family,
 		      const char *prefix, bool nokeys, bool dir)
 {
 	if (tb[XFRMA_MARK]) {
 		struct rtattr *rta = tb[XFRMA_MARK];
 		struct xfrm_mark *m = RTA_DATA(rta);
 
-		fprintf(fp, "\tmark %#x/%#x ", m->v, m->m);
+		print_string(PRINT_FP, NULL, "\t", NULL);
+		print_0xhex(PRINT_ANY, "mark", "mark %#x", m->v);
+		print_0xhex(PRINT_ANY, "mark-mask", "/%#x ", m->m);
 
 		if (tb[XFRMA_OUTPUT_MARK])
 			xfrm_output_mark_print(tb);
-		fprintf(fp, "%s", _SL_);
+		print_nl();
 	} else if (tb[XFRMA_OUTPUT_MARK]) {
-		fprintf(fp, "\t");
+		print_string(PRINT_FP, NULL, "\t", NULL);
 
 		xfrm_output_mark_print(tb);
-		fprintf(fp, "%s", _SL_);
+		print_nl();
 	}
 
 	if (tb[XFRMA_ALG_AUTH] && !tb[XFRMA_ALG_AUTH_TRUNC]) {
@@ -828,39 +830,44 @@ void xfrm_xfrma_print(struct rtattr *tb[], __u16 family, FILE *fp,
 
 	if (tb[XFRMA_ENCAP]) {
 		struct xfrm_encap_tmpl *e;
-
-		if (prefix)
-			fputs(prefix, fp);
-		fprintf(fp, "encap ");
+		const char *typestr;
+		char tbuf[16];
 
 		if (RTA_PAYLOAD(tb[XFRMA_ENCAP]) < sizeof(*e)) {
-			fprintf(fp, "(ERROR truncated)");
-			fprintf(fp, "%s", _SL_);
+			fprintf(stderr, "(ERROR truncated)\n");
 			return;
 		}
 		e = RTA_DATA(tb[XFRMA_ENCAP]);
 
-		fprintf(fp, "type ");
 		switch (e->encap_type) {
 		case UDP_ENCAP_ESPINUDP_NON_IKE:
-			fprintf(fp, "espinudp-nonike ");
+			typestr = "espinudp-nonike";
 			break;
 		case UDP_ENCAP_ESPINUDP:
-			fprintf(fp, "espinudp ");
+			typestr = "espinudp";
 			break;
 		case TCP_ENCAP_ESPINTCP:
-			fprintf(fp, "espintcp ");
+			typestr = "espintcp";
 			break;
 		default:
-			fprintf(fp, "%u ", e->encap_type);
+			snprintf(tbuf, sizeof(tbuf), "%u", e->encap_type);
+			typestr = tbuf;
 			break;
 		}
-		fprintf(fp, "sport %u ", ntohs(e->encap_sport));
-		fprintf(fp, "dport %u ", ntohs(e->encap_dport));
 
-		fprintf(fp, "addr %s",
-			rt_addr_n2a(family, sizeof(e->encap_oa), &e->encap_oa));
-		fprintf(fp, "%s", _SL_);
+		if (prefix)
+			print_string(PRINT_FP, NULL, "%s", prefix);
+		print_string(PRINT_FP, NULL, "encap ", NULL);
+
+		open_json_object("encap");
+		print_string(PRINT_ANY, "type", "type %s ", typestr);
+		print_uint(PRINT_ANY, "sport", "sport %u ", ntohs(e->encap_sport));
+		print_uint(PRINT_ANY, "dport", "dport %u ", ntohs(e->encap_dport));
+		print_string(PRINT_FP, NULL, "addr ", NULL);
+		print_color_string(PRINT_ANY, ifa_family_color(family), "addr", "%s",
+				   rt_addr_n2a(family, sizeof(e->encap_oa), &e->encap_oa));
+		close_json_object();
+		print_nl();
 	}
 
 	if (tb[XFRMA_TMPL]) {
@@ -872,161 +879,179 @@ void xfrm_xfrma_print(struct rtattr *tb[], __u16 family, FILE *fp,
 	if (tb[XFRMA_COADDR]) {
 		const xfrm_address_t *coa;
 
-		if (prefix)
-			fputs(prefix, fp);
-		fprintf(fp, "coa ");
-
-		coa = RTA_DATA(tb[XFRMA_COADDR]);
 		if (RTA_PAYLOAD(tb[XFRMA_COADDR]) < sizeof(*coa)) {
-			fprintf(fp, "(ERROR truncated)");
-			fprintf(fp, "%s", _SL_);
+			fprintf(stderr, "(ERROR truncated)\n");
 			return;
 		}
+		coa = RTA_DATA(tb[XFRMA_COADDR]);
 
-		fprintf(fp, "%s",
-			rt_addr_n2a(family, sizeof(*coa), coa));
-		fprintf(fp, "%s", _SL_);
+		if (prefix)
+			print_string(PRINT_FP, NULL, "%s", prefix);
+		print_string(PRINT_FP, NULL, "coa ", NULL);
+		print_color_string(PRINT_ANY, ifa_family_color(family), "coa", "%s",
+				   rt_addr_n2a(family, sizeof(*coa), coa));
+		print_nl();
 	}
 
 	if (tb[XFRMA_LASTUSED]) {
 		__u64 lastused;
 
-		if (prefix)
-			fputs(prefix, fp);
-		fprintf(fp, "lastused ");
-
 		if (RTA_PAYLOAD(tb[XFRMA_LASTUSED]) < sizeof(lastused)) {
-			fprintf(fp, "(ERROR truncated)");
-			fprintf(fp, "%s", _SL_);
+			fprintf(stderr, "(ERROR truncated)\n");
 			return;
 		}
-
 		lastused = rta_getattr_u64(tb[XFRMA_LASTUSED]);
 
-		fprintf(fp, "%s", strxf_time(lastused));
-		fprintf(fp, "%s", _SL_);
+		if (prefix)
+			print_string(PRINT_FP, NULL, "%s", prefix);
+		print_string(PRINT_FP, NULL, "lastused ", NULL);
+		print_string(PRINT_ANY, "lastused", "%s", strxf_time(lastused));
+		print_nl();
 	}
 
 	if (tb[XFRMA_REPLAY_VAL]) {
 		struct xfrm_replay_state *replay;
 
-		if (prefix)
-			fputs(prefix, fp);
-		fprintf(fp, "anti-replay context: ");
-
 		if (RTA_PAYLOAD(tb[XFRMA_REPLAY_VAL]) < sizeof(*replay)) {
-			fprintf(fp, "(ERROR truncated)");
-			fprintf(fp, "%s", _SL_);
+			fprintf(stderr, "(ERROR truncated)\n");
 			return;
 		}
-
 		replay = RTA_DATA(tb[XFRMA_REPLAY_VAL]);
-		fprintf(fp, "seq 0x%x, oseq 0x%x, bitmap 0x%08x",
-			replay->seq, replay->oseq, replay->bitmap);
-		fprintf(fp, "%s", _SL_);
+
+		if (prefix)
+			print_string(PRINT_FP, NULL, "%s", prefix);
+		print_string(PRINT_FP, NULL, "anti-replay context: ", NULL);
+
+		open_json_object("anti-replay-context");
+		print_0xhex(PRINT_ANY, "seq", "seq 0x%x", replay->seq);
+		print_0xhex(PRINT_ANY, "oseq", ", oseq 0x%x", replay->oseq);
+		print_0xhex(PRINT_ANY, "bitmap", ", bitmap 0x%08x", replay->bitmap);
+		close_json_object();
+		print_nl();
 	}
 
 	if (tb[XFRMA_REPLAY_ESN_VAL]) {
 		struct xfrm_replay_state_esn *replay;
 		unsigned int i, j;
 
-		if (prefix)
-			fputs(prefix, fp);
-		fprintf(fp, "anti-replay esn context:");
-
 		if (RTA_PAYLOAD(tb[XFRMA_REPLAY_ESN_VAL]) < sizeof(*replay)) {
-			fprintf(fp, "(ERROR truncated)");
-			fprintf(fp, "%s", _SL_);
+			fprintf(stderr, "(ERROR truncated)\n");
 			return;
 		}
-
 		replay = RTA_DATA(tb[XFRMA_REPLAY_ESN_VAL]);
 		if (replay->bmp_len >
 		    (RTA_PAYLOAD(tb[XFRMA_REPLAY_ESN_VAL]) -
 		     sizeof(*replay)) / 4) {
-			fprintf(fp, "(ERROR truncated)");
-			fprintf(fp, "%s", _SL_);
+			fprintf(stderr, "(ERROR truncated)\n");
 			return;
 		}
-		fprintf(fp, "%s", _SL_);
+
+		if (prefix)
+			print_string(PRINT_FP, NULL, "%s", prefix);
+		print_string(PRINT_FP, NULL, "anti-replay esn context:", NULL);
+		print_nl();
+
+		open_json_object("anti-replay-esn-context");
+
 		if (prefix)
-			fputs(prefix, fp);
-		fprintf(fp, " seq-hi 0x%x, seq 0x%x, oseq-hi 0x%0x, oseq 0x%0x",
-			replay->seq_hi, replay->seq, replay->oseq_hi,
-			replay->oseq);
-		fprintf(fp, "%s", _SL_);
+			print_string(PRINT_FP, NULL, "%s", prefix);
+		print_string(PRINT_FP, NULL, " ", NULL);
+		print_0xhex(PRINT_ANY, "seq-hi", "seq-hi 0x%x", replay->seq_hi);
+		print_0xhex(PRINT_ANY, "seq", ", seq 0x%x", replay->seq);
+		print_0xhex(PRINT_ANY, "oseq-hi", ", oseq-hi 0x%0x", replay->oseq_hi);
+		print_0xhex(PRINT_ANY, "oseq", ", oseq 0x%0x", replay->oseq);
+		print_nl();
+
 		if (prefix)
-			fputs(prefix, fp);
-		fprintf(fp, " replay_window %u, bitmap-length %u",
-			replay->replay_window, replay->bmp_len);
+			print_string(PRINT_FP, NULL, "%s", prefix);
+		print_string(PRINT_FP, NULL, " ", NULL);
+		print_uint(PRINT_ANY, "replay-window", "replay_window %u", replay->replay_window);
+		print_uint(PRINT_ANY, "bitmap-length", ", bitmap-length %u", replay->bmp_len);
+
+		open_json_array(PRINT_JSON, "bitmap");
 		for (i = replay->bmp_len, j = 0; i; i--) {
 			if (j++ % 8 == 0) {
-				fprintf(fp, "%s", _SL_);
+				print_nl();
 				if (prefix)
-					fputs(prefix, fp);
-				fprintf(fp, " ");
+					print_string(PRINT_FP, NULL, "%s", prefix);
+				print_string(PRINT_FP, NULL, " ", NULL);
 			}
-			fprintf(fp, "%08x ", replay->bmp[i - 1]);
+			print_0xhex(PRINT_ANY, NULL, "%08x ", replay->bmp[i - 1]);
 		}
-		fprintf(fp, "%s", _SL_);
+		close_json_array(PRINT_JSON, NULL);
+		print_nl();
+
+		close_json_object();
 	}
 	if (tb[XFRMA_OFFLOAD_DEV]) {
 		struct xfrm_user_offload *xuo;
 
-		if (prefix)
-			fputs(prefix, fp);
-		fprintf(fp, "crypto offload parameters: ");
-
 		if (RTA_PAYLOAD(tb[XFRMA_OFFLOAD_DEV]) < sizeof(*xuo)) {
-			fprintf(fp, "(ERROR truncated)");
-			fprintf(fp, "%s", _SL_);
+			fprintf(stderr, "(ERROR truncated)\n");
 			return;
 		}
+		xuo = RTA_DATA(tb[XFRMA_OFFLOAD_DEV]);
 
-		xuo = (struct xfrm_user_offload *)
-			RTA_DATA(tb[XFRMA_OFFLOAD_DEV]);
-		fprintf(fp, "dev %s ",
-			ll_index_to_name(xuo->ifindex));
+		if (prefix)
+			print_string(PRINT_FP, NULL, "%s", prefix);
+		print_string(PRINT_FP, NULL, "crypto offload parameters: ", NULL);
+
+		open_json_object("crypto-offload");
+		print_string(PRINT_FP, NULL, "dev ", NULL);
+		print_color_string(PRINT_ANY, COLOR_IFNAME, "dev", "%s ",
+				   ll_index_to_name(xuo->ifindex));
 		if (dir)
-			fprintf(fp, "dir %s ",
-			(xuo->flags & XFRM_OFFLOAD_INBOUND) ? "in" : "out");
-		fprintf(fp, "mode %s",
-			(xuo->flags & XFRM_OFFLOAD_PACKET) ? "packet" : "crypto");
-		fprintf(fp, "%s", _SL_);
+			print_string(PRINT_ANY, "dir", "dir %s ",
+				     (xuo->flags & XFRM_OFFLOAD_INBOUND) ? "in" : "out");
+		print_string(PRINT_ANY, "mode", "mode %s",
+			     (xuo->flags & XFRM_OFFLOAD_PACKET) ? "packet" : "crypto");
+		close_json_object();
+		print_nl();
 	}
 	if (tb[XFRMA_IF_ID]) {
 		__u32 if_id = rta_getattr_u32(tb[XFRMA_IF_ID]);
 
 		if (prefix)
-			fputs(prefix, fp);
-		fprintf(fp, "if_id %#x", if_id);
-		fprintf(fp, "%s", _SL_);
+			print_string(PRINT_FP, NULL, "%s", prefix);
+		print_0xhex(PRINT_ANY, "if_id", "if_id %#x", if_id);
+		print_nl();
 	}
 	if (tb[XFRMA_TFCPAD]) {
 		__u32 tfcpad = rta_getattr_u32(tb[XFRMA_TFCPAD]);
 
 		if (prefix)
-			fputs(prefix, fp);
-		fprintf(fp, "tfcpad %u", tfcpad);
-		fprintf(fp, "%s", _SL_);
+			print_string(PRINT_FP, NULL, "%s", prefix);
+		print_uint(PRINT_ANY, "tfcpad", "tfcpad %u", tfcpad);
+		print_nl();
 	}
 	if (tb[XFRMA_SA_DIR]) {
-		__u8 sa_dir = rta_getattr_u8(tb[XFRMA_SA_DIR]);
+		__u8 sadir = rta_getattr_u8(tb[XFRMA_SA_DIR]);
+		const char *s;
+		char buf[32];
 
-		fprintf(fp, "\tdir ");
-		if (sa_dir == XFRM_SA_DIR_IN)
-			fprintf(fp, "in");
-		else if (sa_dir == XFRM_SA_DIR_OUT)
-			fprintf(fp, "out");
-		else
-			fprintf(fp, "other (%d)", sa_dir);
-		fprintf(fp, "%s", _SL_);
+		switch (sadir) {
+		case XFRM_SA_DIR_IN:
+			s = "in";
+			break;
+		case XFRM_SA_DIR_OUT:
+			s = "out";
+			break;
+		default:
+			snprintf(buf, sizeof(buf), "other (%d)", sadir);
+			s = buf;
+			break;
+		}
+
+		print_string(PRINT_FP, NULL, "\t", NULL);
+		print_string(PRINT_ANY, "dir", "dir %s", s);
+		print_nl();
 	}
 	if (tb[XFRMA_SA_PCPU]) {
 		__u32 pcpu_num = rta_getattr_u32(tb[XFRMA_SA_PCPU]);
 
-		fprintf(fp, "\tpcpu-num %u", pcpu_num);
-		fprintf(fp, "%s", _SL_);
+		print_string(PRINT_FP, NULL, "\t", NULL);
+		print_uint(PRINT_ANY, "pcpu-num", "pcpu-num %u", pcpu_num);
+		print_nl();
 	}
 }
 
@@ -1113,7 +1138,7 @@ void xfrm_state_info_print(struct xfrm_usersa_info *xsinfo,
 		fprintf(fp, " (0x%s)", strxf_mask8(xsinfo->flags));
 	fprintf(fp, "%s", _SL_);
 
-	xfrm_xfrma_print(tb, xsinfo->family, fp, buf, nokeys, true);
+	xfrm_xfrma_print(tb, xsinfo->family, buf, nokeys, true);
 
 	if (!xfrm_selector_iszero(&xsinfo->sel)) {
 		char sbuf[STRBUF_SIZE];
@@ -1220,7 +1245,7 @@ void xfrm_policy_info_print(struct xfrm_userpolicy_info *xpinfo,
 	if (show_stats > 0)
 		xfrm_lifetime_print(&xpinfo->lft, &xpinfo->curlft, buf);
 
-	xfrm_xfrma_print(tb, xpinfo->sel.family, fp, buf, false, false);
+	xfrm_xfrma_print(tb, xpinfo->sel.family, buf, false, false);
 }
 
 int xfrm_id_parse(xfrm_address_t *saddr, struct xfrm_id *id, __u16 *family,
diff --git a/ip/xfrm.h b/ip/xfrm.h
index 5238fc8b..e6393a52 100644
--- a/ip/xfrm.h
+++ b/ip/xfrm.h
@@ -108,7 +108,7 @@ const char *strxf_proto(__u8 proto);
 const char *strxf_ptype(__u8 ptype);
 void xfrm_selector_print(struct xfrm_selector *sel, __u16 family,
 			 FILE *fp, const char *prefix);
-void xfrm_xfrma_print(struct rtattr *tb[], __u16 family, FILE *fp,
+void xfrm_xfrma_print(struct rtattr *tb[], __u16 family,
 		      const char *prefix, bool nokeys, bool dir);
 void xfrm_state_info_print(struct xfrm_usersa_info *xsinfo,
 			    struct rtattr *tb[], FILE *fp, const char *prefix,
-- 
2.53.0

