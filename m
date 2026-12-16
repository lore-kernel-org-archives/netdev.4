Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401534;
	b=RLlWou00QGdmz3rOn7o8KRBq/aWQPGGVAIiOOUzSnGjMBNawesUmhBLKGyUPOu70CDtK
	 0sOAIJmJxInJb0meqfoK2bNtzL1ex1ZkBqD7BNmX082yX5lCoV3CZoNznXpA/ryEwD/uJ
	 74PJMXcRCDVVF2HGQunBudy7ioQ3tgNuatSiKE0+x7+y99lmpmslKzNxQDQQJwAEKFtiD
	 durmHtsw3Sa285nEf41HnciazINBIfpG3JNSIQ6/0DFm5i58DDKAElmhH2hO0OZCHEIiq
	 m/WNelwuN71GG6DSLPY9SlRaM730zw6t2NaKeLedWrUdgVRnIWXNdQ+Nf4V+pAXx84A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kqNQCRdU7zMSOHu0NsdFP8xo7d3xgpRqk8T+iNJTwVc=;
	b=4xRkC6et8zkHwZdSlAef8ZpAvq5ZpMSMumHvedh52s7i+0HJYl/HaJKeuPCmQHIiv7kG
	 HvkKgGlF98aH/PHnLcRC5vPWqNX2Y3QDkhou4UnWFaGJG8ib8V7/YgU15bwpWe0tLkemx
	 m+6oRjoKKl3LkJ94oApwlcVBAcpdotpasMDOp2BezHTQfkpgzcsS7oCl2W2OaKBOr70Wv
	 K+fDVuNKX0XIfS26w/KmpU2exSyiITS4c/H9W3j7EdukFQ41m3pM4nLNkZNoln2YISzHJ
	 7M+N1XAEW6aQJWyWJXypZVEpM7u3ucF6eVb9l5+uRhK4Eb4c7T4cDW8vjNzMl3Z/61A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eMPAfTf6;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5164E606A6AB
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:12:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5164E606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eMPAfTf6
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1108807b3a.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:12:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797401534; x=1798006334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqNQCRdU7zMSOHu0NsdFP8xo7d3xgpRqk8T+iNJTwVc=;
        b=eMPAfTf6gGpZUHpFSNSxpi58B4f7eEw9EQoDvUD3/zbTy+LNNkjGsv/Ys2nW4yD604
         7vMtub40sGvxKfEON4eKrIwWMceEKFlqh9Gmp2k/XDtXqOwuSyQQJHf5jmSg9tMvO8Xq
         FTLMYKqi3S2TWQeuFx1Xxk+3dluLFY1I9Jxx4CMrg2XLmwTvbhHGX/23M8cZ+7jlAAdX
         ZX+M2YHtQy3jeWMN3xDdHowG7YikbykQIoxPiFdBBhGqBQbLEBGQkiAA7sJxawSLAroe
         PLCIRp1SPxRH22wYQ1U/V6QBT6KypO2WGmlLJUgbGymHLRF2zReWizTbAuUZ1o1o8KD4
         phsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401534; x=1798006334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kqNQCRdU7zMSOHu0NsdFP8xo7d3xgpRqk8T+iNJTwVc=;
        b=V9Ks9U6HN59A+VjthKosPJA9WNqEn6YDvFRiqyTP+Dx4yf/H3LTaMdsAQoLdZFIyDc
         a7S58rLVKgTazNOhffvBA1tw9QQFPk619QpsuTQhAQlelLJyvqHPo/WrN/z3swPuPCXK
         47MPI0/Ac874yuKX9/vDHgXu0RC53BefHu8lu0wAtmLNk9Y+xlkbjDry5afR1GH4/0OP
         tsKrCTIEAeNdiBlkKDM1iSMM9NC4b7UxSmRoV5IJs9/BIBnxeTnR0+zQRpS6/p4LVtYX
         vyHqEQj7gbHkoP/BGS+7ZVd5VwO7s4nj+MNkfNsINqVimNiDDfpjnnUZyn8BAbeNjVtb
         N/PQ==
