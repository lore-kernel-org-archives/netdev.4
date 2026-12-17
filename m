Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531450;
	b=M2q5r/pW4L+7yOruZ7UybKkGb/WoMB6UnSDs9mVFLOsPCfusoBU0x1fT6KvlucrP+ixC
	 gn2ZzutAh7Ao0JRhiVQyB7bpB7uIZ2KEPQOzBCPFRRnyHL/XZXuZOxKxDBaBIQxIeopkj
	 OkcXL+6KStPvBPkLc7xYRhOyhVQcaYKZwViHXBI8vaEZdqulXfJV/KtgZHP1RXgpszt1Z
	 9VFmTxopV0HYHym+g8nA+6fof11is4mAGNshc/zodYXZlc7R50V3pB6rLqYiOBc/GIZSG
	 agOZQJLpPjdJNVzjsRwkFrpIWzuS/yLM5WbwXPsEUAhwv80PzeAlHcYNy0QYZ9bzzGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RhGL6QBTqp9eCDpezZVkfuTYYK3U11CdG4308g+53Yk=;
	b=XcCSy/BkXM6PLGJhtmtNWe0/XRml8z1TZFPOWeKFfXd4ugOrAQh9vMWjEIrixKX3iS7u
	 KcZkJ8HIQuOxYBXU4zm+bPTtcCdVIw1X2tp4FYMl90OxRINTfhVdM4sLn+AyGRIY4rTgS
	 yuf7hA+MS0D/UP0+vVEHJhPj9mPoLIHg0Ke7I7R896zP/axQ9d46dr7cPW78zEzzP/IWf
	 X3LdtDiesEVxbKAchsrq1lmVJ3fThzPjRhTRUfGjfBGLMDKxipPaO5CJlmGGmNXYNDZ/k
	 HvEBXaO1H1dABQteqjIQ3qGLsa9Qdw6caCiV6vm/QxidKu5/6iwstkAaA4ozts+5P5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WrUlAh8L;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70187606A68F
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70187606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WrUlAh8L
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so733488b3a.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797531450; x=1798136250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RhGL6QBTqp9eCDpezZVkfuTYYK3U11CdG4308g+53Yk=;
        b=WrUlAh8LMttYCqy3RChm5cWeKAH1iaqr6xTbkwVnaqN5wMBa5iz0ZeGpRmL+PnlUUR
         dDPlwmMbjaPscl2OiX2OiflHd7gkjg+mvhg7EYHJcT4dKub8tdLxGRj2jLanayK/NSBB
         lcHtWcfCdSa1z8a8Ina0/VSaMHpOx9uaoyk0H+2jXObkMTUkfX4XPettxsB+rZ4yDLOG
         kPP3SsLfyVIKH4FDtJLlc2CMePABmhQ+gsGJyk23Ahw+Xgs4uxcep7H652YQVREoOqHP
         dmVzYIQV0TxK6ReJgtzFVfvwVOKo7Bmf62DADZCkKX5uLB6W9wd1PHKp9Yg4Fwqiq8Nv
         9smw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531450; x=1798136250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RhGL6QBTqp9eCDpezZVkfuTYYK3U11CdG4308g+53Yk=;
        b=m3rqmzcorpiViG1n+Jbaasorc7SRMZ7Tg+JEx+u3BFrJ12ZG5efybI8BFeViAaGODp
         1ey9kq5Yw+MGchQOm6Y0Ik5U7stkM+tqoalqNxISJbAUZPn2dYym39s5ADIgTkmffvIn
         voMRtJPE3qjjQ0WXoypyt5ywVkCTcMr7Y6wJRd4fueDYpOozAhk6jifIQkUopSFNsPQ9
         PJlBdqHjp9W8qRfq3+Lm69PozTDhbIjbRKtVHE7BpcTeMOY/FIehhW3XkODvHscnglSf
         OQcveTMx2YOkV6fbWpYtYLi1dVk9ULP+9AHpAFWt+QQqhIQN8nM1s5ZPz3UIvJ3baYHj
         jG6A==
X-Gm-Message-State: AB4q+uFxpfKu5rIytyzbc/klX+0sfvrWrSANyGwC0zYZPAW2Vo4HslzY
	decQi1lNnO0DLNyNXipYbToxq7lDM3pyx7dZMKGIQe5Zq0KEE9QxcehG6OTURd3fpYX+N4viTZK
	0e9ti8EY=
