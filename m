Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533682;
	b=OI0zu0OISZgLhbPGaf/Br2U7cv48Hyu7XMQKq1h3b0tKbFyrIUfzlQBiy/ABTr+n5OEF
	 f1oqyMMNX4vGh1slWojBLq0MIrclQdBHbYT2kLwC78BcqlpJrzJ8gsZqM9jPSXjsWLZFF
	 HbyRCrbEMiWtn0dUOeyrbQ7I6nK1NKfGOJ8FPUC4904cjCiPsT4gLeCIgLFIPG5RVQIJV
	 WhSyv7uKZQj+5ufo7kutncWyslKaNfSaub2aER68eBMuvoefNXKXS3wcMDveg/+ucbfgw
	 e0TPIMeEhW3HH6/XBSFrmH5XtbYJ0ygNripZFuiDv6xM6COyFQ6MQozdVLrFilGn03Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kEzZHamZMjzImc/LdAa6RjCAx7s1DPa3B3jq7x64VGM=;
	b=JLlOtZ2XFKV8OW+8fEPMsmukHySEu9fKTHWmFxbpYCzNEbUXlHpZf9RlfrAZKzbFQJ4Z
	 iDT9MMDzydr+IO9G0v/Qtrh8o1HyoaKjjKFiKfhz4o2MJPGSy4e1IlSmC/yf1Y2JMgMmQ
	 ozlw1xtASmkWMc+0NugVSDAFjsHS1/d9+tTadAINnbxYEITJHLnVqdAsr5MqcIiH2Me6l
	 FDI74CZuB/YgfyeR/eyE9M3DrrOSSSZibXuAsPjBN9oUIppH5fqdHcW4ZLNzMeFzfndk3
	 oU27BwJwn+SLmEV1PeuCotVnulf4sfy7m0ZCSGG0uISRbE6lHMOYux1BQuuwTEdQXXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NvA3ctro;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB128606B797
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB128606B797
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NvA3ctro
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so799849b3a.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797533681; x=1798138481; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kEzZHamZMjzImc/LdAa6RjCAx7s1DPa3B3jq7x64VGM=;
        b=NvA3ctroZfkMU81uoZay6s5TtMSJL2sWqKfedDJmlw5Trtofa5FD5l05c3aEf2N/3+
         izNklkD6nPWgg4iy6yrWbU7+rKvDy0frs/c+grPJ55FoHn07FnsoPPI3YKQqZgBbWGsl
         sS8+qnuG8QI7kyzQnhShlABXMC/ag2R8I8v+WILTiYhvePhdNJJ7YqM0R6IwwLtK8jj3
         V93UYvbo8xMaulfc1bgAK33GEicWExVRFflXB5QAM7U3ZkD5ssaY+2JGxKCVcB5Q63Mp
         XEilrnt2RNKuSGRqy0l+hhtHTP9Eyyb5a1o7VWmTmMoMoLmI9aLJZJDtQhkCF1URGf1q
         r3LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533681; x=1798138481;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kEzZHamZMjzImc/LdAa6RjCAx7s1DPa3B3jq7x64VGM=;
        b=L69dRreXOWrzZpMMtP0INlKB1/W1KjPapw4DXzdAhhK2igbL5ANHTiyPWKEKabY3U1
         wTsc9RmLB4t7FWt0ZFv+M0ku3B74i3nBJ+v/oOZLc+KAia8dMCZIdQ5dinhgMkWYiYBU
         KSWYKhBc0Ok8fV5QKmfFH/ljvpOacAIRd7S42pd1iZJ7CF//EjzBGnoBfDwEZw8Jx4zt
         f4z8CDwfhglUcYNaWAgChYlXaneqQtXAfu0NMO0Wl0hXGbimWs0SrjdOPobiYgxh3lMz
         UzQrwsDNxfI6lTXb5y88fOQNGb/6tImrhQPjuswTw/RUtyX67I/wTOuRQ3/4L5r168yN
         er/A==
X-Gm-Message-State: AB4q+uFPCUMEsKaqtRsbgeTi/yJbw77nPOg6P0X8xztQ0mlV1Tm/fNoL
	Ny0BX66n2Mnd4xUe3RF2ecPWj9vsEBz0CZhKYS1GGOdFiQi2HaybVfiApw5xd+44wOxaYGqj8TE
	s34S91pM=
