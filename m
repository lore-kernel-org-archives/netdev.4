Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531451;
	b=QI55AwSO5922oZfbsJEdO9zp/7oJbRe+DFYepCF/vxgnbzjPQo5pM/8hbxQ4c+XNvoqO
	 WpRKQ08DwjRfEFNu0vkII438b8wfW4dsQ7TxzoDQ0776aAqaIzxoSivpYH/JEr/LuzV1j
	 q8qJhjF7WXVvoO0nsAquT1kvU4yXMwjX9zREB69YLMtRZiaVpw9ezJReQ++d2wZE9Pgrj
	 OdhgJF0JfZERuRL1ovFnF0UVDnqP8nB1s3zQcbKVAdyRoqyIhsClNaXipulQdO2OjHGiC
	 dj9NXTO8j9jz+W7hWJ0yKYoNxiem972F9fJYbXd5iDrpTcHQ0uJ5iTG5R3o7k4iXMPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m9VjqOaSQHhIuehN2LOAbNOVnrpC1X3tT3kImT+bZds=;
	b=EVZFiW8/Sy7dPy/tPdbhCIse6NlMuBfOQUWN3TJNKexD1DaQyjT+Q5SwG5iOvKwmXt26
	 UfhTNbjaGW0tdSffbKUP/R0zxwa68GVKbc3lBO2ESWYMG2wohfewHFbNN1n6q0tTx52yG
	 OcbGlnUfcPcaWlYF3fSqGuPLZOjdj+EoZ0wGl1ELv8wWmnJXWjciTHc5vcWr+p/jaj55u
	 AZl7fbDum1MkkG9BLqWdmiUY8Ap5lY51jlruhZy4N4fkM42ZI74+ebaNm/2zCojHNGGDj
	 wV2wy8BOknJh526W/GzNROmNIeAs7IJ9Wne006VGpmyzm04AhKjMbCZFkCkJiXmjs/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Z7RABOWf;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECA7606A69C
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ECA7606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Z7RABOWf
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso809714b3a.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797531450; x=1798136250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m9VjqOaSQHhIuehN2LOAbNOVnrpC1X3tT3kImT+bZds=;
        b=Z7RABOWfbXTRA6Vixrk7gXv+xoqS8LUqvXFCuNlHDZOId7fn6i7a0UPK7o0BhZ26vI
         MpA+syq9BNX5SmsmuDYM0aTZZkPYM+bHmuhO4kzKof7ajvDfneNkVqYLQEath/cKWN+l
         Ea5AwOP4QyVua/kzE9uVJ8S+y3U7MwvDfA+ns4BdlRvC7k9FogF0qAEJWaLTs/L2NLoQ
         1vnQ8y5DbweIOemj6HQDza+ZV0UzmAHCF4FWsAw2JuIBnNqLHqlEXfLNM0X3oT5tyoGf
         Fi5en3I+gkPXRsxp3lvKVv+ND1emDsdC3OKhnRK+V1oyifwmLGOds6CPy9esK4e1pGmM
         ao7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531450; x=1798136250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m9VjqOaSQHhIuehN2LOAbNOVnrpC1X3tT3kImT+bZds=;
        b=eN9Nx5o7XGFicEgY2ryC0f541pia7Rz/WuWhk+EMSvqU8vSTRY+W7XB4qxAMdVLY43
         oTA9tyxYR5cv5Y61Nr/Nvcv+DsXcI3Hcfuul53FG3XpMf93Y+RamVyduCW0MbY/N6vQ7
         3e2AOaPpzb2gY+CWJBGZ+WNdx9Oh/DzuhUORLtcrN5xD/9AQLTISnsQfKgzO3F5oL55q
         Ircmxsr6k9lel+8DdoZxVc7G5tEd248n12lH9n7jaOjb1PDkCbZuVGSnsP8uGs6As1Bw
         w5JH7KpeVRx1+cyDy6ATrgpeIfNWKswCQfphXhkeyuVd3hwNB9TGqAn4DF8cYtY3IFf4
         8SYA==
X-Gm-Message-State: AB4q+uFXe2IbeFlErdt5COnuhYoa8Vld7oF7h7wOXzeATsiT/R6OaTqD
	ERU9/InJfoLFqan7IGMpshot9bjsn8FZj6w9IZ9uUiF0eisUSkB3P/FE9d15NnxHmELp72JM8NK
	OQdAnl4A=