X-Gm-Gg: AZFdTZfkQWeh8aD2XXYDJ9rrnMPbgJ4eDfQUwPJ0VEOtNxijx7btVysyzOziKay9+Du
	K4OSTck+N5GF2FxKH7tANDNn5nZozfACjWh5g47P5Ir9VEqBC4NJlJQIb3v+TaJmZrIiBjudcAY
	DP0XB6uJItPhTxovi43qgZ9w0MJktBrf8vcwgXrEFzoEzpaR/OQkQ1iHYwQ/BbZACZ3Z8HffiLx
	5RHXA6xurc+UOUXM52eahYz5UF2B+mO3UkkX73GXkrAT475wKH1Q5VVzxdpNPZ17pD4HsDzF5cw
	7HfZNxnMIs0Xsx9bveVFrWJn/w4Ah6MTE99gGDn5llpRuPRZcc8ecLJYnfsYZDjIPIc6BA3uEvY
	Az9Zf2B17qCjfp1qgrfTRYjYR/S1ximrEKkJ6IVrHMadEAjB3aEnM4sdQ37mnJn4WoaJ1E5vb7I
	0uazgAffMyi4tMnXy9TyNpmWlP6VjiOCL6YjnEDd2Mq70h2TDyDiVvkxuC6tmZondf+myH0HEQm
	7Z8FQQxkfmYK7Rk6mEb16ffcWvjrfjfxhTrXOIJguL4MK7e4Zoo2aPuw/GdEZVAr3DMWxW3/06t
	U6Uwzf0fCPId61g/WNhdoQ1lOOvbNWr1N6ZVPqSTNcJKRjhr2ZAX76UG0M78XxE9z2MMCUtcJhl
	PYksJzZg0xcCUVg==
X-Received: by 2002:a17:90b:1e4f:b0:3b5:35eb:5e9d with SMTP id 98e67ed59e1d1-3b96fe698damr2334426a91.3.1797531449814;
        Thu, 17 Dec 2026 10:17:29 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b958b0cc91sm9255114a91.12.2026.12.17.10.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:17:29 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 09/10] ip xfrm: wrap policy list/get/spdinfo/default in JSON context
Date: Thu, 17 Dec 2026 10:15:50 -0800
Message-ID: <20261217181719.309782-10-stephen@networkplumber.org>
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

xfrm_policy_print gains per-record open/close_json_object and
print_null-based Deleted/Updated/Expired markers. print_spdinfo
grows nested "sock", "buckets", "ipv4-thresholds", and
"ipv6-thresholds" objects and no longer takes fp.
xfrm_policy_default_print emits in/fwd/out as JSON string fields.
The list, get, spd_getinfo, and spd_getdefault paths wrap their
output with new_json_obj/delete_json_obj.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 ip/xfrm.h         |   2 +-
 ip/xfrm_monitor.c |   4 +-
 ip/xfrm_policy.c  | 114 +++++++++++++++++++++++++++++-----------------
 3 files changed, 76 insertions(+), 44 deletions(-)

