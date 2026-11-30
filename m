Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080456;
	b=CPfZqtR4xYaYG4OFXxaXgKV071FTJUSvdEOd4Obx4XC1fny4eR88DF6SwnXN2ATNQ7Wx
	 7kz6Z0Qmy0wZe4kGzJqnNU5on2tT6tyAMVSdDkOio/FkdAdxgvjC3XsgDwVZwLhwfEYqb
	 /h5anjhJRCiOTEG3d1eiIOKE9ua4Hd/ACFV+LwXETAeXLDlovjDXHE1ehpdRqyM96GX6f
	 PfSKtiPiL7GLWRhf9/w5CKwitIlEwUhx1HIAQB2Sa+QkIHWWuMAA1u0GkooFbOErN2pO5
	 7085Z/JLe+ycMIYiCvJuH8pqA3hdGTnhQfq2MYrvsDD44ioknKWrTllwKM3qes7FJvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=j6s+k8M7nOZ861T0KX6cAqtVgACpz4Qt80/aJka32to=;
	b=V+qPTsYEx5rfPvmWV2HW+5aHMuYxpOBQMTW8Zsmv7SJBNd3HCd1HxqGWkxZOaE4Pk2ux
	 rfcsF07IFmZhTV5+Qlxdc8gXod9V4lAjKWqx+xwzSwB7Ig6yrcxB1/qqxF5vSLSn3Ocfs
	 iecnmClknZbr7DxC/KbX1691E6/PYhqOWc/VgTHimWAFVuzoI59rsBMQkLBd3c9IvsWO8
	 QibB7VWDLSxVlR93jbiZPtMRgtncKtu4dlbg/rUvInVmSx+tkRvxNRFZ28VtawhIzzgLx
	 FTwDX7qDQiomV/z6JN/eZ3CACPHEtZcYzOtk7caEeSpN46ZlnquEC6wemu+tdeDbUCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=V5Fcn+et;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5800606A31A
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 23:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5800606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=V5Fcn+et
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cdb9f760337so5885144a12.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 15:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796080455; x=1796685255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j6s+k8M7nOZ861T0KX6cAqtVgACpz4Qt80/aJka32to=;
        b=V5Fcn+etEyxAig6bhU1Buzra/leIX6FpVLpiC+MXyzDnILg7Jcx+yAFCmwdms7Llul
         sNg9WO+Opw521VoXKBgqodq3nzd3XgX6Bhx/LTZmam88+e4KOXq9Hgc2KV51DkdxP6o4
         A+wNVkBNoRaLPVpHtYzl+JdFoicvifVO/Sz1U3XEgSgWofK2bvUUwxfRivaKqeH3myK5
         fAsIoEvqWPD7Lx+vm2WocIHWbvk1nSMbGVy4WZPG4yLSouXxuMyKFHIF61bB8BsjjDd3
         1V9I/38AnTxbGxLtJCrM5xK9ihkruR1T2kMeIPfTnS+ANiHH6JmrkosjtsQrUZmfdphO
         FEAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796080455; x=1796685255;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j6s+k8M7nOZ861T0KX6cAqtVgACpz4Qt80/aJka32to=;
        b=aUBoaPRuogpnSvAK+tG9iPDiptVUyS+3PpMVZsea7BLJr1SlafMVrl5aLsha37Wbwh
         a1PQGDG3hSYqVsE1Z/NJ4n0fLxJ7z/LA1SkMUuWU8a8/eQqbu79VW6huuzIqxms2Fc3b
         RmVgk1xQVDwEJ9TJ7Sn9Fi9RvC4z7X98rnPT/OfAGQkbMEEXw3g0o7mpqj3Ah/bCKV0J
         3hUN+aXtYMKAqMDgDPqfQJDmHdXaHpTWPEM8Qd+RPtOpmq3Wni1SFj1B35Ygb1Gs+v/P
         +p2hlcCysB+xrEY1ivw/rptU5AZ0Wkfoug8sDqG/rMRjR12P9IPfT9RKfOsPh+wIkpBO
         46kw==
X-Gm-Message-State: APuU4Z9l+Y2AAXPDgnIoAAfvsfOP31a8qj0zrjUaGy3jkVVYoxVLbDOA
	/w2Lb/K8XQRYiTPRORaRqPWOYaxmfG9HRB5Rgz2SODUCACJ7Hvzu+Gd09aTcnvmeDHJDKq3MwP9
	RqdH2FqM=
