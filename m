Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832595;
	b=F/9vXRyfBQ0CWfAVE1m1386FHFohdAG6/qiOSenFcIIjKp8LL3zz6d1Bs4KffX4lmBvm
	 5F38m9Of+zH9TJ2VHBnHSO7tG+uRvkoNGg3S+blJvyEN2icbIDWq9GyY7uOghxFWDZbXQ
	 je3ErkaPB9GJVcjnuIKUPpalpJBn3QNPTbkePUX1+rSYaCindz8OyzazGI99YwbAs8m3J
	 nPBd9Gt5EZ+punmQNcrYoXijTPCSGMcjIB/lvvtAa+PCp6+xGcK8eM7tcp9Slx3Cq7SAc
	 MDOfr+VETmCFCFDGKttmxVqm1fks3Bkl+jGii3eW1MUuBKAffGVmrckpusZ/0HKRkMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832595;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pvTDaicVGCr8WywPRTVdll9iWtahH+mcfYGZLBIJVfY=;
	b=ITMp8WSL3TfPhJwi8cHBeXD3goR26up772nPY3u6PJUAh5ltDgtNWx8cPA0muubXQpem
	 g+u5Pu/BUw1D5U8uWtwDodxd9DR8GfVug4LC/sl4MenSNP1S5AF97olYbqbfix8zJU2kd
	 ln7+JGLjmELq8DUr91WpQ19LhZwIQ0BK3d8R98aeLMLekhHo1vcZh0G0Qyi4gaeCABaMB
	 Px9fAPVN29TMoYn509a2EY2P1LzhtX4jYv6S8eA98wKWUqTcZamDJbiTjPSCZ1r05+8fM
	 4fZDfupllRetd/eikaT23P2hRuk1eA4Uw26vucib0wJEE4D4pqiKC8zVs2rmwxgc6TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=EBJ8iH3B;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56AD606A335
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 16:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E56AD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=EBJ8iH3B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796832593; bh=BJdr8FyADh+RZqQMTtBXBK9DTojrRebPrMy6LnMvxhU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=EBJ8iH3BT7r2ACLEY+XnS2TOcKGxX42JPROxRFR714EBQUhGtDoPMeuiWTpl/Sxsu
	 i2xqnVZZhd/wy9NIS4bcLg+Hi8KjDPrp8YoOsEClDsQyduDuVBVcRbbyMI63rV5Hly
	 1XuDmyV/CUH24Wb5q3wyASjb+eAlcsQ0+wAWJM+MzmZTOfIeUcCGMSeY03VbZbYgae
	 DvbFxdd+1ONQTe1mDKUmKz2b/xgDzIWiKx40zvavvRChbiTrQQP3nJyWx8QGGji42A
	 TEgADNJQ0IZRMlh0sSJjnibmkXYTnbhNDdpgmPtfkMCopw2uuWQvmKZDguvgC6KkZd
	 1Dc0tTo7ZfO8A==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 797A744C00DD;
	Wed,  9 Dec 2026 17:09:53 +0100 (CET)
From: Alexandre Cassen <acassen@corp.free.fr>
To: David Ahern <dsahern@kernel.org>
Cc: Stephen Hemminger <stephen@networkplumber.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	netdev@vger.kernel.org
Subject: [PATCH iproute2-next v2 2/2] flower: support the GTP-U TEID key
Date: Wed,  9 Dec 2026 17:09:46 +0100
Message-ID: <20261209160948.275391-3-acassen@corp.free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209160948.275391-1-acassen@corp.free.fr>
References: <20261209160948.275391-1-acassen@corp.free.fr>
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

RSS can't spread GTP-U traffic between a few endpoints. Add the flower
key for the GTP-U TEID with an optional mask. One rule then steers a
block of TEIDs:

  tc filter add dev eth0 ingress protocol ip flower skip_sw \
      ip_proto udp dst_port 2152 gtpu_teid 0x40000000/0xc0000000 \
      action skbedit queue_mapping 1 skip_sw

The kernel requires UDP destination port 2152.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 man/man8/tc-flower.8 | 11 +++++++++++
 tc/f_flower.c        | 26 ++++++++++++++++++++++++--
 tc/tc_util.c         | 12 ++++++++++++
 tc/tc_util.h         |  2 ++
 4 files changed, 49 insertions(+), 2 deletions(-)

diff --git a/man/man8/tc-flower.8 b/man/man8/tc-flower.8
index 3f8ba465..fd7483c5 100644
--- a/man/man8/tc-flower.8
+++ b/man/man8/tc-flower.8
@@ -56,6 +56,8 @@ flower \- flow based traffic control filter
 .IR TTL " | "
 .B l2tpv3_sid
 .IR LSID " | "
+.B gtpu_teid
+.IR MASKED_TEID " | "
 .BR ip_proto " { " tcp " | " udp " | " sctp " | " icmp " | " icmpv6 " | " l2tp " | "
 .IR IP_PROTO " } | "
 .B ip_tos
@@ -323,6 +325,15 @@ Match on L2TPv3 session id field transported over IPv4 or IPv6.
 .I LSID
 is an unsigned 32 bit value in decimal format.
 .TP