diff --git a/ip/xfrm.h b/ip/xfrm.h
index 75d31f7c..f5d5fbce 100644
--- a/ip/xfrm.h
+++ b/ip/xfrm.h
@@ -119,7 +119,7 @@ void xfrm_state_info_print(struct xfrm_usersa_info *xsinfo,
 void xfrm_policy_info_print(struct xfrm_userpolicy_info *xpinfo,
 			    struct rtattr *tb[], FILE *fp, const char *prefix,
 			    const char *title);
-int xfrm_policy_default_print(struct nlmsghdr *n, FILE *fp);
+int xfrm_policy_default_print(struct nlmsghdr *n);
 int xfrm_id_parse(xfrm_address_t *saddr, struct xfrm_id *id, __u16 *family,
 		  int loose, int *argcp, char ***argvp);
 int xfrm_mode_parse(__u8 *mode, int *argcp, char ***argvp);
diff --git a/ip/xfrm_monitor.c b/ip/xfrm_monitor.c
index a96358b0..61c817bc 100644
--- a/ip/xfrm_monitor.c
+++ b/ip/xfrm_monitor.c
@@ -180,7 +180,7 @@ static int xfrm_report_print(struct nlmsghdr *n, void *arg)
 
 	parse_rtattr(tb, XFRMA_MAX, XFRMREP_RTA(xrep), len);
 
-	xfrm_xfrma_print(tb, family, fp, "  ", nokeys, true);
+	xfrm_xfrma_print(tb, family, "  ", nokeys, true);
 
 	if (oneline)
 		fprintf(fp, "\n");
@@ -303,7 +303,7 @@ static int xfrm_accept_msg(struct rtnl_ctrl_data *ctrl,
 		xfrm_mapping_print(n, arg);
 		return 0;
 	case XFRM_MSG_GETDEFAULT:
-		xfrm_policy_default_print(n, arg);
+		xfrm_policy_default_print(n);
 		return 0;
 	default:
 		break;
diff --git a/ip/xfrm_policy.c b/ip/xfrm_policy.c
index ee2274ec..01c26c13 100644
--- a/ip/xfrm_policy.c
+++ b/ip/xfrm_policy.c
@@ -537,21 +537,25 @@ int xfrm_policy_print(struct nlmsghdr *n, void *arg)
 	if (xpinfo && !xfrm_policy_filter_match(xpinfo, ptype))
 		return 0;
 
+	open_json_object(NULL);
+
 	if (n->nlmsg_type == XFRM_MSG_DELPOLICY)
-		fprintf(fp, "Deleted ");
+		print_null(PRINT_ANY, "deleted", "Deleted ", NULL);
 	else if (n->nlmsg_type == XFRM_MSG_UPDPOLICY)
-		fprintf(fp, "Updated ");
+		print_null(PRINT_ANY, "updated", "Updated ", NULL);
 	else if (n->nlmsg_type == XFRM_MSG_POLEXPIRE)
-		fprintf(fp, "Expired ");
+		print_null(PRINT_ANY, "expired", "Expired ", NULL);
 
 	if (n->nlmsg_type == XFRM_MSG_DELPOLICY) {
 		/* xfrm_policy_id_print(); */
 		if (!tb[XFRMA_POLICY]) {
 			fprintf(stderr, "Buggy XFRM_MSG_DELPOLICY: no XFRMA_POLICY\n");
+			close_json_object();
 			return -1;
 		}
 		if (RTA_PAYLOAD(tb[XFRMA_POLICY]) < sizeof(*xpinfo)) {
 			fprintf(stderr, "Buggy XFRM_MSG_DELPOLICY: too short XFRMA_POLICY len\n");
+			close_json_object();
 			return -1;
 		}
 		xpinfo = RTA_DATA(tb[XFRMA_POLICY]);
@@ -560,14 +564,17 @@ int xfrm_policy_print(struct nlmsghdr *n, void *arg)
 	xfrm_policy_info_print(xpinfo, tb, fp, NULL, NULL);
 
 	if (n->nlmsg_type == XFRM_MSG_POLEXPIRE) {
-		fprintf(fp, "\t");
-		fprintf(fp, "hard %u", xpexp->hard);
-		fprintf(fp, "%s", _SL_);
+		print_string(PRINT_FP, NULL, "\t", NULL);
+		print_uint(PRINT_ANY, "hard", "hard %u", xpexp->hard);
+		print_nl();
 	}
 
+	close_json_object();
+
 	if (oneline)
-		fprintf(fp, "\n");
+		print_string(PRINT_FP, NULL, "\n", NULL);
 
+	fflush(stdout);
 	return 0;
 }
 
@@ -711,10 +718,13 @@ static int xfrm_policy_get(int argc, char **argv)
 
 	xfrm_policy_get_or_delete(argc, argv, 0, &n);
 
+	new_json_obj(json);
 	if (xfrm_policy_print(n, (void *)stdout) < 0) {
 		fprintf(stderr, "An error :-)\n");
+		delete_json_obj();
 		exit(1);
 	}
+	delete_json_obj();
 
 	free(n);
 	return 0;
@@ -948,10 +958,13 @@ static int xfrm_policy_list_or_deleteall(int argc, char **argv, int deleteall)
 			exit(1);
 		}
 
+		new_json_obj(json);
 		if (rtnl_dump_filter(&xrth, xfrm_policy_print, stdout) < 0) {
 			fprintf(stderr, "Dump terminated\n");
+			delete_json_obj();
 			exit(1);
 		}
+		delete_json_obj();
 	}
 
 	rtnl_close(&xrth);
