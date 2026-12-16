Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401533;
	b=1+ZAhb8yuTGE1Wsdnu5Ei1ueBP7LceUw7TvjhkgJfJSsA8eb2UXFlhyXRGueGiVaF7TE
	 lePX0E+OBpL6xwbUoiFyQ4/KO7K/swi0hfftZEhn6R8nTbL4QMoDVJPxVcJ6vO1N9i+iv
	 9VMFGGjVHItk3mbCNoah/uDy4i9vW4GruaHjV6NMa65gkcscyix8QZvMqErbVSVu+rQQm
	 cKjeBY1v+dbFtWIPg9Hn7s5vEL8aR1zGss/9A4f9irwzaXd8J1fUAFqgbfIDQ+Q1lYKZ3
	 UVYbKVDICJy04R8FIMtYdSZ5Vdq3pYmG2/IVQumrXa3SsqX33M7yK6e2vmdm3A6r0ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FStl1bDTl6PDKcjmJBRKYv6JljI5MTifsbn2cT5njEs=;
	b=lZOB63Q6Qv66C+X91QTvKYdjw8EpW/scSQZeV5gQfVyQCmrLnGAyIFNBepfl6yKTy8E7
	 0JO9vBP6CHX+0eY2gtbKRiPCZ4EooXxC9Pzb/sw+WimsMs8JX02IggFPEo0g1PMCEiVpd
	 LTXli3ZH5AmzIc/WCzfC4xzvWLPKOV3Wws4HRY8lFar7zZcyH80WYPgQR6BjBegr9tEga
	 Ybxknf104h/pkhQ+P0xtWjMh9O3zd9rwg8OpBOebu8JzF4w5snX2u1nmq5ifFWxZ16+tb
	 StRdCyZT/1Q+WQvVp70rhh5KPEQSbCla1MNNrsrEPxbq5IMzrLHUwlCbFxJXtQ7CMOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PMkWyoLN;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B5F606A6B4
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:12:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B5F606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PMkWyoLN
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so907563b3a.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:12:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797401533; x=1798006333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FStl1bDTl6PDKcjmJBRKYv6JljI5MTifsbn2cT5njEs=;
        b=PMkWyoLNMiW9O4VXgrKd0lEUNnOE+cdChOV67Wy+Kf42BRu3HTpxziu6jUPRC+DhX4
         /MMVnsJghd705x9WirMPuaFxfkJAJpXXeoF0UC+lT7EwiqJLVSLmj9A6tsULHLMjh/Bo
         Sb+HD0xz3BgJAa0Ps7ID7IbDwz8RQ8qbB5SbVircEKkissoJ/rcwrgKkorcrlh6OgUei
         Dyp6HwA2rhueDPwuzqLCqSSFl/XfHPLzVCkTGQHF0Qo/i/jlv3cQBh+A7PwHk/JWQCu8
         hikVIYiJ8FB8NPW8s2dRbkjgnshaOuQ4kj6VUpVRNi92bqgnm3rH5c0nA4OB+efJcKyJ
         glfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401533; x=1798006333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FStl1bDTl6PDKcjmJBRKYv6JljI5MTifsbn2cT5njEs=;
        b=yN03KtZ3xK+gLPtgCEdR2+VRXgbgzW6OmpMOQFxB0qv+a946CdGmfM9lIvKp69eynI
         MN60ckptr+9TLt1YjLkerQUtLJ/gaUF/RDPNOkwJZtRKhEB8290Xj/lFpCjZOxSldGMM
         Qz1QEyoEaOBqo3P7/oJevOsR8lqUQS6YqeNNr75VZd4lS7JfthcBmxAq/vJ93/c91xwm
         oOE4M5PCt68RpNF0IjoB1MmHdooJYHhQR0smMvPLKiFnRpm/xU34YVuGwKRCELsGW/r1
         6uczCTqUXtIJWg4mv1SBuYukCsQQ0x6c5WGQcLDLrbJ2hJjR5aYb7+33p6aFcbDZhmdL
         VdSg==
X-Gm-Message-State: AB4q+uFImWWXgr7L0/yezxViNeMr/IP9QPfuECvTwbSRVapAYMT0+aJI
	mrnhqRxMyA4vCVAEkPaVrhuRNwqeY5NitaXqM1RdmTTuJeQ8jRTQ3axV27+6pOqgpgmBRXhLn42
	7GqzFA3c=
