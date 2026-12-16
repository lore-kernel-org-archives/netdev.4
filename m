Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401528;
	b=3JbnBaXdXaXPG3pzKNDjFEYAhTdDpbvlX259C3fRhLBPuTAIM5yWjZ0ZazQxIFqMdATm
	 l9LdqdNKaxG9xtZwmwDQ/GDcPFMLykbgP2YwHNxNDFfdM/9Hu/JGEFb7naPBo6twHCDmy
	 jPP082h3lSM/Pj1Rvsb77D7dHMx0WARHMc4c4Y6yCku3Bf2yEKtLY5cZFn9mruNBaHhis
	 ug/PMnqwCyFyTK9pH/+DXzkb1o6RpH7+T8/oMQssTctN7Mf9TJd5kGNuKBt6uGwkxOV3p
	 mGAncID0RJ8+eapmcj3TNS19dy2DtpobjTW8WTpqq08bOr3HG6s0F9aDK5XdKsttg2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7ZXb2rtpL2LAn5HeJQWRRPtFd2Mjo/CqUShUK8/u1uc=;
	b=CYSmtqrFc0KWgL7kxJOsOxCi2m4lroEA5g4EiELBIYOE9L9Fk0ZvzL7xye/++G9GpdSq
	 rNt91QuPzR/5tdA+Mo4tNGEUa5p4ErW8F3lbu4kEadYEB8XqskiOxSbz3hz0pOk78LLcO
	 xNndQLukS3eNNl6zUcXzVTboL+baEOE5xcisDY7kkh6m94b4SWsqy8DXyrHuhtvHMK+wz
	 lGC0YZhL3dSWtY9ginYHEH6Xdc/3GPKLMwMJBQnsAnAOKeybzAXgFtcC+zIAce/RXKSGm
	 qR3lpCIh4fks8Ua8ICjU9WkXw5obXumjw0d2+0EQ1jTs74T3gkmwldRQV8j/+SMEIfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=igJ+lWFI;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C7F606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:12:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1C7F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=igJ+lWFI
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b2382bf051so853879b3a.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:12:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797401527; x=1798006327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7ZXb2rtpL2LAn5HeJQWRRPtFd2Mjo/CqUShUK8/u1uc=;
        b=igJ+lWFIrh26hxA77Z+yIQRjqOvyTyv2dQqXFMQJZus6xAGjG1oulbkM0kkh8O/hxx
         oMvxDzanE2EsNgZoaAaON3J3JGJzmcxpL4kYC9cLVpDiIG5//yzqfst/44xHejNAJ6rG
         OAIkmCFVIqxV44W6aZPTW7KkhAIIMd0T8Qsm98fT8DW30rg5I0qgsK42LU3kzdgSiI3Z
         wn535LozBA6wBAHxtGXe4SrDVyhma0k4ST55/REh15lP2EEHucQYY+hxcOctPGtiKegv
         UH0jI7RA2acNrUmML3Q93weMzWagRnr7uh4gsZshyqjHHeZjn5mhoi/pxJld5Rl7PuJM
         meCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401527; x=1798006327;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7ZXb2rtpL2LAn5HeJQWRRPtFd2Mjo/CqUShUK8/u1uc=;
        b=WeNwX4OhC0p4rYXD/LDmzKYmtHOQdH4YO1qeR0AanYUbD8rcCcdboHPHSj0Dx4CvVV
         L9RuPKqtS9t1P53rF9mIc6e+CMRVknBjmOBmuh0IXzIf8gc40O8TBtDNfAoLPk1SGF81
         adQrmpPIRAPL0mesRXRM8NWh4kOTJRie5vmS9EKf5ftvUvwI/ZfhDb/d45hyQFVYJ6Wo
         Zpd0fBZKlbhr0i3Efcietfq5FEBcaLf8UH7lG4Q3H6fgknU/r1lVWlCyW4vuXrEVeTJA
         CPnsqh4VvnSiR7y2+K1aRed3i8maO23im7AyHg1cAzzX3yqGzlpxiBIOHN5/zEOFXqjJ
         yTnA==
X-Gm-Message-State: AB4q+uGHuwWpWlxwTMSjFkWKFXxMXL6gaI/3nCVis5EKjbn/btafRBgZ
	UEwa8mQMpp9Eg8x8E2ejVnEYj/sf9BRcEdK8kv4EGn7YOEoVqy3DNff34unRNKZfr/4v8NONTC1
	ue61zPrA=
X-Gm-Gg: AZFdTZc7OzJ8kJUZbdw3NF51YuUn0Z/sNcH2cg42qUaDFJb/tI2Lr74+4gzS0pslM9Y
	ef+dHoeGVr0jbCDWBO+jWNVFT0dLhgRtQ4kcX3yb4tvP8idaynqftW4iV0jpPHe9I37CJ34YwvT
	1DGIakooDkDYdY7pa6MME1n/5qe3g513r30xDQ0avueM6vYjQEiEtWQclmexXbNp8wGYMkzaq9z
	xXMa0ffzXA6EjmifbdZlM0uGRyyiDCnvEzGjdos4aL3T9ftUanq4rKp+gqAjYsV6P408gNnw8Gl
	DKkrqwfihZfvTslDM4lHzNNe+uJpj3N4SzCbcaeHEvt3a5v8BInAtFbMvMBc/1HksSsTpMgVyX/
	PqiUp6IHaxcIPgugpcIVZFa4UdobjgCPbQlyXd2FklTWgepWRnmhy2Q4Pjr0Ekc+A28if5xtdRV
	rr+MoudfGmWHcR8BzrY3KwdLunkr9LH3jXaOB9/pgXuNu3Kfz7xk4vHo0avPQIiSY/LHuaWhttg
	At8U0TNImfpPVMJemM3x4v32aWMVWBwtSz8k0izXHZn3xWF5Vt/RcMU8TGx7Vzm6Qt2lXU+8Em/
	9off/WaIHOtz2JEPNjsoxna+X4GIe4PEKfGC5EBlct1k1drBkK4xW+dq8JZIZa0e78j88N7Oxv8
	rcXjt/9h2uiZJFg==
