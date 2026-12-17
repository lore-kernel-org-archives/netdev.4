Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531450;
	b=zw5f4vhpOpu7/teRoKm7I5U0yTe2ej+4XUIyOo3lsacYibINI6ZtpCw5xqPtVcCIWerW
	 RxSIjG0+GS7jUKhM3J1V54sAsNxYMDz1tLBZeAV468P5eimeZnTEGA2lgbH/XsD0RTn4t
	 io6r775BjhgA5vNefCGksU15PSFxfUCWU665mMY8i3pfS8uF9SBFf1ntMJZ7Ew22Wsi55
	 KdqGryHU5Xvn5t+PciUGdHhvZztQnyABQW6/AXFDZtl41hJf+XDFemxYykOt4uD/L1yJV
	 bcagz8Iq7zd5+uSV6cFNdrB0sxufIIDF+khjySIRBzes/rrfSJD+O0BmzV1MhwSvNsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ao5XOFgLTVeGcvMnmblU1GBfpeMVGj1EqqvmTbrIUwQ=;
	b=dfRGbbi04SnxRErYVgfj1pckZph489H6HBjmhJFQwi15x6GySV7QGGBCj18pFNK/AZ8A
	 stZQj+0W4kDxP2hNE0PdcUEh6sMU0Q4Dcig6+kRu2hxg8q7Y+G0l0kdBwsceOnUck7DO9
	 PY3TzQd+VCUAdsWPZgwyhURPf2stdwKNTrYuD0/sqfN4zFuZMmWc5z01Bbu6G4AXn2Dbz
	 /z0JmyS0mIdtf55U3KCoCLqEOLAVxrbCyoxNiQQZVcjZQHlSe0MpayamXNJ5xo7zK7It9
	 T5TOvd4yXhF0FD/rezbPNm4Ac4bAAAzDuKt377ksY2Yva7m0Wwu31e8YITlz4P1MpWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PNl5DOZX;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3DDB606A684
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3DDB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PNl5DOZX
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b955c296b6so553498a91.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:17:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797531449; x=1798136249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ao5XOFgLTVeGcvMnmblU1GBfpeMVGj1EqqvmTbrIUwQ=;
        b=PNl5DOZX08HV48CBEa6/qss0L0PXRGuofN8gZxw9d2N6QAAtmw9QsNNQ/mi+jgxNnt
         myDC6nSL1cMLga5gEdz/2f1+0kQ+TnrVTFwafCqwwYxLHwN1sSHZKMHhN2ZZboqp6AIF
         95q78RRwDkL7SIcleYkxTcn9oR38UrmmkD8nV1Rne52XeLkbH3+h5yZKto03Mn3qYipB
         rmp8OS1OuWJPOUtJ8dVrJYLXqy7oFpxHHEhE6A5XmKJ2KagFJ4BIuUMcOuJ0GZUU54y8
         RbeEdJS/NIz7sTw4GsJdbxceIWY9O7n5TQaPo079cpN8FtXVVKktPkUnHM4SRwTb8VaN
         UryA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531449; x=1798136249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ao5XOFgLTVeGcvMnmblU1GBfpeMVGj1EqqvmTbrIUwQ=;
        b=26WtwE2EH/8DJGz9KPmeOa3P6EcvenSxQYxJs5JVS7MmXXla8HAeMdmRile6m4WUHG
         KRXIEJrWYm4BIqG5km1eo/7OrcaJ0vrMG0eXms7q33Gb2eu4VYNTn0jECVyXi7Mtl3R8
         IrWSwSzmFeq5T/6UQQjkqG69bt4HuSxGnKQRsaae5uA5A0Z2HanOmvaqw0EIlIVjJ1Tc
         dCYtQT72ie2SuUD6KgG+y/4v6lOiz+PswxtwJxuqJLfR4sg/BfMu2wPc/H79p22C69cU
         ddm2QX4mIYx1dTDQ5wd7RCuyufdQ7ZyWRlAqYG746Fd83pmknHJrh/dNkKpV7oLxRQe/
         AV1g==
X-Gm-Message-State: AB4q+uG64do2pQ0eKzpg2d2t8AHDtfZllA8yGm6Mw3y5mdkkrDCEi2kW
	Et0PmCh9WqNvD2gB4O7uteN+N8xG6FsRgI5Nc7cxrymbY5ST6IEqd5YqLsdR/XJcCDx5DrVkmc5
	+98yf
