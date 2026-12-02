Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230202;
	b=cnPtE2nlreTjMVbT8qzn0W0FlJRJB8a1tObvxv6m92vVn0X1NT6xgLz15q7ScNtlsXjo
	 TBhW8ZPxjJv0z948YrEIx5Hnde0KZCxNZCrh7wbnTD6nxAVbfN9svTfZugauCbOktAW9p
	 /OrCFdDRSf27ZVVgxop7xFIPpGZUL26n9teNKIs03DojW/khyDbo7NXf9H9eTrFt1lIEP
	 /c4Z4+/gyiPlBsZwLNgYdH4BP/39PTz/Eb1nTUcHK15jGUoAil3YWImknxoNAoYbFqI9T
	 Qh6poTUx3oAGKoLTehpTRpL4qmHDFBcB/38HD2rQRUmwnsiWxy7Tg8082RxPkef1gAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P9k0aDMeCWNuo1hb3GoPPyn41FEhP/NKQYoCbcosVkY=;
	b=hTiVyYPes01FUo1dY4+2yB0Az/zWfEDIvMB0A8XoXQvEqEZtCGqptu/aYJXd+rqlA4ZB
	 NMsfk+KESI7kmRgmkklg4+xFgLyboqUzQnf4WyB8EYv8fpXXin5byZ99t2W47VjGyrSHb
	 psVMwR3UR4nWb0CGRVYRlPfw9SOvoktXiE9IawhjzJ1lVDRH4VZ9FzUFNSB2uBMFgttnS
	 zQHxKfCXXDRuQaeNYo6XiD38fQl859xUY77gQ4m7E9wRAPwZQPQQ0H1l7Dr0YU3ktglBV
	 0gR7PeLK1sr+BZqbpGJ/seJ75FrRMZPsG2uMUxRgCbQbRLWHTUB/l8FWtx33XerDcHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UTRaw6Q1;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC3A606A688
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 16:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC3A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UTRaw6Q1
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94960131b30so1193632985a.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 08:50:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796230201; x=1796835001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P9k0aDMeCWNuo1hb3GoPPyn41FEhP/NKQYoCbcosVkY=;
        b=UTRaw6Q1YBJL1xGCAdm1MYH15gdSKpn/haFLI3wjWukTm5qQAYv/6KOOZOLTi+8CQT
         MI+L5GwPpI+fdBP81ibsvBOiDQ8HOc6ySezqxdjtwa4jzv9q8YNmYPvi69Rmoefw0j2V
         +fhgo2wlqwUqEsIOxDroDFyDNjMM1S5oEyuu7Us+/LD14LVX1yFZeM1TYgQ7MQe+msor
         NYC8cjxJd4WRHAl8Y/Fxa094Kq9aBYsoZ/l2UXLw9D0YkV+c2UhNnv3qblGN7LJgZeQ8
         RhU9Bzx7cS4Ky6Kb4/MiP1vQ2MNW5sQfO/UmNjGQVz1VVNRTD+mcl94aXdjNEG/6rCiK
         RnuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230201; x=1796835001;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P9k0aDMeCWNuo1hb3GoPPyn41FEhP/NKQYoCbcosVkY=;
        b=CobvKaXDuYRvwRKHiz4dsuorduUevN/4LAhpaHNWn02NQPShhdn+ovuf/zNfL1l0sa
         hRe5FaoeLj9FniAqRG510l6vsy9BMB5TbT6rPF2MUCgX8jxaJyB/Fou9uktJOz5WKKdG
         8shA8xiSoIFGLulh6YHrINwMNXuwZZZgaQQ3Hjrx3fkGbtoaC3Ts1a9hyQV41e0ab1oJ
         PIBiQyGNVKtn+hB51RMsehKkeNXBMY1rJxQPJwIrtcc6VNJARcW7zdPjrjPDpuDHNqRU
         cAilctjENeOx9zeKF26DEfJ1z5DzTAAZSGhLeJLXIlx0HALOGuJhs87sM0hbCMohL3Mp
         OOFA==
X-Forwarded-Encrypted: i=1; AL+hErEQfDyVSUHk5euXZVONTRBmRWmUpj26p4G9VFeib4XMRaety/VsJv5snipczZJUjE4nIaniF+I=@vger.kernel.org
X-Gm-Message-State: APuU4Z97V2UkDgIa6hyFqktwOWAP3rlWXJMB3e5LzDdfU1QzfQV1D7i7
	bPDS3VWZu9krTQFqoxfDGXjOdZtE29rjIdmUSEH6OK7pnrRDmjub2Z8aWEzSCnIFjjs=
