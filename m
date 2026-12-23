Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044500;
	b=XSiFypRPhNJeAGRzg5T2EbyBKlIJBUV7+BKImvSBBBF2Rin+94otmXeI5s+ZTv5h6ek6
	 APUkWdNuLowxenmrpgtuaDb9Y+INq7agrN2E1dPYk09OuTxgYgx6ut296f2nodmoomTFY
	 +ZW2M01ZNLbZA2oJiLUZB0LtHCVua+KkzZs7uxkB1ZxcFTouXATZSuZctPWztpaONHVJ9
	 nhOhR9p2mz2iiioB+obeZ7COhpsXL9jDe1AnQf42URpuO4XRnDF6VGu8RjLTGq1tVuMBz
	 WjSYsvGVjFvu85DgXOYibig0t25yCqcvM9TtKK2SxrWfWMYjDo5Qjjzt1kqtAvJJfEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044500;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7dhmVsXDNzsO5ClJoNa4Orxzlw5G4hVgksYSuOEc/mA=;
	b=iHKE97dWL+4p4ozynymOCwRTYFMUnYd4b1Kxv7XW/apM/M/+cHFTqzTDl+Gq7fIruKo2
	 7uE3YaKNvNV6dnfmeEaKFCaQOjfatuu1/l5y+ylJjP24cKloTEfnlkAUTG61Q/8Mvs2YL
	 lLpPViRrAgNtOPnQO5DSRyaXxwnnbXLMt9I8xaA7t2oBdtOrJOBYbr0aYCySWowwDMuT4
	 i9Gax4al19Jy8gL2I8rYJMcqMKRXHY+WW0wLBjilnzf1/2eHMLZfRpXFSTCYoHT/WRowL
	 Hq3FuoYkrQ/tBWns8tqWdFNp/9lv7AsDitG3047o+CCcMD2idlyhx6NCTrXbladxghg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=EUJfAMpe;
	arc=none smtp.remote-ip=203.205.221.209
Received: from out203-205-221-209.mail.qq.com (out203-205-221-209.mail.qq.com [203.205.221.209])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B215606A33B
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B215606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=EUJfAMpe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798044497; bh=7dhmVsXDNzsO5ClJoNa4Orxzlw5G4hVgksYSuOEc/mA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EUJfAMpeXbZvpt5TUd3o5UU1bICMBS73Yp3xO+f8odOkHiMc6AfbzY2oCTGB7OvUn
	 VFt3Ws4YtIPqtc0+nhyr670SfHBMS6hbUWNWreRmgm426F0dt5ML97/CXLmGn8GDNs
	 3IlOskLdwxcS2jQNL3NuPCFFBkxYIw2t5f4E5A2A=
Received: from localhost.localdomain ([111.55.9.132])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id C0B8F824; Thu, 24 Dec 2026 00:48:11 +0800
X-QQ-mid: xmsmtpt1798044494tocu00l5n
Message-ID: <tencent_CE0569FA8B2EDDA9CCF922D5FE91B8EB8905@qq.com>
X-QQ-XMAILINFO: NQGwiM8jnhn4EBDCDiG8Is5TRUM9F3yMy1yhRx7I2woiSpXCyIL6Ml+CTqQltS
	 yieXpXFa+7V/v7sgWsBJn/j6st/CVeGu36UXzEejSeF3TMar/DIfCU9oQCZxOqzIvJEj+a14n/q4
	 wQQ1gygHlzCOX1022KS5n79HORKCNcclZJKyzOtNHjzgdRxvHsZDfbDPjNIFtWj4AMOKt8nmL/kG
	 z2OJzutOEyUbbqucQ58kyfroSxfdbSSVLQ5eD9T9EePYMIyMKbatG5cUg1H9hzvwLid7rw79lSDj
	 UTYfODlyB1SajaBEy1n/yXhWGDOIA1QzchhGxkkWogPJV6rcelJPh43hJ1W4FFR95LNeXw5eb3r2
	 o7VVB+yLwlPwOkUVPCbcWnx4evLNaS9e65UXTVnXG90bG/+GfbXWRJymrGYKspyIRqYMoPouMQJd
	 tENd9iVKYYUrwmopw90LjjtR7ssxUU+k6E6eQnbg6Jl0tkMbv2WZgnnKL4gqeYpksRsyuJDLJ4Rd
	 n2wfIbDJq0nA9lRFaPh/jObg9RPh++T1gwuYLJHlPEiTWUxJTQU6H/lXBzora46gF/MQxxhgyfm0
	 v5xBHf9nFMk/XGeRJzPke+btPbEny+TZ4fRXf4K2j4qhGtUEihwctLbAiBUJQL7Zipa7svFEe093
	 tcoDUsIccvJTlySKAaZ2Im6BmgGLVlDN2itnUAtYOsSECaDjx1jjs1ftVopzmVzg4vaBua+FNkcF
	 wNZlnOgRB1wJUKRQgvn6dkaTCI9tX0yoYpH4BkFOg1nQc7Q3R2GudvaR0987veTllAt1SniYuOCj
	 B9pYw8pXKoMvDo+lE/eounQrHzbn7gPMjUgrrasg/oxFiuaWeb+Iv6HPFbR2Uu0na744dXiHsm81
	 BLu2pidEGQVqakp6EoLwqL7vcU8DX3NUkiGoTHPpWFWqZ1hln2Cluk8/oSbi4Rb9sdUbdBS76lep
	 7a3/PjVqq+XikcWfP6u4nSmazEJBlSPjTqfFw9Obx5W7A440jyFa38xGy5uaPMZPXFk4p4qKHG+5
	 hfuZ/y4vSCZO09Q2cVVTebC/4eIWJ60KyFuYwx41N1Kuk02EPHMTkT8zj8lbo=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Hang Nan <2122295973@qq.com>