X-Gm-Gg: AZFdTZfJJTvZnquCeMyZCutqBiA/jY1rRWPNCiawJYAOy1nvzew6aRZPFx2lLgioQsh
	X6WHs+4eh1t6x1uN4dCgjpSNw5BudM0HNlShupj54iSams4YBpNvB07UCxH6V1wBtIzNMJq/O4V
	DzL7pZbO+Cbl+qeyFA8Yw2WgEbTXvh8p0GXt8XTPI/P1RxVnftGtkRrn9KOqZnkN6vMJWNkmRSc
	2D6uXF3QjB9b0IWJa6AWiGBlJrpyYVqghIr5tjRwZTCpLW7gItvumaMgtnZ5I1JxA1Lxpa0tSyx
	o/YtegEMUq8U422igqP7rnofJOtNJ7XpZHjJfn2IApZNSvbZcIQo7F8nGec2PFHgwfWpfuMrB/Y
	bH5gQRAr2kFVGMcddo/C+CkIDoiDpv0nCR+33mT5KIKNq5vC/T7cIxujX5U5F9TXNHPbBupo+4T
	/McbdNlGAHWg+dlyNz6S9t/gWMvJiuiD8YP0cFHwGcd8naRFPzYxyEKeYJTX+Plmofcsfah3D6G
	Eg3mpnAzNOlpYAF14zPj32X6X2HRNSXysO8qaF/6+M5+Ojt9liI4ClNmSC/nCUl+TQ2h6ZpCP3W
	jWJxsLTW/jWUkW/H9ztFF6OINJjwrrVXpP+FmpCEcoL8N5SU7C+OaYe9wQZ8ppogBT0cWDhJnAy
	lqOwXxIxZD0dvtw==
X-Received: by 2002:a17:90b:55cb:b0:3b5:6f17:c2f1 with SMTP id 98e67ed59e1d1-3b97013dd4emr2091074a91.63.1797531449150;
        Thu, 17 Dec 2026 10:17:29 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b958b0cc91sm9255114a91.12.2026.12.17.10.17.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:17:28 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 08/10] ip xfrm: wrap state list/get/sadinfo in JSON context
Date: Thu, 17 Dec 2026 10:15:49 -0800
Message-ID: <20261217181719.309782-9-stephen@networkplumber.org>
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

Wrap each record in open_json_object(NULL)/close_json_object() in
__do_xfrm_state_print; Deleted/Updated/Expired markers go through
print_null so they surface as JSON booleans. print_sadinfo grows
a nested "buckets" object and no longer takes fp. The list, get,
and sad_getinfo command paths call new_json_obj/delete_json_obj
around their dump or talk.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 ip/xfrm_state.c | 77 +++++++++++++++++++++++++++++--------------------
 1 file changed, 46 insertions(+), 31 deletions(-)

diff --git a/ip/xfrm_state.c b/ip/xfrm_state.c
index a67f9c86..35b54526 100644
--- a/ip/xfrm_state.c
+++ b/ip/xfrm_state.c
@@ -1011,12 +1011,14 @@ static int __do_xfrm_state_print(struct nlmsghdr *n, void *arg, bool nokeys)
 	if (xsinfo && !xfrm_state_filter_match(xsinfo))
 		return 0;
 
+	open_json_object(NULL);
+
 	if (n->nlmsg_type == XFRM_MSG_DELSA)
-		fprintf(fp, "Deleted ");
+		print_null(PRINT_ANY, "deleted", "Deleted ", NULL);
 	else if (n->nlmsg_type == XFRM_MSG_UPDSA)
-		fprintf(fp, "Updated ");
+		print_null(PRINT_ANY, "updated", "Updated ", NULL);
 	else if (n->nlmsg_type == XFRM_MSG_EXPIRE)
-		fprintf(fp, "Expired ");
+		print_null(PRINT_ANY, "expired", "Expired ", NULL);
 
 	if (n->nlmsg_type == XFRM_MSG_DELSA)
 		rta = XFRMSID_RTA(xsid);
@@ -1032,10 +1034,12 @@ static int __do_xfrm_state_print(struct nlmsghdr *n, void *arg, bool nokeys)
 
 		if (!tb[XFRMA_SA]) {
 			fprintf(stderr, "Buggy XFRM_MSG_DELSA: no XFRMA_SA\n");
+			close_json_object();
 			return -1;
 		}
 		if (RTA_PAYLOAD(tb[XFRMA_SA]) < sizeof(*xsinfo)) {
 			fprintf(stderr, "Buggy XFRM_MSG_DELPOLICY: too short XFRMA_POLICY len\n");
+			close_json_object();
 			return -1;
 		}
 		xsinfo = RTA_DATA(tb[XFRMA_SA]);
@@ -1044,13 +1048,16 @@ static int __do_xfrm_state_print(struct nlmsghdr *n, void *arg, bool nokeys)
 	xfrm_state_info_print(xsinfo, tb, fp, NULL, NULL, nokeys);
 
 	if (n->nlmsg_type == XFRM_MSG_EXPIRE) {
-		fprintf(fp, "\t");
-		fprintf(fp, "hard %u", xexp->hard);
-		fprintf(fp, "%s", _SL_);
+		print_string(PRINT_FP, NULL, "\t", NULL);
+		print_uint(PRINT_ANY, "hard", "hard %u", xexp->hard);
+		print_nl();
 	}
 