X-Gm-Gg: AZFdTZeALjh1knhbpKNFOXqmLtRZb/YbXd30wu+IvIAJxpQZE5Bcs7m1Mnf+AhTEIw6
	SYSP5JsZJwf3uwV/6nel40QMJUryTqPWWjTQGrslZ1tmOa7IrrJls5Oh8hDZ9kME6EKnYxwOgOW
	IHbhc9NO/QYrJmrmsiqa1khWIM1QpY9/m15ohha+AvucsWVel17O3nzLA0I94kHAJEvJpBQzPt8
	iAEiB1Rr0RxlAW0qBa10M6qA59x9JGKDpaaDDg8k2lorUg3DwuALHXp1Laevetbioo4rXHEQWnX
	PHSJK8gmdQZfjlLDuMNPIMINu40odLsOTCK/t1G+z++VR3vJHIyCku/YI0gNbv7bcRpEE1BiMR5
	UgeyOzcJRMlqzwk115bZfZaEuwTwv+TUtthrGbXx3NPG9C6RgguD5BFMgaXw3/QDVy/L8dgB7yQ
	UMrsmWD2UZQjR33zxA3jTmzrutZOupaPCfw/xIQ3D8qmfo6FWF4N2stK4a6Nz6hPFiCgWQop3wS
	78IBmqNHB5fBoJVngGUkVooAJxDdOr2ywJKvRp014drkZVfTowqcRH2KUvew9nmqNyqE7Ocgaky
	WN5P8Xx+v1Y8bbJJwXBhW+JZTh2HTbCtXfDkmzXwsHX2Po1qtkseZYv6+1TiiXvlVv+MmgtLxaq
	+XHj378W6h+tXn07p5bqn/5k7eohh2PV37UI=
X-Received: by 2002:a05:6a00:a12:b0:8e3:873e:ccb5 with SMTP id d2e1a72fcca58-8f210629e7dmr2273922b3a.41.1797533681174;
        Thu, 17 Dec 2026 10:54:41 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f9csm9238494b3a.31.2026.12.17.10.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:54:40 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next] tc: JSON output for ematch expressions
Date: Thu, 17 Dec 2026 10:54:36 -0800
Message-ID: <20261217185436.461457-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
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

The tc ematch printers never got converted to JSON output.  They wrote
straight to the stream while their callers were already using print_*,
so -j produced bare text in the middle of the object:

          "handle": "1",
          "flowid": "1:"
    meta(nf_mark eq 5)
    AND cmp(u8 at 0 layer 2 eq 1)

Build the expression in a memory stream and print it as one value:

          "handle": "1",
          "flowid": "1:",
          "ematch": "meta(nf_mark eq 5) AND cmp(u8 at 0 layer 2 eq 1)"

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 tc/f_basic.c  |   2 +-
 tc/f_cgroup.c |   2 +-
 tc/f_flow.c   |   2 +-
 tc/m_ematch.c | 109 +++++++++++++++++++++++++++++++++++++++++++-------
 tc/m_ematch.h |   2 +-
 5 files changed, 98 insertions(+), 19 deletions(-)

diff --git a/tc/f_basic.c b/tc/f_basic.c
index eac9d19a..9ba529dc 100644
--- a/tc/f_basic.c
+++ b/tc/f_basic.c
@@ -126,7 +126,7 @@ static int basic_print_opt(const struct filter_util *qu, FILE *f,
 	}
 
 	if (tb[TCA_BASIC_EMATCHES])