X-Gm-Gg: AZFdTZezEnYiiJUaYLMVnmU5/AeNFIX6uBJz65BLuZYCSFKe7DAjL34e7l/9BkE86pX
	LoKVnz+XSPeOOYuTU7Ifdwbg9tHhJRsY2Ja0ct74UCvsqMc+y65zyRpgFoU3CwM3rYs3VWF6Q1e
	InNsn5iidd/3tfysLjdIzd4tX4VVQwU9Dxh8NvCOYerejinB7VL7yZpCNlbs2r+WJXXZvwutqLJ
	tf3wpqCygWjS+qcZV67A/SWrvYZwN7z9Uto7/dl2F+Hyn6+1oTW/t5GyJLHxFbuBGv8gYMoolTk
	yZLoNmkc8ysQM+KWZUohAIgff+add5RpBaJDqWAdyZlOsg3aAHHp+T0xDKyKQOMv6xaU/ceK2EB
	KbHU0NWyYAgyB6ENcel8s4Zz+UKVNOiFCVIxJCpwiYJSD6Amu66cQTTb4X/Nhi3IHODNzfVnQXw
	QmXfpxqomEGy4WXWxwMOUYAb7KxVKkZ5Z4mviddpPtWW4ec4Yul/PGbrIUUjzlGK8gJHk3XnGHR
	eYV+LcxyO5N/PkV3hTvJ5T2jolHlMcZAKFtko5Tin881OxD/WZ4N7+9hvccxS2xHoC29jPfehRj
	fSV4rkmjiC7o5hDjTV/E6wgi2Q02xxqDoYRElwWI4J+9xzB29+eA1aJveoD+NXwyyvBJ
X-Received: by 2002:a17:90b:3c11:b0:3a7:9ec3:ea0e with SMTP id 98e67ed59e1d1-3b41c908114mr22517200a91.22.1796080454991;
        Mon, 30 Nov 2026 15:14:14 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm39010859a91.14.2026.11.30.15.14.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 15:14:14 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	dave.seddon.ca@gmail.com,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2] ip xfrm: fix buffer overrun in deleteall
Date: Mon, 30 Nov 2026 15:14:12 -0800
Message-ID: <20261130231412.1104721-1-stephen@networkplumber.org>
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

Deleteall packs delete requests into a fixed size stack buffer. The
state side only checks (xb->offset > xb->size), which ignores the
message about to be written, so a full buffer is overrun by the next
delete request.

The addattr_l() calls cannot catch this either. They passed xb->size
as maxlen, but the bound is on nlmsg_len, which is relative to new_n
at xb->buf + xb->offset, so the check passes however full the buffer.

Pass the space remaining as maxlen and reserve room for the attributes
up front, so a message that does not fit waits for the next round.

Fixes: 0c7d651b38d6 ("xfrm_{state, policy}: Allow to deleteall polices/states with marks")
Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 ip/xfrm_policy.c | 15 +++++++++++----
 ip/xfrm_state.c  | 19 ++++++++++++-------
 2 files changed, 23 insertions(+), 11 deletions(-)

diff --git a/ip/xfrm_policy.c b/ip/xfrm_policy.c
index ba6f9718..8c25cb98 100644
--- a/ip/xfrm_policy.c
+++ b/ip/xfrm_policy.c
@@ -734,6 +734,7 @@ static int xfrm_policy_keep(struct nlmsghdr *n, void *arg)
 	__u8 ptype = XFRM_POLICY_TYPE_MAIN;
 	struct nlmsghdr *new_n;
 	struct xfrm_userpolicy_id *xpid;