@@ -959,13 +972,11 @@ static int xfrm_policy_list_or_deleteall(int argc, char **argv, int deleteall)
 	exit(0);
 }
 
-static int print_spdinfo(struct nlmsghdr *n, void *arg)
+static int print_spdinfo(struct nlmsghdr *n)
 {
-	FILE *fp = (FILE *)arg;
 	__u32 *f = NLMSG_DATA(n);
 	struct rtattr *tb[XFRMA_SPD_MAX+1];
 	struct rtattr *rta;
-
 	int len = n->nlmsg_len;
 
 	len -= NLMSG_LENGTH(sizeof(__u32));
@@ -977,28 +988,32 @@ static int print_spdinfo(struct nlmsghdr *n, void *arg)
 	rta = XFRMSAPD_RTA(f);
 	parse_rtattr(tb, XFRMA_SPD_MAX, rta, len);
 
-	fprintf(fp, "\t SPD");
+	open_json_object(NULL);
+	print_string(PRINT_FP, NULL, "\t SPD", NULL);
 	if (tb[XFRMA_SPD_INFO]) {
 		struct xfrmu_spdinfo *si;
 
 		if (RTA_PAYLOAD(tb[XFRMA_SPD_INFO]) < sizeof(*si)) {
 			fprintf(stderr, "SPDinfo: Wrong len %d\n", len);
+			close_json_object();
 			return -1;
 		}
 		si = RTA_DATA(tb[XFRMA_SPD_INFO]);
-		fprintf(fp, " IN  %d", si->incnt);
-		fprintf(fp, " OUT %d", si->outcnt);
-		fprintf(fp, " FWD %d", si->fwdcnt);
+		print_uint(PRINT_ANY, "in", " IN  %d", si->incnt);
+		print_uint(PRINT_ANY, "out", " OUT %d", si->outcnt);
+		print_uint(PRINT_ANY, "fwd", " FWD %d", si->fwdcnt);
 
 		if (show_stats) {
-			fprintf(fp, " (Sock:");
-			fprintf(fp, " IN %d", si->inscnt);
-			fprintf(fp, " OUT %d", si->outscnt);
-			fprintf(fp, " FWD %d", si->fwdscnt);
-			fprintf(fp, ")");
+			open_json_object("sock");
+			print_string(PRINT_FP, NULL, " (Sock:", NULL);
+			print_uint(PRINT_ANY, "in", " IN %d", si->inscnt);
+			print_uint(PRINT_ANY, "out", " OUT %d", si->outscnt);
+			print_uint(PRINT_ANY, "fwd", " FWD %d", si->fwdscnt);
+			print_string(PRINT_FP, NULL, ")", NULL);
+			close_json_object();
 		}
 
-		fprintf(fp, "%s", _SL_);
+		print_nl();
 	}
 	if (show_stats > 1) {
 		struct xfrmu_spdhinfo *sh;
@@ -1006,45 +1021,55 @@ static int print_spdinfo(struct nlmsghdr *n, void *arg)
 		if (tb[XFRMA_SPD_HINFO]) {
 			if (RTA_PAYLOAD(tb[XFRMA_SPD_HINFO]) < sizeof(*sh)) {
 				fprintf(stderr, "SPDinfo: Wrong len %d\n", len);
+				close_json_object();
 				return -1;
 			}
 			sh = RTA_DATA(tb[XFRMA_SPD_HINFO]);
-			fprintf(fp, "\t SPD buckets:");
-			fprintf(fp, " count %d", sh->spdhcnt);
-			fprintf(fp, " Max %d", sh->spdhmcnt);
-			fprintf(fp, "%s", _SL_);
+			open_json_object("buckets");
+			print_string(PRINT_FP, NULL, "\t SPD buckets:", NULL);
+			print_uint(PRINT_ANY, "count", " count %d", sh->spdhcnt);
+			print_uint(PRINT_ANY, "max", " Max %d", sh->spdhmcnt);
+			close_json_object();
+			print_nl();
 		}
 		if (tb[XFRMA_SPD_IPV4_HTHRESH]) {
 			struct xfrmu_spdhthresh *th;
 
 			if (RTA_PAYLOAD(tb[XFRMA_SPD_IPV4_HTHRESH]) < sizeof(*th)) {
 				fprintf(stderr, "SPDinfo: Wrong len %d\n", len);
+				close_json_object();
 				return -1;
 			}
 			th = RTA_DATA(tb[XFRMA_SPD_IPV4_HTHRESH]);
-			fprintf(fp, "\t SPD IPv4 thresholds:");
-			fprintf(fp, " local %d", th->lbits);
-			fprintf(fp, " remote %d", th->rbits);
-			fprintf(fp, "%s", _SL_);
-
+			open_json_object("ipv4-thresholds");
+			print_string(PRINT_FP, NULL, "\t SPD IPv4 thresholds:", NULL);
+			print_uint(PRINT_ANY, "local", " local %d", th->lbits);
+			print_uint(PRINT_ANY, "remote", " remote %d", th->rbits);
+			close_json_object();
+			print_nl();
 		}
 		if (tb[XFRMA_SPD_IPV6_HTHRESH]) {
 			struct xfrmu_spdhthresh *th;
 
 			if (RTA_PAYLOAD(tb[XFRMA_SPD_IPV6_HTHRESH]) < sizeof(*th)) {
 				fprintf(stderr, "SPDinfo: Wrong len %d\n", len);
+				close_json_object();
 				return -1;
 			}
 			th = RTA_DATA(tb[XFRMA_SPD_IPV6_HTHRESH]);
-			fprintf(fp, "\t SPD IPv6 thresholds:");
-			fprintf(fp, " local %d", th->lbits);
-			fprintf(fp, " remote %d", th->rbits);
-			fprintf(fp, "%s", _SL_);
+			open_json_object("ipv6-thresholds");
+			print_string(PRINT_FP, NULL, "\t SPD IPv6 thresholds:", NULL);
+			print_uint(PRINT_ANY, "local", " local %d", th->lbits);
+			print_uint(PRINT_ANY, "remote", " remote %d", th->rbits);
+			close_json_object();
+			print_nl();
 		}
 	}
 
+	close_json_object();
+
 	if (oneline)
-		fprintf(fp, "\n");
+		print_string(PRINT_FP, NULL, "\n", NULL);
 
 	return 0;
 }