X-Gm-Gg: AZFdTZcb7yKkmmk5SnQMi5fcPRH9CVZfPTxJObqs9tDjk8/qDGA/z3fqyfGtxVWy8B9
	MACkXK6kWbfH6+fjZ6qV89FkHPR1quW5JiM7IxAR9Z9r4LpK6yOOfsyCfZ4ulg1z33cjlzTW0oj
	Ue198kwkeHi+D4cnTSO5njvS5rno2ap5QfdkkeGc72L7LfksqFmCd1n7c6496BpbF9cN0mI/Hil
	thTnqbbgacETBlni+Uq4ApDNrI1S27zuSpfFWKgF43n0jQ2QghqFK4zvUmnPlMbQLkFLewOAWB6
	1gZsFdpn+QxpRheeUS0jc2GBcf3lzxldeMav7E3uWapxnTt8nnlJ2K/hfTBB6OSTvvR/Zt+wHqa
	z6O32h6+z0TVMCZEmWkh4vWFwtdPHeATDGZ0icGNLPCUVOdd2V3n4dzFWHsiaBHjtdfqyxcbgd+
	CxX8VmUiWRmH4KJiMfeQsqXRBj3wGNO01djUe+vc8cIgtJwtIuyXVyGuFhJ8VzQ8DhXl76bawb/
	fCuKAvnqBYx3Gt5yrT1HZfm+eRyURzA8yHBWNrbgw7YpRhhSMA+JArTBqyRDYKfi505xGEof53V
	/zWR9aDNpWyOvPgmAa4pifPWGXNoUK0XuXHNytko8ydHL3HDf0+ogkpSpRUiuCvP3a7pdDndZUE
	imXzwnq7c1NjGmQ==
X-Received: by 2002:a05:6a00:3d44:b0:8e0:91dc:9948 with SMTP id d2e1a72fcca58-8f0a19df653mr1106972b3a.24.1797401532970;
        Tue, 15 Dec 2026 22:12:12 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f81a4sm3950754b3a.25.2026.12.15.22.12.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:12:12 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 11/17] tipc: node: validate numeric arguments
Date: Tue, 15 Dec 2026 22:04:24 -0800
Message-ID: <20261216061203.430016-12-stephen@networkplumber.org>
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

atoi() took "netid 42x" as netid 42 and wrapped an oversized rekeying
interval.

Use get_u32(), keeping the "now" keyword ahead of the numeric case.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 tipc/node.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/tipc/node.c b/tipc/node.c
index b84a3fa1..89f3251f 100644
--- a/tipc/node.c
+++ b/tipc/node.c
@@ -18,6 +18,7 @@
 #include "msg.h"
 #include "misc.h"
 #include "node.h"
+#include "utils.h"
 
 static int node_list_cb(const struct nlmsghdr *nlh, void *data)
 {
@@ -224,10 +225,13 @@ get_ops:
 	/* Get rekeying time */
 	opt_rekeying = get_opt(opts, "rekeying");
 	if (opt_rekeying) {
-		if (!strcmp(opt_rekeying->val, "now"))
+		if (!strcmp(opt_rekeying->val, "now")) {
 			rekeying = TIPC_REKEYING_NOW;
-		else
-			rekeying = atoi(opt_rekeying->val);
+		} else if (get_u32(&rekeying, opt_rekeying->val, 0)) {
+			fprintf(stderr, "error, invalid rekeying interval \"%s\"\n",
+				opt_rekeying->val);
+			return -EINVAL;
+		}
 	}
 
 	/* Get algorithm name, default: "gcm(aes)" */
@@ -380,8 +384,9 @@ static int cmd_node_get_netid(struct nlmsghdr *nlh, const struct cmd *cmd,
 static int cmd_node_set_netid(struct nlmsghdr *nlh, const struct cmd *cmd,
 			      struct cmdl *cmdl, void *data)
 {
-	int netid;
 	struct nlattr *nest;
+	__u32 netid;
+	char *arg;
 
 	if (help_flag) {
 		(cmd->help)(cmdl);
@@ -399,7 +404,11 @@ static int cmd_node_set_netid(struct nlmsghdr *nlh, const struct cmd *cmd,
 			cmdl->argv[0]);
 		return -EINVAL;
 	}
-	netid = atoi(shift_cmdl(cmdl));
+	arg = shift_cmdl(cmdl);
+	if (get_u32(&netid, arg, 0)) {
+		fprintf(stderr, "error, invalid netid \"%s\"\n", arg);
+		return -EINVAL;
+	}
 
 	nest = mnl_attr_nest_start(nlh, TIPC_NLA_NET);
 	mnl_attr_put_u32(nlh, TIPC_NLA_NET_ID, netid);
-- 
2.53.0

