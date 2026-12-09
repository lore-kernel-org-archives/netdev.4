Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809127;
	b=At7TCGHowNwfGz6K5mTNBSqf8HuHy+e/ycZgxeCJgfQfcNM7M6aKKUxHoSpwxwFvsnb/
	 j0Qrd278ZqcJ1CereNsOau8btAYhO36gedIa1hUfjrQx9O0x/YPhtypkFKx9uX1IJFW0G
	 FB9L0OVgOmwS7tCH4KarOkJbaW11WoFS9zuTQyeG6aTPD7CR+ggWitnVHvl9pgcHXI9i5
	 gFIheMfh1kGqv2oigerQo2ScuBKobxEtuAWwkpshpVtsvMidJLj8VEyyX6pLV7GbRULN4
	 YoEMn4WmanB/+lV/05wcHa6MkFCxK7u8wdWBOn6iQDWAMY2oLypLs6rW8MGwPWZyjuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809127;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=O5pwiWZLqdlvl6fYQx6NgAC6xBuCJKFweekP7p7+bTs=;
	b=Rps2FroeXNeHzFnwt9+Wbz7koS2volEy6mmc7y1QmNyKoIYa+CiQAFs+aE8rME9yFUSD
	 Ckmnaav/9J9pflsGUn5wBHE9KAMTB226p43wGq8EbQF4sko/Vh0yWUX8eJp5psAgS3lHd
	 p9RcTrdTDbp+mbArD7etRjxHtZCXgWsWr0HrrVl4yZwj2mIXuwXBEmOSV3nVNWjSBWAWx
	 OpQPDyz10BzMep7dz5l0WnBuRRJ3dpqSjb3zYX6cVN1/NqyANAfjMg+Oq+R7/h7tThgUo
	 V7xeLLZZvBZU2NqhMLcQru/aiq8hE874pdG6pKyKbLynVmsvv206F0Ip7l0V/EinQig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Jl8/Pj8j";
	arc=none smtp.remote-ip=95.215.58.77
Received: from mta1.migadu.com (out-77.mta1.migadu.com [95.215.58.77])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB6F606A689
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 09:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB6F606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Jl8/Pj8j
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=798Xyj5mYwl7dElRIdviPwdbxd/sqtiD4Il0WzQq+gw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796809124; v=1; x=1797413924;
 b=Jl8/Pj8jJOjXFr8WAfiB0pJvaX/+pMZj0Mo6Fwp2sxeIbbXCDSQY/aayHlN1xcg0RAJLTzq6
 ZQ9TmhXj5sog0tvruEyWa6mSWKRzk7gXdD8mbekJeqyeSFtcbNLiZsPdXGZL8DNP7xs4IACsWMP
 lQPcyylt3asUGrVgM+exXtjw=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 5bd9c0d42cc64523;
	Wed, 09 Dec 2026 09:38:44 +0000
X-Mizu-Trace-ID: 5bd9c0d42cc64523
X-Migadu-Flow: FLOW_OUT
From: Hangbin Liu <hangbin.liu@linux.dev>
Date: Wed, 09 Dec 2026 17:38:32 +0800
Subject: [PATCH iproute2-next RFC] ip: lwtunnel: add OAM flag support for
 seg6
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-srv6_oam-v1-1-f546d30925a1@kylinos.cn>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBA0auEWRtIAwbjVvAAbouUtBl1BJMyk
 5ZC6d0bdfnh8VcQZEKBs1qBcSahnGo0BwXDK6Qnaoq1wRrrGmu8Fp5dl8NHx6M5OR986CNC5SP
 jg5bfqgUaOU8FrU64FHW7XuD+JzL1bxzKdwnbtgOQ3cSafwAAAA==
X-Change-ID: 20261209-srv6_oam-d50869a9abde
To: David Ahern <dsahern@kernel.org>, 
 Andrea Mayer <andrea.mayer@uniroma2.it>, 
 Andrea Mayer <andrea@common-net.org>
Cc: Hangbin Liu <hangbin.liu@linux.dev>, netdev@vger.kernel.org, 
 Hangbin Liu <liuhangbin@kylinos.cn>
X-Mailer: b4 0.16.0

From: Hangbin Liu <liuhangbin@kylinos.cn>

Add an optional oam keyword to encap seg6 routes to set the OAM flag
in the Segment Routing Header, as defined in RFC 9259. SRv6 endpoints
can use the flag to select packets for telemetry.

Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
 include/uapi/linux/seg6.h |  1 +
 ip/iproute.c              |  2 +-
 ip/iproute_lwtunnel.c     | 15 ++++++++++++---
 man/man8/ip-route.8.in    | 10 ++++++++++
 4 files changed, 24 insertions(+), 4 deletions(-)