X-Received: by 2002:a05:6a00:e0a:b0:857:72f8:dc91 with SMTP id d2e1a72fcca58-8f0a20af041mr1035506b3a.18.1797401527357;
        Tue, 15 Dec 2026 22:12:07 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f81a4sm3950754b3a.25.2026.12.15.22.12.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:12:07 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 03/17] bridge: fdb: validate VLAN ID arguments
Date: Tue, 15 Dec 2026 22:04:16 -0800
Message-ID: <20261216061203.430016-4-stephen@networkplumber.org>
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

atoi() took "vlan 12x" as VLAN 12 and wrapped "vlan 99999".  The vid
locals are short with -1 meaning unset, so an out of range value could
also go negative and make the later "vid >= 0" test drop the attribute.

Use get_vlan_id().  The range test in fdb_flush() is now unreachable.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 bridge/fdb.c | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/bridge/fdb.c b/bridge/fdb.c
index b6019c5d..a4615ed5 100644
--- a/bridge/fdb.c
+++ b/bridge/fdb.c
@@ -354,6 +354,7 @@ static int fdb_show(int argc, char **argv)
 {
 	char *filter_dev = NULL;
 	char *br = NULL;
+	__u16 vid;
 	int rc;
 
 	while (argc > 0) {
@@ -367,7 +368,9 @@ static int fdb_show(int argc, char **argv)
 			NEXT_ARG();
 			if (filter_vlan)
 				duparg("vlan", *argv);
-			filter_vlan = atoi(*argv);
+			if (get_vlan_id(&vid, *argv))
+				invarg("invalid VLAN ID", *argv);
+			filter_vlan = vid;
 		} else if (strcmp(*argv, "state") == 0) {
 			unsigned int state;
 
@@ -473,6 +476,7 @@ static int fdb_modify(int cmd, int flags, int argc, char **argv)
 	unsigned long vni = ~0;
 	unsigned long src_vni = ~0;
 	unsigned int via = 0;
+	__u16 vlan_id;
 	char *endptr;
 	short vid = -1;
 	__u32 nhid = 0;
@@ -540,7 +544,9 @@ static int fdb_modify(int cmd, int flags, int argc, char **argv)
 			if (vid >= 0)
 				duparg2("vlan", *argv);
 			NEXT_ARG();
-			vid = atoi(*argv);
+			if (get_vlan_id(&vlan_id, *argv))
+				invarg("invalid VLAN ID", *argv);
+			vid = vlan_id;
 		} else if (matches(*argv, "use") == 0) {
 			req.ndm.ndm_flags |= NTF_USE;
 		} else if (matches(*argv, "extern_learn") == 0) {
@@ -645,6 +651,7 @@ static int fdb_get(int argc, char **argv)
 	int br_ifindex = 0;
 	char *addr = NULL;
 	short vlan = -1;
+	__u16 vlan_id;
 	char *endptr;
 	int ret;
 
@@ -672,7 +679,9 @@ static int fdb_get(int argc, char **argv)
 			if (vlan >= 0)
 				duparg2("vlan", *argv);
 			NEXT_ARG();
-			vlan = atoi(*argv);
+			if (get_vlan_id(&vlan_id, *argv))
+				invarg("invalid VLAN ID", *argv);
+			vlan = vlan_id;
 		} else if (matches(*argv, "dynamic") == 0) {
 			filter_dynamic = 1;
 		} else {
@@ -768,6 +777,7 @@ static int fdb_flush(int argc, char **argv)
 	inet_prefix dst;
 	int dst_ok = 0;
 	short vid = -1;
+	__u16 vlan_id;
 	__u32 nhid = 0;
 	char *endptr;
 
@@ -836,7 +846,9 @@ static int fdb_flush(int argc, char **argv)
 			if (vid >= 0)
 				duparg2("vlan", *argv);
 			NEXT_ARG();
-			vid = atoi(*argv);
+			if (get_vlan_id(&vlan_id, *argv))
+				invarg("invalid VLAN ID", *argv);
+			vid = vlan_id;
 		} else if (strcmp(*argv, "src_vni") == 0) {
 			NEXT_ARG();
 			src_vni = strtoul(*argv, &endptr, 0);
@@ -902,11 +914,6 @@ static int fdb_flush(int argc, char **argv)
 		}
 	}
 
-	if (vid >= 4096) {
-		fprintf(stderr, "Invalid VLAN ID \"%hu\"\n", vid);
-		return -1;
-	}
-
 	/* if self and master were not specified assume self */
 	if (!(ndm_flags & (NTF_SELF | NTF_MASTER)))
 		ndm_flags |= NTF_SELF;
-- 
2.53.0