X-Gm-Gg: AZFdTZfb/XH1nbtAlsS74pch1lU9I4mLbhJB7nSLauhuCfWL2yJ10JOv6X98BRdclsh
	A8rM4hy4nDUgnRcBdGD+dqWTeJvb9rBlUy6dQU8tsyPWMZ0p/kDZlz0FQ/OqKn/gChFQeDg6QYn
	ntOejW1CnDZBr3iMhR2oIFwPkkR/PDVfv+vngQ3wPRTtGK1FPv8JcKG0tG4FXHK+/cCs1VuB0BC
	/mfRuRDTfyi2tRu+K0z0Dx694LrzuucBzF0V/dOQVfInpGhx+2Z+zewUz4QbOGhvkhTr/tm7/Lm
	YKHrrbydxpG0BJ7woBdpMSYElHfT3RZrNN+Fo2qQgZumd3fmqjZPif/4ENklF33SjdyAdexlqSS
	zxhBJNjRhZ72ikV29L7DtqV32el5wXxIHdkB+rVWMgSVPhsizm0iZr7lEG0aj/EuT8On57H0j8Y
	Va8LwoJ0cDHqvC4iVks4JxavTafNgCSvIcrwgHLYfzZFY+PSxR/5I9WUnR4OXq4x14D+Va83hdH
	SFPsSgHBj9QijGNhNwNHzsrFBEeeBt2ShTiGkN643dw3DTwmKTyy+qhvEYlWAljcD4mETLBWHi0
	y/4jvlS1jL6ZoUWJHd1ruu1zAwVXRpe7kS63Zmt7oGCLkCMzRrwtXI2g+9qYWYznTZxDqr4cjKn
	Xy4HFxtGYm057PTknrnZBFA==
X-Received: by 2002:a05:620a:404b:b0:93e:cd74:33b with SMTP id af79cd13be357-949ba95dfadmr7998474985a.27.1796230201583;
        Wed, 02 Dec 2026 08:50:01 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb35005dsm3129553085a.11.2026.12.02.08.50.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 08:50:01 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: mctp: Reject duplicate wildcard-peer binds
Date: Wed,  2 Dec 2026 11:50:00 -0500
Message-ID: <20261202165000.49967-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

mctp_sk_hash() hashes an unconnected socket and one connected to
MCTP_ADDR_ANY into the same bucket, and mctp_lookup_bind_details()
matches both against any source EID. The duplicate check treats them
as different peers, so a second bind() with the same net, local EID
and type succeeds when only one socket is connected to ANY.

Compare effective peers (MCTP_ADDR_ANY if bind_peer_set is clear). A
duplicate bind() now fails with -EADDRINUSE when only one of the two
sockets is connected to ANY; it previously succeeded.

Fixes: 3549eb08e550 ("net: mctp: Allow limiting binds to a peer address")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on net-next 19c484e12ed2 (7.4.0-rc4) in arm64 QEMU: a duplicate
bind() succeeded in both orders before the fix and returned EADDRINUSE
with it.
Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook) running Claude Opus
5.5 and Claude Fable 5.2; the fix was drafted with OpenAI GPT-6 (Codex).
A reproducer is available on request.

 net/mctp/af_mctp.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/net/mctp/af_mctp.c b/net/mctp/af_mctp.c
index aa22c0860712..39e966996c54 100644
--- a/net/mctp/af_mctp.c
+++ b/net/mctp/af_mctp.c
@@ -729,9 +729,8 @@ static int mctp_sk_hash(struct sock *sk)
 		struct mctp_sock *mex =
 			container_of(existing, struct mctp_sock, sk);
 
-		bool same_peer = (mex->bind_peer_set && msk->bind_peer_set &&
-				  mex->bind_peer_addr == msk->bind_peer_addr) ||
-				 (!mex->bind_peer_set && !msk->bind_peer_set);
+		bool same_peer = (mex->bind_peer_set ? mex->bind_peer_addr :
+				  MCTP_ADDR_ANY) == remote;
 
 		if (mex->bind_type == msk->bind_type &&
 		    mex->bind_local_addr == msk->bind_local_addr && same_peer &&
-- 
2.53.0