diff --git a/include/uapi/linux/seg6.h b/include/uapi/linux/seg6.h
index e888b002b6ed..c5c25245897f 100644
--- a/include/uapi/linux/seg6.h
+++ b/include/uapi/linux/seg6.h
@@ -45,6 +45,7 @@ struct ipv6_sr_hdr {
 #define SR6_TLV_HMAC		5
 
 #define sr_has_hmac(srh) ((srh)->flags & SR6_FLAG1_HMAC)
+#define sr_has_oam(srh) ((srh)->flags & SR6_FLAG1_OAM)
 
 struct sr6_tlv {
 	__u8 type;
diff --git a/ip/iproute.c b/ip/iproute.c
index ce7c9ef28699..11c299c3f90f 100644
--- a/ip/iproute.c
+++ b/ip/iproute.c
@@ -100,7 +100,7 @@ static void usage(void)
 		"FEATURES := ecn\n"
 		"ENCAPTYPE := [ mpls | ip | ip6 | seg6 | seg6local | rpl | ioam6 | xfrm ]\n"
 		"ENCAPHDR := [ MPLSLABEL | SEG6HDR | SEG6LOCAL | IOAM6HDR | XFRMINFO ]\n"
-		"SEG6HDR := [ mode SEGMODE ] segs ADDR1,ADDRi,ADDRn [hmac HMACKEYID] [cleanup]\n"
+		"SEG6HDR := [ mode SEGMODE ] [ oam ] segs ADDR1,ADDRi,ADDRn [hmac HMACKEYID] [cleanup]\n"
 		"           [ lookup TABLEID ]\n"
 		"SEGMODE := [ encap | encap.red | inline | l2encap | l2encap.red ]\n"
 		"SEG6LOCAL := action ACTION [ OPTIONS ] [ count ]\n"
diff --git a/ip/iproute_lwtunnel.c b/ip/iproute_lwtunnel.c
index 9a1e747c6951..e3657d0335ff 100644
--- a/ip/iproute_lwtunnel.c
+++ b/ip/iproute_lwtunnel.c
@@ -120,6 +120,9 @@ static void print_srh(FILE *fp, struct ipv6_sr_hdr *srh)
 	else
 		fprintf(fp, "] ");
 
+	if (sr_has_oam(srh))
+		print_bool(PRINT_ANY, "oam", "oam ", true);
+
 	if (sr_has_hmac(srh)) {
 		unsigned int offset = ((srh->hdrlen + 1) << 3) - 40;
 		struct sr6_tlv_hmac *tlv;
@@ -128,6 +131,7 @@ static void print_srh(FILE *fp, struct ipv6_sr_hdr *srh)
 		print_0xhex(PRINT_ANY, "hmac",
 			    "hmac %llX ", ntohl(tlv->hmackeyid));
 	}
+
 }
 
 static const char *seg6_mode_types[] = {
@@ -904,7 +908,8 @@ void lwt_print_encap(FILE *fp, struct rtattr *encap_type,
 	close_json_object();
 }
 
-static struct ipv6_sr_hdr *parse_srh(char *segbuf, int hmac, bool encap)
+static struct ipv6_sr_hdr *parse_srh(char *segbuf, int hmac, bool encap,
+				     __u8 flags)
 {
 	struct ipv6_sr_hdr *srh;
 	int nsegs = 0;
@@ -934,6 +939,7 @@ static struct ipv6_sr_hdr *parse_srh(char *segbuf, int hmac, bool encap)
 	srh->type = 4;
 	srh->segments_left = nsegs - 1;
 	srh->first_segment = nsegs - 1;
+	srh->flags |= flags;
 
 	if (hmac)
 		srh->flags |= SR6_FLAG1_HMAC;
@@ -973,6 +979,7 @@ static int parse_encap_seg6(struct rtattr *rta, size_t len, int *argcp,
 	__u32 lookup = 0;
 	int encap = -1;
 	__u32 hmac = 0;
+	__u8 flags = 0;
 	int ret = -1;
 	int srhlen;
 
@@ -1021,13 +1028,15 @@ static int parse_encap_seg6(struct rtattr *rta, size_t len, int *argcp,
 			/* note that table 0 is considered an invalid value */
 			if (rtnl_rttable_a2n(&lookup, *argv) || !lookup)
 				invarg("\"lookup\" value is invalid\n", *argv);
+		} else if (strcmp(*argv, "oam") == 0) {
+			flags |= SR6_FLAG1_OAM;
 		} else {
 			break;
 		}
 		argc--; argv++;
 	}
 
-	srh = parse_srh(segbuf, hmac, encap);
+	srh = parse_srh(segbuf, hmac, encap, flags);
 	if (srh == NULL)
 		goto out;
 	srhlen = (srh->hdrlen + 1) << 3;
@@ -1595,7 +1604,7 @@ static int parse_encap_seg6local(struct rtattr *rta, size_t len, int *argcp,
 		int srhlen;
 
 		srh = parse_srh(segbuf, hmac,
-				action == SEG6_LOCAL_ACTION_END_B6_ENCAP);
+				action == SEG6_LOCAL_ACTION_END_B6_ENCAP, 0);
 		srhlen = (srh->hdrlen + 1) << 3;
 		ret = rta_addattr_l(rta, len, SEG6_LOCAL_SRH, srh, srhlen);
 		free(srh);
diff --git a/man/man8/ip-route.8.in b/man/man8/ip-route.8.in
index 1e6042c427ff..5cfb7bfa7dda 100644
--- a/man/man8/ip-route.8.in
+++ b/man/man8/ip-route.8.in
@@ -243,6 +243,7 @@ throw " | " unreachable " | " prohibit " | " blackhole " | " nat " ]"
 .B seg6
 .BR mode " [ "
 .BR encap " | " encap.red " | " inline " | " l2encap " | " l2encap.red " ] ["
+.BR oam " ] ["
 .B tunsrc
 .IR ADDRESS " ]"
 .B segs
@@ -909,6 +910,15 @@ applying the reduced segment list. When there is only one segment
 and the HMAC is not present, the SRH is omitted.
 .sp
 
+.B oam
+- Set the OAM flag in the Segment Routing Header (SRH). With
+.B encap.red
+or
+.BR l2encap.red ,
+the kernel may omit the SRH when there is a single segment and no HMAC.
+In that case the packet carries no OAM flag.
+.sp
+
 .B tunsrc
 .I ADDRESS
 - IPv6 address of the tunnel source (outer header), not used with inline mode.

---
base-commit: 06b62d179bbb5b62cba965dcda48a613dbc59416
change-id: 20261209-srv6_oam-d50869a9abde

Best regards,
--  
Hangbin Liu <liuhangbin@kylinos.cn>