+	close_json_object();
+
 	if (oneline)
-		fprintf(fp, "\n");
+		print_string(PRINT_FP, NULL, "\n", NULL);
+	fflush(fp);
 
 	return 0;
 }
@@ -1133,10 +1140,13 @@ static int xfrm_state_get_or_delete(int argc, char **argv, int delete)
 		if (rtnl_talk(&xrth, &req.n, &answer) < 0)
 			exit(2);
 
+		new_json_obj(json);
 		if (xfrm_state_print(answer, (void *)stdout) < 0) {
 			fprintf(stderr, "An error :-)\n");
+			delete_json_obj();
 			exit(1);
 		}
+		delete_json_obj();
 
 		free(answer);
 	}
@@ -1351,10 +1361,13 @@ static int xfrm_state_list_or_deleteall(int argc, char **argv, int deleteall)
 
 		rtnl_filter_t dump_filter = nokeys ?
 				xfrm_state_print_nokeys : xfrm_state_print;
+		new_json_obj(json);
 		if (rtnl_dump_filter(&xrth, dump_filter, stdout) < 0) {
 			fprintf(stderr, "Dump terminated\n");
+			delete_json_obj();
 			exit(1);
 		}
+		delete_json_obj();
 	}
 
 	rtnl_close(&xrth);
@@ -1364,10 +1377,10 @@ static int xfrm_state_list_or_deleteall(int argc, char **argv, int deleteall)
 
 static int print_sadinfo(struct nlmsghdr *n, void *arg)
 {
-	FILE *fp = (FILE *)arg;
 	__u32 *f = NLMSG_DATA(n);
 	struct rtattr *tb[XFRMA_SAD_MAX+1];
 	struct rtattr *rta;
+	struct xfrmu_sadhinfo *si = NULL;
 	int len = n->nlmsg_len;
 
 	len -= NLMSG_LENGTH(sizeof(__u32));
@@ -1379,34 +1392,34 @@ static int print_sadinfo(struct nlmsghdr *n, void *arg)
 	rta = XFRMSAPD_RTA(f);
 	parse_rtattr(tb, XFRMA_SAD_MAX, rta, len);
 
-	if (tb[XFRMA_SAD_CNT]) {
-		__u32 cnt;
-
-		fprintf(fp, "\t SAD");
-		cnt = rta_getattr_u32(tb[XFRMA_SAD_CNT]);
-		fprintf(fp, " count %u", cnt);
-	} else {
-		fprintf(fp, "BAD SAD info returned\n");
+	if (!tb[XFRMA_SAD_CNT]) {
+		fprintf(stderr, "BAD SAD info returned\n");
 		return -1;
 	}
 
-	if (show_stats) {
-		if (tb[XFRMA_SAD_HINFO]) {
-			struct xfrmu_sadhinfo *si;
-
-			if (RTA_PAYLOAD(tb[XFRMA_SAD_HINFO]) < sizeof(*si)) {
-				fprintf(fp, "BAD SAD length returned\n");
-				return -1;
-			}
-
-			si = RTA_DATA(tb[XFRMA_SAD_HINFO]);
-			fprintf(fp, " (buckets ");
-			fprintf(fp, "count %d", si->sadhcnt);
-			fprintf(fp, " Max %d", si->sadhmcnt);
-			fprintf(fp, ")");
+	if (show_stats && tb[XFRMA_SAD_HINFO]) {
+		if (RTA_PAYLOAD(tb[XFRMA_SAD_HINFO]) < sizeof(*si)) {
+			fprintf(stderr, "BAD SAD length returned\n");
+			return -1;
 		}
+		si = RTA_DATA(tb[XFRMA_SAD_HINFO]);
+	}
+
+	open_json_object(NULL);
+	print_string(PRINT_FP, NULL, "\t SAD", NULL);
+	print_uint(PRINT_ANY, "count", " count %u",
+		   rta_getattr_u32(tb[XFRMA_SAD_CNT]));
+
+	if (si) {
+		open_json_object("buckets");
+		print_string(PRINT_FP, NULL, " (buckets", NULL);
+		print_int(PRINT_ANY, "count", " count %d", si->sadhcnt);
+		print_int(PRINT_ANY, "max", " Max %d", si->sadhmcnt);
+		print_string(PRINT_FP, NULL, ")", NULL);
+		close_json_object();
 	}
-	fprintf(fp, "\n");
+	print_nl();
+	close_json_object();
 
 	return 0;
 }
@@ -1431,7 +1444,9 @@ static int xfrm_sad_getinfo(int argc, char **argv)
 	if (rtnl_talk(&xrth, &req.n, &answer) < 0)
 		exit(2);
 
+	new_json_obj(json);
 	print_sadinfo(answer, (void *)stdout);
+	delete_json_obj();
 
 	free(answer);
 	rtnl_close(&xrth);
-- 
2.53.0