To: Matthieu Baerts <matttbe@kernel.org>,
	mptcp@lists.linux.dev
Cc: netdev@vger.kernel.org,
	Mat Martineau <martineau@kernel.org>
Subject: [PATCH net v6 2/4] mptcp: drop sockets that are not on the token chain after the reference
Date: Thu, 24 Dec 2026 00:48:09 +0800
X-OQ-MSGID: <20261223164811.81548-3-2122295973@qq.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223164811.81548-1-2122295973@qq.com>
References: <20261223164811.81548-1-2122295973@qq.com>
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

Both lookups take a reference on an object found on a token chain and then
decide whether it is the socket they want.  The object can be freed and its
memory reused by a new msk before the increment, and on the passive-open
path the new msk publishes its refcount in sk_clone() before
mptcp_sk_clone_init() stores the MPTCP identity, including the token:

	sk_clone()
		smp_wmb();
		refcount_set(&newsk->sk_refcnt, 2);

	mptcp_sk_clone_init()
		WRITE_ONCE(msk->token, subflow_req->token);
		...
		mptcp_token_accept(...)  /* hashes the msk */

A reader that took a stale pointer to that memory therefore increments the
refcount of a socket that is not hashed yet and may already carry the token
it compares against.  This is a timing window, not a reordering one, so
acquire ordering does not close it.

Reject the socket after the increment when it is not on a chain anymore,
the way __inet_lookup_established() does, so a socket that is still being
built is never handed out.

Fixes: 2c5ebd001d4f ("mptcp: refactor token container")
Fixes: 96d890daad05 ("mptcp: add msk interations helper")
Signed-off-by: Hang Nan <2122295973@qq.com>
---
 net/mptcp/token.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/mptcp/token.c b/net/mptcp/token.c
index 3429b43a9f7c..88f0833e92c0 100644
--- a/net/mptcp/token.c
+++ b/net/mptcp/token.c
@@ -312,7 +312,8 @@ struct mptcp_sock *mptcp_token_get_sock(struct net *net, u32 token)
 		if (!refcount_inc_not_zero_acquire(&sk->sk_refcnt))
 			goto not_found;
 
-		if (READ_ONCE(msk->token) != token ||
+		if (hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) ||
+		    READ_ONCE(msk->token) != token ||
 		    !net_eq(sock_net(sk), net)) {
 			sock_put(sk);
 			goto again;
@@ -373,7 +374,8 @@ struct mptcp_sock *mptcp_token_iter_next(const struct net *net, long *s_slot,
 			if (!refcount_inc_not_zero_acquire(&sk->sk_refcnt))
 				continue;
 
-			if (!net_eq(sock_net(sk), net)) {
+			if (hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) ||
+			    !net_eq(sock_net(sk), net)) {
 				sock_put(sk);
 				continue;
 			}
-- 
2.47.3