+	int avail;
 
 	if (n->nlmsg_type != XFRM_MSG_NEWPOLICY) {
 		fprintf(stderr, "Not a policy: %08x %08x %08x\n",
@@ -767,7 +768,10 @@ static int xfrm_policy_keep(struct nlmsghdr *n, void *arg)
 	if (xpinfo->dir >= XFRM_POLICY_MAX)
 		return 0;
 
-	if (xb->offset + NLMSG_LENGTH(sizeof(*xpid)) > xb->size)
+	/* make sure there is space left in the buffer for whole message */
+	avail = xb->size - xb->offset;
+	if (NLMSG_LENGTH(sizeof(*xpid)) + RTA_SPACE(sizeof(struct xfrm_mark)) +
+	    RTA_SPACE(sizeof(__u32)) > avail)
 		return 0;
 
 	new_n = (struct nlmsghdr *)(xb->buf + xb->offset);
@@ -782,7 +786,7 @@ static int xfrm_policy_keep(struct nlmsghdr *n, void *arg)
 	xpid->index = xpinfo->index;
 
 	if (tb[XFRMA_MARK]) {
-		int r = addattr_l(new_n, xb->size, XFRMA_MARK,
+		int r = addattr_l(new_n, avail, XFRMA_MARK,
 				  RTA_DATA(tb[XFRMA_MARK]), RTA_PAYLOAD(tb[XFRMA_MARK]));
 		if (r < 0) {
 			fprintf(stderr, "%s: XFRMA_MARK failed\n", __func__);
@@ -791,8 +795,11 @@ static int xfrm_policy_keep(struct nlmsghdr *n, void *arg)
 	}
 
 	if (tb[XFRMA_IF_ID]) {
-		addattr32(new_n, xb->size, XFRMA_IF_ID,
-			  rta_getattr_u32(tb[XFRMA_IF_ID]));
+		if (addattr32(new_n, avail, XFRMA_IF_ID,
+			      rta_getattr_u32(tb[XFRMA_IF_ID]))) {
+			fprintf(stderr, "%s: XFRMA_IF_ID failed\n", __func__);
+			exit(1);
+		}
 	}
 
 	xb->offset += new_n->nlmsg_len;
diff --git a/ip/xfrm_state.c b/ip/xfrm_state.c
index cbbdae99..e61d479e 100644
--- a/ip/xfrm_state.c
+++ b/ip/xfrm_state.c
@@ -1159,6 +1159,7 @@ static int xfrm_state_keep(struct nlmsghdr *n, void *arg)
 	struct nlmsghdr *new_n;
 	struct xfrm_usersa_id *xsid;
 	struct rtattr *tb[XFRMA_MAX+1];
+	int avail;
 
 	if (n->nlmsg_type != XFRM_MSG_NEWSA) {
 		fprintf(stderr, "Not a state: %08x %08x %08x\n",
@@ -1179,10 +1180,11 @@ static int xfrm_state_keep(struct nlmsghdr *n, void *arg)
 	    xsinfo->id.proto == IPPROTO_IPV6)
 		return 0;
 
-	if (xb->offset > xb->size) {
-		fprintf(stderr, "State buffer overflow\n");
-		return -1;
-	}
+	/* make sure there is space left in the buffer for whole message */
+	avail = xb->size - xb->offset;
+	if (NLMSG_LENGTH(sizeof(*xsid)) + RTA_SPACE(sizeof(xsid->daddr)) +
+	    RTA_SPACE(sizeof(struct xfrm_mark)) > avail)
+		return 0;
 
 	new_n = (struct nlmsghdr *)(xb->buf + xb->offset);
 	new_n->nlmsg_len = NLMSG_LENGTH(sizeof(*xsid));
@@ -1196,13 +1198,16 @@ static int xfrm_state_keep(struct nlmsghdr *n, void *arg)
 	xsid->spi = xsinfo->id.spi;
 	xsid->proto = xsinfo->id.proto;
 
-	addattr_l(new_n, xb->size, XFRMA_SRCADDR, &xsinfo->saddr,
-		  sizeof(xsid->daddr));
+	if (addattr_l(new_n, avail, XFRMA_SRCADDR, &xsinfo->saddr,
+		      sizeof(xsid->daddr))) {
+		fprintf(stderr, "%s: XFRMA_SRCADDR failed\n", __func__);
+		exit(1);
+	}
 
 	parse_rtattr(tb, XFRMA_MAX, XFRMS_RTA(xsinfo), len);
 
 	if (tb[XFRMA_MARK]) {
-		int r = addattr_l(new_n, xb->size, XFRMA_MARK,
+		int r = addattr_l(new_n, avail, XFRMA_MARK,
 				  RTA_DATA(tb[XFRMA_MARK]), RTA_PAYLOAD(tb[XFRMA_MARK]));
 		if (r < 0) {
 			fprintf(stderr, "%s: XFRMA_MARK failed\n", __func__);
-- 
2.53.0

