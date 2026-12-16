Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401529;
	b=V4IbtbDU08Sz2J9SJ4s6PLaIDDrbf9lOmMNrOt/dsGiH1XyInioCh9Z5QGeJiM/ij5gi
	 hxYDmGEOEfveSQKuN5wSrHjiwIMd+HUmqD929avFQFSSkRVBcyo9k9TrYTbEM0P6fjM1t
	 FZSx4CnlIDbaC8KQE6lRgc3r32CVSBIKvFJY5f/u77RmFjtrRmkQlF7Rfbm7LiLHJsiMj
	 +T90L869+wFczXcO8vnN731paCB4WsutOKSkvNBQ6/aFH8Uzpr7RA8FyPRjJYrQfI1n1T
	 5WXlm2/dFhrPLE8HzV973xDC+7HRG07wMFtUmlN5/IwvzNbw0jn/oKQFmvSQlF+qXdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xWSbX77eQiggJhDCV+DALqU6Rfsu+x7Aio5y9aJTT3A=;
	b=CDB6idd39Yjyq/BTRkL/oD2r2R/tmGEm0INNjWR752iZZ8SRfTlSHMxaC3P0UA/5x9Jx
	 6HkR/25zfrWpdALyokf72qj/QrxlRr7jpVnoeIamxu0OBCpRnNvNmQr4kLSpwCcghDYLA
	 0vnSGOtLK/8K61RBYy0vNJbI7kUUG8mHNHvt3noX1g4PioQtL0cvE4Zv65XxAqvnNppSY
	 SbsbeGmLAmoR+7BfOkIgHNfhs6mfsoHSaPXDcl5Lk/8ArZUe6Q+Gg/3b/v05CgvTYZGcm
	 ybcMNSWFQ+Y4Z5vpflwiYIVszLZwZ11tR30iR80VrOaPP27jOpezb2Tx7+1R4HxwxSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KcrQR2Vh;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A355606A68A
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:12:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A355606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KcrQR2Vh
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso1018383b3a.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797401529; x=1798006329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWSbX77eQiggJhDCV+DALqU6Rfsu+x7Aio5y9aJTT3A=;
        b=KcrQR2VhQFfcO5yY2NcU5VZM32VMmxVGC+/eAwdC2Wn+3OkbbMXl+Bmui3dok25p2j
         MhmIls023NqUqlMlgdWWduBK2nbULS6N+CKcr5UIXS8dzrDNFXV4pSVt5/LsruUqef9H
         Y82tc0IvAvpQjG3gd7ZQ1jFObwaCRAVHmt8ZEfnRwZVYQM7M25nwO0uRK6DRTJK/YAyv
         F9QUhMBvitRhZBLfAXDqlQT29oHr1dYUTUbLpTRgb0OWsraCXL7caD66yoau0QUwyyp2
         blJ+9XEmZHMjMiO7CH1N0j4CdUUJojNYOSJ8ysdDrUGc8JU2vistypLOLAA9nKwaUXZu
         QsVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401529; x=1798006329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xWSbX77eQiggJhDCV+DALqU6Rfsu+x7Aio5y9aJTT3A=;
        b=Nu/xn0GAD17ZferhHg+QYsZxZKBc+J9XQVsVL7pM605lhGudzwFlhlU1NMKktCFe1F
         HCD1R7BCYw5qDSr1x8pA9sUsy5cIDs+NH3QDIlH5PKTbmWKEICiLtTNgr25ArXG+27Ix
         GRyVrjyX40WGcIlcTvzXh2DIM5dE4YqwuJPWt1qLtBW5xfHNqvwqfTJw0YseYM2IR0Oj
         OW71sUknOcM8sWIDszwId/jPUWTbVMXTmstdQHDn3iNoOOIVSOdma0VJDToJ9wKHnppL
         ek/8fIABeiFkFvbusmV+Cf9uGsCMQaHIoGWexW17jvqi/LzcxJEw3XwOvDr8VEAoy97B
         mSfQ==