-		print_ematch(f, tb[TCA_BASIC_EMATCHES]);
+		print_ematch(tb[TCA_BASIC_EMATCHES]);
 
 	if (tb[TCA_BASIC_POLICE]) {
 		print_nl();
diff --git a/tc/f_cgroup.c b/tc/f_cgroup.c
index 9b94b62e..7f264d5f 100644
--- a/tc/f_cgroup.c
+++ b/tc/f_cgroup.c
@@ -89,7 +89,7 @@ static int cgroup_print_opt(const struct filter_util *qu, FILE *f,
 		print_0xhex(PRINT_ANY, "handle", "handle %#llx ", handle);
 
 	if (tb[TCA_CGROUP_EMATCHES])
-		print_ematch(f, tb[TCA_CGROUP_EMATCHES]);
+		print_ematch(tb[TCA_CGROUP_EMATCHES]);
 
 	if (tb[TCA_CGROUP_POLICE]) {
 		print_nl();
diff --git a/tc/f_flow.c b/tc/f_flow.c
index 1a1faa90..bf3d7a67 100644
--- a/tc/f_flow.c
+++ b/tc/f_flow.c
@@ -345,7 +345,7 @@ static int flow_print_opt(const struct filter_util *fu, FILE *f, struct rtattr *
 			   rta_getattr_u32(tb[TCA_FLOW_PERTURB]));
 
 	if (tb[TCA_FLOW_EMATCHES])
-		print_ematch(f, tb[TCA_FLOW_EMATCHES]);
+		print_ematch(tb[TCA_FLOW_EMATCHES]);
 	if (tb[TCA_FLOW_POLICE])
 		tc_print_police(tb[TCA_FLOW_POLICE]);
 	if (tb[TCA_FLOW_ACT]) {
diff --git a/tc/m_ematch.c b/tc/m_ematch.c
index 683d5486..a5f8b9dc 100644
--- a/tc/m_ematch.c
+++ b/tc/m_ematch.c
@@ -390,10 +390,43 @@ int parse_ematch(int *argc_p, char ***argv_p, int tca_id, struct nlmsghdr *n)
 	return 0;
 }
 
+/*
+ * The ematch expression is laid out over several indented lines for human
+ * readers.  Neither JSON nor oneline mode can carry that layout: in JSON the
+ * whole expression is a single string value, and oneline needs the record to
+ * stay on one line.  Both collapse a line break to a single space, which
+ * keeps the terms apart; _SL_ covers the plaintext and oneline cases.
+ */
+static bool ematch_is_flat(void)
+{
+	return is_json_context() || oneline;
+}
+
+static void ematch_separate(FILE *fd)
+{
+	if (is_json_context())
+		fprintf(fd, " ");
+	else if (oneline)
+		fprintf(fd, "%s ", _SL_);
+	else
+		fprintf(fd, "%s", _SL_);
+}
+
+static void ematch_indent(FILE *fd, int depth)
+{
+	int n;
+
+	if (ematch_is_flat())
+		return;
+
+	for (n = 0; n < depth; n++)
+		fprintf(fd, "  ");
+}
+
 static int print_ematch_seq(FILE *fd, struct rtattr **tb, int start,
 			    int prefix)
 {
-	int n, i = start;
+	int i = start;
 	struct tcf_ematch_hdr *hdr;
 	int dlen;
 	void *data;
@@ -420,13 +453,19 @@ static int print_ematch_seq(FILE *fd, struct rtattr **tb, int start,
 				return -1;
 
 			ref = *(__u32 *) data;
-			fprintf(fd, "(\n");
-			for (n = 0; n <= prefix; n++)
-				fprintf(fd, "  ");
+			fprintf(fd, "(");
+			/* The break after "(" and the one before ")" are part
+			 * of the indented layout; flattened output puts the
+			 * sub-expression right inside the parentheses.
+			 */
+			if (!ematch_is_flat()) {
+				ematch_separate(fd);
+				ematch_indent(fd, prefix + 1);
+			}
 			if (print_ematch_seq(fd, tb, ref + 1, prefix + 1) < 0)
 				return -1;
-			for (n = 0; n < prefix; n++)
-				fprintf(fd, "  ");
+			if (!ematch_is_flat())
+				ematch_indent(fd, prefix);
 			fprintf(fd, ") ");
 
 		} else {
@@ -434,17 +473,22 @@ static int print_ematch_seq(FILE *fd, struct rtattr **tb, int start,
 
 			e = get_ematch_kind_num(hdr->kind);
 			if (e == NULL)
-				fprintf(fd, "[unknown ematch %d]\n",
-				    hdr->kind);
+				fprintf(fd, "[unknown ematch %d]", hdr->kind);
 			else {
 				fprintf(fd, "%s(", e->kind);
 				if (e->print_eopt(fd, hdr, data, dlen) < 0)
 					return -1;
-				fprintf(fd, ")\n");
+				fprintf(fd, ")");
 			}
-			if (hdr->flags & TCF_EM_REL_MASK)
-				for (n = 0; n < prefix; n++)
-					fprintf(fd, "  ");
+			/* The separator goes between terms: a trailing one
+			 * would show up as padding before a ")" or at the
+			 * end of the expression.
+			 */
+			if (hdr->flags & TCF_EM_REL_MASK) {
+				ematch_separate(fd);
+				ematch_indent(fd, prefix);
+			} else if (!ematch_is_flat())
+				ematch_separate(fd);
 		}
 
 		switch (hdr->flags & TCF_EM_REL_MASK) {
@@ -480,7 +524,9 @@ static int print_ematch_list(FILE *fd, struct tcf_ematch_tree_hdr *hdr,
 		if (parse_rtattr_nested(tb, hdr->nmatches, rta) < 0)
 			goto errout;
 
-		fprintf(fd, "\n  ");
+		if (!ematch_is_flat())
+			fprintf(fd, "%s", _SL_);
+		ematch_indent(fd, 1);
 		if (print_ematch_seq(fd, tb, 1, 1) < 0)
 			goto errout;
 	}
@@ -491,10 +537,14 @@ errout:
 	return err;
 }
 
-int print_ematch(FILE *fd, const struct rtattr *rta)
+int print_ematch(const struct rtattr *rta)
 {
 	struct rtattr *tb[TCA_EMATCH_TREE_MAX+1];
 	struct tcf_ematch_tree_hdr *hdr;
+	char *buf = NULL;
+	size_t len = 0;
+	FILE *expr;
+	int err;
 
 	if (parse_rtattr_nested(tb, TCA_EMATCH_TREE_MAX, rta) < 0)
 		return -1;
@@ -516,7 +566,36 @@ int print_ematch(FILE *fd, const struct rtattr *rta)
 
 	hdr = RTA_DATA(tb[TCA_EMATCH_TREE_HDR]);
 
-	return print_ematch_list(fd, hdr, tb[TCA_EMATCH_TREE_LIST]);
+	/*
+	 * Render into a memory stream first.  The ematch printers below are
+	 * all FILE * based, and buffering lets the finished expression be
+	 * handed to print_string() as a single "ematch" value - the callers
+	 * (basic, flow, cgroup) are JSON aware, so writing to their stream
+	 * directly would put raw text in the middle of the JSON output.
+	 */
+	expr = open_memstream(&buf, &len);
+	if (expr == NULL) {
+		fprintf(stderr, "Unable to allocate ematch buffer\n");
+		return -1;
+	}
+
+	err = print_ematch_list(expr, hdr, tb[TCA_EMATCH_TREE_LIST]);
+	fclose(expr);
+
+	/*
+	 * The last term is followed by a separator.  Trim it for JSON so the
+	 * string does not end in a space; the plaintext form keeps its
+	 * trailing newline, which is what ends the filter's output line.
+	 */
+	if (is_json_context())
+		while (len > 0 && buf[len - 1] == ' ')
+			buf[--len] = '\0';
+
+	if (err == 0 && len > 0)
+		print_string(PRINT_ANY, "ematch", "%s", buf);
+
+	free(buf);
+	return err;
 }
 
 struct bstr *bstr_alloc(const char *text)
diff --git a/tc/m_ematch.h b/tc/m_ematch.h
index c4443ee2..9cdd6fd0 100644
--- a/tc/m_ematch.h
+++ b/tc/m_ematch.h
@@ -104,7 +104,7 @@ static inline int parse_layer(const struct bstr *b)
 __attribute__((format(printf, 5, 6)))
 int em_parse_error(int err, struct bstr *args, struct bstr *carg,
 		   struct ematch_util *, char *fmt, ...);
-int print_ematch(FILE *, const struct rtattr *);
+int print_ematch(const struct rtattr *);
 int parse_ematch(int *, char ***, int, struct nlmsghdr *);
 
 #endif
-- 
2.53.0