@@ -1135,7 +1160,9 @@ static int xfrm_spd_getinfo(int argc, char **argv)
 	if (rtnl_talk(&xrth, &req.n, &answer) < 0)
 		exit(2);
 
-	print_spdinfo(answer, (void *)stdout);
+	new_json_obj(json);
+	print_spdinfo(answer);
+	delete_json_obj();
 
 	free(answer);
 	rtnl_close(&xrth);
@@ -1223,7 +1250,7 @@ static int xfrm_spd_setdefault(int argc, char **argv)
 	return 0;
 }
 
-int xfrm_policy_default_print(struct nlmsghdr *n, FILE *fp)
+int xfrm_policy_default_print(struct nlmsghdr *n)
 {
 	struct xfrm_userpolicy_default *up = NLMSG_DATA(n);
 	int len = n->nlmsg_len - NLMSG_SPACE(sizeof(*up));
@@ -1235,10 +1262,13 @@ int xfrm_policy_default_print(struct nlmsghdr *n, FILE *fp)
 		return -1;
 	}
 
-	fprintf(fp, "Default policies:\n");
-	fprintf(fp, " in:  %s\n", xfrm_policy_to_str(up->in));
-	fprintf(fp, " fwd: %s\n", xfrm_policy_to_str(up->fwd));
-	fprintf(fp, " out: %s\n", xfrm_policy_to_str(up->out));
+	open_json_object(NULL);
+	print_string(PRINT_FP, NULL, "Default policies:\n", NULL);
+	print_string(PRINT_ANY, "in", " in:  %s\n", xfrm_policy_to_str(up->in));
+	print_string(PRINT_ANY, "fwd", " fwd: %s\n", xfrm_policy_to_str(up->fwd));
+	print_string(PRINT_ANY, "out", " out: %s\n", xfrm_policy_to_str(up->out));
+	close_json_object();
+	fflush(stdout);
 
 	return 0;
 }
@@ -1262,7 +1292,9 @@ static int xfrm_spd_getdefault(int argc, char **argv)
 	if (rtnl_talk(&xrth, &req.n, &answer) < 0)
 		exit(2);
 
-	xfrm_policy_default_print(answer, (FILE *)stdout);
+	new_json_obj(json);
+	xfrm_policy_default_print(answer);
+	delete_json_obj();
 
 	free(answer);
 	rtnl_close(&xrth);
-- 
2.53.0