+.BI gtpu_teid " MASKED_TEID"
+Match on the TEID of the GTP-U header in the packet as received.
+.I MASKED_TEID
+is an unsigned 32 bit value in decimal or in hexadecimal with a 0x prefix.
+A mask may be optionally provided by following the value with a slash and
+then the mask. If the mask is missing then a match on all bits is assumed.
+The kernel requires
+.BR "ip_proto udp" " and " "dst_port 2152" .
+.TP
 .BI ip_proto " IP_PROTO"
 Match on layer four protocol.
 .I IP_PROTO
diff --git a/tc/f_flower.c b/tc/f_flower.c
index 6fc2c6a1..e734b0ec 100644
--- a/tc/f_flower.c
+++ b/tc/f_flower.c
@@ -74,6 +74,7 @@ static void explain(void)
 		"			mpls_ttl TTL |\n"
 		"			spi SPI-INDEX  |\n"
 		"			l2tpv3_sid LSID |\n"
+		"			gtpu_teid MASKED-TEID |\n"
 		"			dst_ip PREFIX |\n"
 		"			src_ip PREFIX |\n"
 		"			dst_port PORT-NUMBER |\n"
@@ -292,7 +293,7 @@ static int flower_parse_u16(char *str, int value_type, int mask_type,
 }
 
 static int flower_parse_u32(char *str, int value_type, int mask_type,
-			    struct nlmsghdr *n)
+			    struct nlmsghdr *n, bool be)
 {
 	__u32 value, mask;
 	char *slash;
@@ -311,6 +312,10 @@ static int flower_parse_u32(char *str, int value_type, int mask_type,
 		mask = UINT32_MAX;
 	}
 
+	if (be) {
+		value = htonl(value);
+		mask = htonl(mask);
+	}
 	addattr32(n, MAX_MSG, value_type, value);
 	addattr32(n, MAX_MSG, mask_type, mask);
 
@@ -322,7 +327,7 @@ static int flower_parse_ct_mark(char *str, struct nlmsghdr *n)
 	return flower_parse_u32(str,
 				TCA_FLOWER_KEY_CT_MARK,
 				TCA_FLOWER_KEY_CT_MARK_MASK,
-				n);
+				n, false);
 }
 
 static int flower_parse_ct_zone(char *str, struct nlmsghdr *n)
@@ -2079,6 +2084,20 @@ static int flower_parse_opt(const struct filter_util *qu, char *handle,
 			ret = flower_parse_spi(*argv, ip_proto, n);
 			if (ret < 0)
 				return -1;
+		} else if (!strcmp(*argv, "gtpu_teid")) {
+			NEXT_ARG();
+			if (ip_proto != IPPROTO_UDP) {
+				fprintf(stderr,
+					"Can't set \"gtpu_teid\" if ip_proto isn't udp\n");
+				return -1;
+			}
+			ret = flower_parse_u32(*argv, TCA_FLOWER_KEY_GTPU_TEID,
+					       TCA_FLOWER_KEY_GTPU_TEID_MASK, n,
+					       true);
+			if (ret < 0) {
+				fprintf(stderr, "Illegal \"gtpu_teid\"\n");
+				return -1;
+			}
 		} else if (matches(*argv, "arp_tip") == 0) {
 			NEXT_ARG();
 			ret = flower_parse_arp_ip_addr(*argv, eth_type,
@@ -3236,6 +3255,9 @@ static int flower_print_opt(const struct filter_util *qu, FILE *f,
 			   rta_getattr_be32(attr));
 	}
 
+	print_masked_be32("gtpu_teid", tb[TCA_FLOWER_KEY_GTPU_TEID],
+			  tb[TCA_FLOWER_KEY_GTPU_TEID_MASK], true);
+
 	flower_print_ip4_addr("arp_sip", tb[TCA_FLOWER_KEY_ARP_SIP],
 			     tb[TCA_FLOWER_KEY_ARP_SIP_MASK]);
 	flower_print_ip4_addr("arp_tip", tb[TCA_FLOWER_KEY_ARP_TIP],
diff --git a/tc/tc_util.c b/tc/tc_util.c
index 45d76e75..291f0d9e 100644
--- a/tc/tc_util.c
+++ b/tc/tc_util.c
@@ -940,6 +940,18 @@ void print_masked_be16(const char *name, struct rtattr *attr,
 			  mask_attr, newline);
 }
 
+static __u32 __rta_getattr_be32_u32(const struct rtattr *attr)
+{
+	return rta_getattr_be32(attr);
+}
+
+void print_masked_be32(const char *name, struct rtattr *attr,
+		       struct rtattr *mask_attr, bool newline)
+{
+	print_masked_type(UINT32_MAX, __rta_getattr_be32_u32, name, attr,
+			  mask_attr, newline);
+}
+
 void print_ext_msg(struct rtattr **tb)
 {
 	if (!tb[TCA_EXT_WARN_MSG])
diff --git a/tc/tc_util.h b/tc/tc_util.h
index 8ebca396..e46696a9 100644
--- a/tc/tc_util.h
+++ b/tc/tc_util.h
@@ -135,6 +135,8 @@ void print_masked_u8(const char *name, struct rtattr *attr,
 		     struct rtattr *mask_attr, bool newline);
 void print_masked_be16(const char *name, struct rtattr *attr,
 		       struct rtattr *mask_attr, bool newline);
+void print_masked_be32(const char *name, struct rtattr *attr,
+		       struct rtattr *mask_attr, bool newline);
 
 void print_ext_msg(struct rtattr **tb);
 #endif
-- 
2.43.0