X-Gm-Message-State: AB4q+uG5YJkts4ddTUp4aJ62NuhEodUOCpaGeOr7j695V5Ae4+hPD+UT
	TNe+ITzPcPmX4w7BjI6fa2AHtHFo6sHBwPpSNbyfQhu0JrAq7BKp/fhn9JD0iLVVUB49S0XbnEa
	icm8DEHk=
X-Gm-Gg: AZFdTZfZNka2uEiUCe2FBbeLk/Aqhp/6ojYPvROpuvRI7n2DuEZgUcachPrndzg63Ph
	rgnnxhBYNJwZcl0gMtR14VkiLhJ756IsheJMQbIXeyhMRlf4xIvjx+iMgEXybb27eXf69K0gSQq
	HHjU689ERNhy01at+y37Yjg0b9JInk3I5tRXvaFVEtM70kDYGl2xd5JuipRlAn84CevASC/qCiR
	1dO6i6E19/ZJITytJzEiF6CS3uI3bBDXA46HYSKPcohWx6mVnVNtofIfhnTCcBgiyEW2F1T/JIv
	5YtkHt3xjRcPn90miIK2IJLdQdkuVzh0O9VJhkqlu+aAPeLUoK4qv6kiktqnjypbs4leQNYNLf1
	Eo1CpVP4tdJO02Eajlo1bd0VflpHKmDd6fyvNRHXqW1VqUOAzdjA9Ri5YdjkxwZfju/AwgTkUt4
	ntuNf+FPvevgPtduoURqmOjGMlSkADMDbB76xTuJvHpwDpcPLXvWSQ9oSzAW8YgeuoQ2/rkiPPl
	VbU5Xug02bsyCTzrw4GE2YUrQHHpn2onHOaXH5NGdFu+2EZnGzlF6PILjIVoSY1KYe+MEdoJm0J
	3cjJwjN/SotPzzVTegMzTyo5tEuelxOCQeutQs+JI2Xn/lO9XzQGFLhu3f/r/E4oh0i1l+ws+8d
	KwLnft0hqB9PyO2uYfyrxyFS6IPvO3hnWFfQ=
X-Received: by 2002:a05:6a00:6c8e:b0:8a5:8e73:8689 with SMTP id d2e1a72fcca58-8f0a3af5798mr1019936b3a.45.1797401533643;
        Tue, 15 Dec 2026 22:12:13 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f81a4sm3950754b3a.25.2026.12.15.22.12.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:12:13 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 12/17] tipc: peer: validate address argument
Date: Tue, 15 Dec 2026 22:04:25 -0800
Message-ID: <20261216061203.430016-13-stephen@networkplumber.org>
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

The integer fallback used atoi(), so "address 42x" became address 42.
A refused address also returned -1 with no message.

Use get_u32() and say what was wrong.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 tipc/peer.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/tipc/peer.c b/tipc/peer.c
index 5a583fb9..99700c3b 100644
--- a/tipc/peer.c
+++ b/tipc/peer.c
@@ -18,6 +18,7 @@
 #include "msg.h"
 #include "misc.h"
 #include "peer.h"
+#include "utils.h"
 
 static int cmd_peer_rm_addr(struct nlmsghdr *nlh, const struct cmd *cmd,
 			    struct cmdl *cmdl, void *data)
@@ -36,10 +37,14 @@ static int cmd_peer_rm_addr(struct nlmsghdr *nlh, const struct cmd *cmd,
 
 	/* First try legacy Z.C.N format, then integer format */
 	addr = str2addr(str);
-	if (!addr)
-		addr = atoi(str);
-	if (!addr)
-		return -1;
+	if (!addr && get_u32(&addr, str, 0)) {
+		fprintf(stderr, "error, invalid address \"%s\"\n", str);
+		return -EINVAL;
+	}
+	if (!addr) {
+		fprintf(stderr, "error, address cannot be zero\n");
+		return -EINVAL;
+	}
 
 	nlh = msg_init(TIPC_NL_PEER_REMOVE);
 	if (!nlh) {
-- 
2.53.0