X-Gm-Gg: AZFdTZc9De6XA6DVscoi9eFQclZxxikjnR6n2RDJpoRsbrt1Pu++ntgTgqNlkdN7Yem
	Zmu92LbU7NWIAs6+I2v9Kzikj0fMbiVDsW6Uh42WWSDM4jcKysSouUxwY16faRa/iroM1pfb/Ku
	WyKbTT3UUWV8bZO8zBFJv2bYX4fi9vlxUvuOLeBSD6yQ2ve4deUZZSj2XKo4sm/QNJLXFqBzuDc
	Gts9yF//xYqgoTFFHbrlna7DoNZ/upaKD0Jpvwzo8F7KAgofTCLJhPfaufd4TmzkZ0xStrU56Qz
	t11+GbYdyDuQ33KwbbyLS1bcCFv0L1Q4l6mggj1/QjdGH7HTMRfOTeIPCgW2L231vW+bl7tpDJn
	FFlQjqo8frFddI4hDUsC3wUr1LraqmbNgR0K/GP2lHdLcKXgpQzTLOygbCmhLAdLu48Tclv9k7+
	KhHe88jDBkPrgQAE5jb4j6ihO4OvtuMW2UX2FD5vMbg1jmaxo48LC0R069Ew7KlRZGMjEy4hw3K
	lgGNWt51rEO2RwtJvmBu9lVD+N5V5RcEHOLxTNkcbYlU9VP568t2oJ/QAVmWydEu34Uqlom2rUk
	lal2fuRvRGwTPQ8Vr4CPAhXwodL9ToDS0sTF+Lnfs2BwH40AXTvWEWPgXQmcQzD+QrxeNxbeJCV
	wEsGqa/L948Kopg==
X-Received: by 2002:a17:90b:380a:b0:3b3:c6b1:2277 with SMTP id 98e67ed59e1d1-3b970179fc5mr1605644a91.32.1797531450414;
        Thu, 17 Dec 2026 10:17:30 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b958b0cc91sm9255114a91.12.2026.12.17.10.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:17:30 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 10/10] ip/xfrm: remove unnecessary FILE args
Date: Thu, 17 Dec 2026 10:15:51 -0800
Message-ID: <20261217181719.309782-11-stephen@networkplumber.org>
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

Now that JSON converison is complete, no longer need to be
passing fp (ie stdout) around.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 ip/ipxfrm.c       | 10 +++++-----
 ip/xfrm.h         |  8 +++-----
 ip/xfrm_monitor.c |  6 +++---
 ip/xfrm_policy.c  |  3 +--
 ip/xfrm_state.c   |  2 +-
 5 files changed, 13 insertions(+), 16 deletions(-)