X-Gm-Message-State: AB4q+uGMVU5xCP72VXr1rcZ4BYenvGsgijUXuznAX9jfT/p+XcVe66tw
	NSVovMnbu4RLg9Nfr+CeKU4bp/uQWejtV6b5Udnj/tPZi41+kas8lDmEe+TxMRblseIZDAKqTN6
	l6Zc9yv4=
X-Gm-Gg: AZFdTZdPFTCNYKOrGk3uW4eEHf2UT93tdc/1c3lBSsQgC+KBEuke9XiAPGf48096lZY
	IMT++t2btIS0Lq8IoSdSBUWKIQkoUtAVDOy43nEkFXoyrhd7zr7lHxPwe94j6/3GXtF15k9s8cu
	L23GGdxSse+/nw42mIVq4dHGctsEifhPLwieWXD1/pJgEFirqJrgnCUxZzU68Xx/QG9nv29UTCo
	k3k+jRpXJ3XbOjeWngXbDen05k7h5DFS+ysSB+CXX12mo4vXro+3qEjOpBPV6vb8Lg2a5U0GVxE
	kbivgot157tkidjEqy9rM/zitYBqExETb5/XVh37J04Dl3aHiFCKCRuAj9ytrU7HvptGhyLCdsI
	GUS8c8dxzmAiRRrEc/J1JVawgfZ4A7d1pPBdcGZKwFj89EAojWP8yNsE5mWWtYPlQA5CEos6GlF
	obVV3/S5DsYID8S7VAXpSNQFfQS0ifr3JboVyCYOFgblJkqJ5kN5YwW9QD/lcJ0ERqJ9C1oQL8O
	Q8GN4EsugSl9uwucNeL3wYzG0CJDQkdDA50r+PfCXXVuo4TRTu/y+LWolnmpi6aFT1H8SVniu7k
	KXHV2T2Ot33NQdoaxeGviQSd706Z7WrvzUpFioj1B8aQqWoadw8YeJSLy3yPwn8TmcFIQaUeKnb
	R1C0aWAIcGqJVCw==
X-Received: by 2002:a05:6a00:368f:b0:8dd:171c:77b9 with SMTP id d2e1a72fcca58-8f0a3421bf8mr1028913b3a.45.1797401528751;
        Tue, 15 Dec 2026 22:12:08 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f81a4sm3950754b3a.25.2026.12.15.22.12.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:12:08 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 05/17] bridge: vlan: validate VLAN ID arguments
Date: Tue, 15 Dec 2026 22:04:18 -0800
Message-ID: <20261216061203.430016-6-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216061203.430016-1-stephen@networkplumber.org>
References: <20261216061203.430016-1-stephen@networkplumber.org>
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

atoi() took "vid 5x" as VLAN 5 and "vid 10-x" as the range 10-0.

Add vlan_parse_vid_range() to parse both forms with get_vlan_id().
The open coded range tests it replaces are now unreachable.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 bridge/vlan.c | 125 ++++++++++++++++++++++----------------------------
 1 file changed, 55 insertions(+), 70 deletions(-)

diff --git a/bridge/vlan.c b/bridge/vlan.c
index ff03ac86..63362523 100644
--- a/bridge/vlan.c
+++ b/bridge/vlan.c
@@ -29,6 +29,34 @@ enum vlan_show_subject {
 
 #define VLAN_ID_LEN 9
 
+/* Parse "VID" or "VID-VID_END". A range must be increasing. vid_end is
+ * set to 0 when a single ID is given.
+ */
+static int vlan_parse_vid_range(char *arg, __u16 *vid, __u16 *vid_end)
+{
+	char *orig = strdupa(arg);	/* arg is split in place below */
+	char *p = strchr(arg, '-');
+
+	*vid_end = 0;
+	if (p)
+		*p++ = '\0';
+
+	if (get_vlan_id(vid, arg)) {
+		fprintf(stderr, "Invalid VLAN ID \"%s\"\n", orig);
+		return -1;
+	}
+
+	if (!p)
+		return 0;
+
+	if (get_vlan_id(vid_end, p) || *vid >= *vid_end) {
+		fprintf(stderr, "Invalid VLAN range \"%s\"\n", orig);
+		return -1;
+	}
+
+	return 0;
+}
+
 static void usage(void)
 {
 	fprintf(stderr,
@@ -180,18 +208,15 @@ static int vlan_modify(int cmd, int argc, char **argv)
 			NEXT_ARG();
 			d = *argv;
 		} else if (strcmp(*argv, "vid") == 0) {
-			char *p;
+			__u16 v, v_end;
 
 			NEXT_ARG();
-			p = strchr(*argv, '-');
-			if (p) {
-				*p = '\0';
-				p++;
-				vid = atoi(*argv);
-				vid_end = atoi(p);
+			if (vlan_parse_vid_range(*argv, &v, &v_end))
+				return -1;
+			vid = v;
+			if (v_end) {
+				vid_end = v_end;
 				vinfo.flags |= BRIDGE_VLAN_INFO_RANGE_BEGIN;
-			} else {
-				vid = atoi(*argv);
 			}
 		} else if (strcmp(*argv, "self") == 0) {
 			flags |= BRIDGE_FLAGS_SELF;
@@ -225,24 +250,12 @@ static int vlan_modify(int cmd, int argc, char **argv)
 		return -1;
 	}
 
-	if (vid >= 4096) {
-		fprintf(stderr, "Invalid VLAN ID \"%hu\"\n", vid);
+	if (vinfo.flags & BRIDGE_VLAN_INFO_RANGE_BEGIN &&
+	    vinfo.flags & BRIDGE_VLAN_INFO_PVID) {
+		fprintf(stderr, "pvid cannot be configured for a vlan range\n");
 		return -1;
 	}
 
-	if (vinfo.flags & BRIDGE_VLAN_INFO_RANGE_BEGIN) {
-		if (vid_end == -1 || vid_end >= 4096 || vid >= vid_end) {
-			fprintf(stderr, "Invalid VLAN range \"%hu-%hu\"\n",
-				vid, vid_end);
-			return -1;
-		}
-		if (vinfo.flags & BRIDGE_VLAN_INFO_PVID) {
-			fprintf(stderr,
-				"pvid cannot be configured for a vlan range\n");
-			return -1;
-		}
-	}
-
 	afspec = addattr_nest(&req.n, sizeof(req), IFLA_AF_SPEC);
 
 	if (flags)
@@ -294,37 +307,20 @@ static int vlan_option_set(int argc, char **argv)
 				return -1;
 			}
 		} else if (strcmp(*argv, "vid") == 0) {
-			short vid_end = -1;
-			char *p;
+			__u16 v, v_end;
 
 			NEXT_ARG();
-			p = strchr(*argv, '-');
-			if (p) {
-				*p = '\0';
-				p++;
-				vid = atoi(*argv);
-				vid_end = atoi(p);
-				if (vid >= vid_end || vid_end >= 4096) {
-					fprintf(stderr, "Invalid VLAN range \"%hu-%hu\"\n",
-						vid, vid_end);
-					return -1;
-				}
-			} else {
-				vid = atoi(*argv);
-			}
-			if (vid >= 4096) {
-				fprintf(stderr, "Invalid VLAN ID \"%hu\"\n",
-					vid);
+			if (vlan_parse_vid_range(*argv, &v, &v_end))
 				return -1;
-			}
+			vid = v;
 
 			vinfo.flags = BRIDGE_VLAN_INFO_ONLY_OPTS;
 			vinfo.vid = vid;
 			addattr_l(&req.n, sizeof(req), BRIDGE_VLANDB_ENTRY_INFO,
 				  &vinfo, sizeof(vinfo));
-			if (vid_end != -1)
+			if (v_end)
 				addattr16(&req.n, sizeof(req),
-					  BRIDGE_VLANDB_ENTRY_RANGE, vid_end);
+					  BRIDGE_VLANDB_ENTRY_RANGE, v_end);
 		} else if (strcmp(*argv, "state") == 0) {
 			char *endptr;
 			int state;
@@ -413,7 +409,6 @@ static int vlan_global_option_set(int argc, char **argv)
 		.bvm.family = PF_BRIDGE,
 	};
 	struct rtattr *afspec;
-	short vid_end = -1;
 	char *d = NULL;
 	short vid = -1;
 	__u64 val64;
@@ -435,33 +430,17 @@ static int vlan_global_option_set(int argc, char **argv)
 				return -1;
 			}
 		} else if (strcmp(*argv, "vid") == 0) {
-			char *p;
+			__u16 v, v_end;
 
 			NEXT_ARG();
-			p = strchr(*argv, '-');
-			if (p) {
-				*p = '\0';
-				p++;
-				vid = atoi(*argv);
-				vid_end = atoi(p);
-				if (vid >= vid_end || vid_end >= 4096) {
-					fprintf(stderr, "Invalid VLAN range \"%hu-%hu\"\n",
-						vid, vid_end);
-					return -1;
-				}
-			} else {
-				vid = atoi(*argv);
-			}
-			if (vid >= 4096) {
-				fprintf(stderr, "Invalid VLAN ID \"%hu\"\n",
-					vid);
+			if (vlan_parse_vid_range(*argv, &v, &v_end))
 				return -1;
-			}
+			vid = v;
 			addattr16(&req.n, sizeof(req), BRIDGE_VLANDB_GOPTS_ID,
 				  vid);
-			if (vid_end != -1)
+			if (v_end)
 				addattr16(&req.n, sizeof(req),
-					  BRIDGE_VLANDB_GOPTS_RANGE, vid_end);
+					  BRIDGE_VLANDB_GOPTS_RANGE, v_end);
 		} else if (strcmp(*argv, "mcast_snooping") == 0) {
 			NEXT_ARG();
 			if (get_u8(&val8, *argv, 0))
@@ -1111,6 +1090,7 @@ static int print_vlan_rtm_global_filter(struct nlmsghdr *n, void *arg)
 static int vlan_show(int argc, char **argv, int subject)
 {
 	char *filter_dev = NULL;
+	__u16 vid;
 	int ret = 0;
 
 	while (argc > 0) {
@@ -1123,7 +1103,9 @@ static int vlan_show(int argc, char **argv, int subject)
 			NEXT_ARG();
 			if (filter_vlan)
 				duparg("vid", *argv);
-			filter_vlan = atoi(*argv);
+			if (get_vlan_id(&vid, *argv))
+				invarg("invalid VLAN ID", *argv);
+			filter_vlan = vid;
 		}
 		argc--; argv++;
 	}
@@ -1229,6 +1211,7 @@ static int vlan_global_show(int argc, char **argv)
 	__u32 dump_flags = BRIDGE_VLANDB_DUMPF_GLOBAL;
 	int ret = 0, subject = VLAN_SHOW_VLAN;
 	char *filter_dev = NULL;
+	__u16 vid;
 
 	while (argc > 0) {
 		if (strcmp(*argv, "dev") == 0) {
@@ -1240,7 +1223,9 @@ static int vlan_global_show(int argc, char **argv)
 			NEXT_ARG();
 			if (filter_vlan)
 				duparg("vid", *argv);
-			filter_vlan = atoi(*argv);
+			if (get_vlan_id(&vid, *argv))
+				invarg("invalid VLAN ID", *argv);
+			filter_vlan = vid;
 		}
 		argc--; argv++;
 	}
-- 
2.53.0