diff --git a/ip/ipxfrm.c b/ip/ipxfrm.c
index 30f579fe..86aac076 100644
--- a/ip/ipxfrm.c
+++ b/ip/ipxfrm.c
@@ -477,7 +477,7 @@ static void xfrm_lifetime_print(struct xfrm_lifetime_cfg *cfg,
 }
 
 void xfrm_selector_print(struct xfrm_selector *sel, __u16 family,
-			 FILE *fp, const char *prefix)
+			 const char *prefix)
 {
 	enum color_attr color;
 	__u16 f;
@@ -1089,7 +1089,7 @@ static void xfrm_sec_ctx_print(struct rtattr *attr)
 }
 
 void xfrm_state_info_print(struct xfrm_usersa_info *xsinfo,
-			    struct rtattr *tb[], FILE *fp, const char *prefix,
+			    struct rtattr *tb[], const char *prefix,
 			    const char *title, bool nokeys)
 {
 	char buf[STRBUF_SIZE] = {};
@@ -1162,7 +1162,7 @@ void xfrm_state_info_print(struct xfrm_usersa_info *xsinfo,
 		 * otherwise collide with the SA addresses in the same object.
 		 */
 		open_json_object("sel");
-		xfrm_selector_print(&xsinfo->sel, xsinfo->family, fp, sbuf);
+		xfrm_selector_print(&xsinfo->sel, xsinfo->family, sbuf);
 		close_json_object();
 	}
 
@@ -1176,14 +1176,14 @@ void xfrm_state_info_print(struct xfrm_usersa_info *xsinfo,
 }
 
 void xfrm_policy_info_print(struct xfrm_userpolicy_info *xpinfo,
-			    struct rtattr *tb[], FILE *fp, const char *prefix,
+			    struct rtattr *tb[], const char *prefix,
 			    const char *title)
 {
 	char buf[STRBUF_SIZE] = {};
 	const char *dirstr;
 	char dirbuf[16];
 
-	xfrm_selector_print(&xpinfo->sel, preferred_family, fp, title);
+	xfrm_selector_print(&xpinfo->sel, preferred_family, title);
 
 	if (tb[XFRMA_SEC_CTX])
 		xfrm_sec_ctx_print(tb[XFRMA_SEC_CTX]);
diff --git a/ip/xfrm.h b/ip/xfrm.h
index f5d5fbce..aba8211d 100644
--- a/ip/xfrm.h
+++ b/ip/xfrm.h
@@ -9,7 +9,6 @@
 #ifndef __XFRM_H__
 #define __XFRM_H__ 1
 
-#include <stdio.h>
 #include <sys/socket.h>
 #include <linux/in.h>
 #include <linux/xfrm.h>
@@ -109,15 +108,14 @@ const char *strxf_algotype(int type);
 const char *strxf_mask32(__u32 mask);
 const char *strxf_proto(__u8 proto);
 const char *strxf_ptype(__u8 ptype);
-void xfrm_selector_print(struct xfrm_selector *sel, __u16 family,
-			 FILE *fp, const char *prefix);
+void xfrm_selector_print(struct xfrm_selector *sel, __u16 family, const char *prefix);
 void xfrm_xfrma_print(struct rtattr *tb[], __u16 family,
 		      const char *prefix, bool nokeys, bool dir);
 void xfrm_state_info_print(struct xfrm_usersa_info *xsinfo,
-			    struct rtattr *tb[], FILE *fp, const char *prefix,
+			    struct rtattr *tb[], const char *prefix,
 			   const char *title, bool nokeys);
 void xfrm_policy_info_print(struct xfrm_userpolicy_info *xpinfo,
-			    struct rtattr *tb[], FILE *fp, const char *prefix,
+			    struct rtattr *tb[], const char *prefix,
 			    const char *title);
 int xfrm_policy_default_print(struct nlmsghdr *n);
 int xfrm_id_parse(xfrm_address_t *saddr, struct xfrm_id *id, __u16 *family,
diff --git a/ip/xfrm_monitor.c b/ip/xfrm_monitor.c
index 61c817bc..00552b83 100644
--- a/ip/xfrm_monitor.c
+++ b/ip/xfrm_monitor.c
@@ -64,9 +64,9 @@ static int xfrm_acquire_print(struct nlmsghdr *n, void *arg)
 	}
 	fprintf(fp, "%s", _SL_);
 
-	xfrm_selector_print(&xacq->sel, family, fp, "  sel ");
+	xfrm_selector_print(&xacq->sel, family, "  sel ");
 
-	xfrm_policy_info_print(&xacq->policy, tb, fp, "    ", "  policy ");
+	xfrm_policy_info_print(&xacq->policy, tb, "    ", "  policy ");
 
 	if (show_stats > 0)
 		fprintf(fp, "  seq 0x%08u ", xacq->seq);
@@ -176,7 +176,7 @@ static int xfrm_report_print(struct nlmsghdr *n, void *arg)
 	fprintf(fp, "proto %s ", strxf_xfrmproto(xrep->proto));
 	fprintf(fp, "%s", _SL_);
 
-	xfrm_selector_print(&xrep->sel, family, fp, "  sel ");
+	xfrm_selector_print(&xrep->sel, family, "  sel ");
 
 	parse_rtattr(tb, XFRMA_MAX, XFRMREP_RTA(xrep), len);
 
diff --git a/ip/xfrm_policy.c b/ip/xfrm_policy.c
index 01c26c13..4079c206 100644
--- a/ip/xfrm_policy.c
+++ b/ip/xfrm_policy.c
@@ -484,7 +484,6 @@ int xfrm_policy_print(struct nlmsghdr *n, void *arg)
 	struct xfrm_user_polexpire *xpexp = NULL;
 	struct xfrm_userpolicy_id *xpid = NULL;
 	__u8 ptype = XFRM_POLICY_TYPE_MAIN;
-	FILE *fp = (FILE *)arg;
 	int len = n->nlmsg_len;
 
 	if (n->nlmsg_type != XFRM_MSG_NEWPOLICY &&
@@ -561,7 +560,7 @@ int xfrm_policy_print(struct nlmsghdr *n, void *arg)
 		xpinfo = RTA_DATA(tb[XFRMA_POLICY]);
 	}
 
-	xfrm_policy_info_print(xpinfo, tb, fp, NULL, NULL);
+	xfrm_policy_info_print(xpinfo, tb, NULL, NULL);
 
 	if (n->nlmsg_type == XFRM_MSG_POLEXPIRE) {
 		print_string(PRINT_FP, NULL, "\t", NULL);
diff --git a/ip/xfrm_state.c b/ip/xfrm_state.c
index 35b54526..5991d27a 100644
--- a/ip/xfrm_state.c
+++ b/ip/xfrm_state.c
@@ -1045,7 +1045,7 @@ static int __do_xfrm_state_print(struct nlmsghdr *n, void *arg, bool nokeys)
 		xsinfo = RTA_DATA(tb[XFRMA_SA]);
 	}
 
-	xfrm_state_info_print(xsinfo, tb, fp, NULL, NULL, nokeys);
+	xfrm_state_info_print(xsinfo, tb, NULL, NULL, nokeys);
 
 	if (n->nlmsg_type == XFRM_MSG_EXPIRE) {
 		print_string(PRINT_FP, NULL, "\t", NULL);
-- 
2.53.0

