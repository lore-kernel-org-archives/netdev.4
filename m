Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887009;
	b=NCL1ylP+ShfEcA7Yf9kFQ7SdHeADDXezYoo8N5fJ8i8VkjgOnNxd4MckqGb4MmWCL/Gl
	 Q7Mpgf+nrmkoQYM6Y/Bv5DqTaiOyXaNy7vKXRSgAaIpbCj5N3a3AMi4OV7ttHrXe2lUAj
	 7qUJTwOH3SoSM6DKOWeHFCxaTj+0trI//DjOrh4BQ3r9ZMiUURHnRsVzCULq5sID8Ye6I
	 lLAbfljTkoiw0FLEZ0Q6vKyz9xOtlPkpHw+HYqptcmk0C/mxKdSOwcS8K+cZmpWtMZSxs
	 zqFIckS3gj0yt5fCp9o+BF/ELPmZb94/gCwuiV3UsGgg2fEgUgSphRyxkjzPwGjngpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nB9rCgE7zOOhmEAqOY/iStjwp42ofXWy+WG/IW/gSe8=;
	b=3nAW/lZO4DxowX6G71YcL6rDxM75CJwtP65LrjWlorBvrxdXXXuUbibwIevbMj3GV6gr
	 7t6Rdutz2rOfitFb7asosrAFSqt/92+ayz0wJUyv2mTxRVunOqH+0iHOzk7lRn9L1Bj7Y
	 EPDCgB1csy4xxR6dGQQwA4Ko3nzF4Q03J9tQlI5S27PXoPBQ8VzZzZd5FHTeeTDODJGJ9
	 o1l8p/Kav6TBavuMur6oebWenKD+h8lrCfTzSwmG7YWzgRnfcKVWQBQJufnFFPWTFAAd7
	 SvOH9FJ4HPL8fOAxATpW4EIFoCuSemVWBV2KXSrGhtYswVITnN4r0ML4qhjXdSV8WLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Msok6479;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3FB5606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 21:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3FB5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Msok6479
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b7a47e4595so1660377b3.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 13:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797887008; x=1798491808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nB9rCgE7zOOhmEAqOY/iStjwp42ofXWy+WG/IW/gSe8=;
        b=Msok6479AE6m84Jk3QflFqEPO8O7w7DOZPKuDDHuTlhm6Sr4A6HU1UJ0RqiVVCOx0U
         hsuGJpjo7xQaYypmlW+j9lPd5JKg0PaaACoU4L1JvmvHQRCAEWmp4Xycrvf1WQ7FpBYW
         WMb+f/OKfqp+++NGC3sc7exe3ku7vdqUNK9EI1OQYFr9IxSP2jMcFyiw/YrwXjlPb3/I
         GIedLdlxxcPqRtipwdCRpBBK544cM/kuba6XacUiPs6e7pHYh+OXUwx7g6t/lDw8YAxQ
         hTzyXGbSKqUxnqipnwSX7Z5l8R/1t21Pqb3cLCaBR1dlo0UqyTdD8SQunSm7uCErRgQC
         xL3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797887008; x=1798491808;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nB9rCgE7zOOhmEAqOY/iStjwp42ofXWy+WG/IW/gSe8=;
        b=T6nDqwokXUAqmxbXnwBz7xAxjhoZdD+1bUHo9XKq0q54PNeRbiq/hr+Bc7kt4QTP2Q
         QkJue/mPiXwaeQD99GvnOPbp32WXOFl2tmd/yboNin8XaXGN8Z6+P3G0G2SDzUmvPiFU
         ysUvC0x5rcaY2FDKrKp38PXBr4lJwcz4TNYkT6GG/xfLQdTbu6/ydpFnQJy3lPuKE73X
         VvyxfKkHGDnZVilJ6grCfqwOtew0EkPNwkN0T7CKKfGzDuQSYcbL1nfNTaAa8nUc0ICT
         aOn9C7Y5Bc+YcrZOzod6WvLrgk9OSqAdPDMMrw5weQbxW8FG/k9PTGbOOZNwqVTN+3Mo
         jEMA==
X-Forwarded-Encrypted: i=1; AL+hErEgMnILXAI+dzMrEfcB50C7f69vJJ5WzqxV/OFltyWeSNYxRzFMonP43S1O10mvbO1b43SIUXk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZoxArIjZ5LjNT0JiwrAHbqBj+lCAIM3J3lLJrjV5WDy1tSJvh
	6pZME3t364TDHS+P+UnKxweBdnSy2g7yEONgxggLtaO/L+8anLBSEMoR
X-Gm-Gg: AZFdTZeSgFJSlRcy4rsoNawEOWcEUPmHBDdTTlUre62bRSfXl2nbx3MnDf/Wsm2mvZy
	AZ1tfgwHb5cQeIWNC8wht5X+JMoI5tB1wigC7SSYQQc8TXycJkDblG1kvP72dmF8RTPl7APyGf4
	s9popis+FC/hDJId9wIMxVX+FEkexjbwAUYVcHoNxNN+ERRXc0gqSkCiWKyqYXW7otlWKBmzCi9
	nnJr9gnthlPwZDAElC+OENaTA2H638B4V28L38Td3gT0faUuMOpazPZz0SQDVzsAT3xkSL8VslH
	ewbJCzy5B2rLEy2yFHJf4/n9CZgPB94fGM1fCcML9Qbt9QJhIuEUMRLHPp3gcEDarPxYAysA/ES
	FvOx/YiyNiKJ3CCuyMCHyyuGfd5p1MvoqaEbbEV7CB5ZQHuGYJoY+cCw5IYYki+uzYpO15sVwqS
	B1pkE6HX9kBDwpVG5jSl//LbG/G/NOcevC6ba8GZboIRYLVIoHyaTv36t+UrbuPgGADx9dCV3HG
	weXxfig/cDddUxLmtqIRUyLXQshFtRYeVBxdC6OXmvT5je8hch9rqGTp264ouPZpda4Ozz3SV0l
	SpebWfnlmqIfuoYvGyCzM2Jt3A5xEFAdrzx4ZvL1aLkvmmyYYiUjk9kgwpKubQ4P/Vxl39nIwWW
	+QXhuZQ==
X-Received: by 2002:a05:690c:2a87:b0:8b4:ca1a:3f4b with SMTP id 00721157ae682-8b9114bc146mr4752507b3.2.1797887007724;
        Mon, 21 Dec 2026 13:03:27 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:f365:831f:888b:1744:3725:f3a7])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b903e13000sm16240657b3.43.2026.12.21.13.03.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:03:27 -0800 (PST)
From: Matthew McKeever <matthewmckeever767@gmail.com>
To: matttbe@kernel.org,
	martineau@kernel.org,
	geliang@kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	dcaratti@redhat.com,
	netdev@vger.kernel.org,
	mptcp@lists.linux.dev
Subject: [PATCH mptcp-net v2] mptcp: diag: do not dump a released subflow context
Date: Mon, 21 Dec 2026 16:03:17 -0500
Message-ID: <20261221210317.1610900-1-matthewmckeever767@gmail.com>
X-Mailer: git-send-email 2.43.0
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

inet_diag holds a reference on the subflow socket and fills its reply
outside the hash lock. tcp_diag_get_aux() samples icsk_ulp_ops, then
calls subflow_get_info(), which looks the subflow context up through
icsk_ulp_data under RCU.

The subflow can be closed in between. tcp_cleanup_ulp() then calls
subflow_ulp_release(), which releases the context with kfree_rcu() but
leaves icsk_ulp_data pointing to it. If a grace period elapses before
subflow_get_info() takes the RCU read lock, it reads the freed context
and copies its content to the diag reply:

  BUG: KASAN: slab-use-after-free in subflow_get_info+0x5ff/0x860
  Read of size 1 at addr ffff888003cc9864 by task poc_mptcp_diag/84
  Call Trace:
   subflow_get_info+0x5ff/0x860
   tcp_diag_get_aux+0x194/0x6e0
   inet_sk_diag_fill+0xa65/0x16c0
   sk_diag_fill+0xb8/0xf70
   tcp_diag_dump+0x120e/0x19b0
   __inet_diag_dump+0x15b/0x290
   netlink_dump+0x491/0x11a0
  Freed by task 0:
   rcu_free_sheaf+0x1a/0xf0
   rcu_core+0x549/0x17d0
  Last potentially related work creation:
   kvfree_call_rcu+0x1dc/0x390
   subflow_ulp_release+0x2a8/0x330
   tcp_cleanup_ulp+0x6f/0x130
   tcp_v4_destroy_sock+0x10b/0x440
   inet_csk_destroy_sock+0x15c/0x320
   __tcp_close+0x9d2/0xdc0
   __mptcp_close_ssk+0x372/0x1540

icsk_ulp_data cannot simply be cleared when the context is released:
the context of a listener is also used by the receive path under RCU,
without the socket lock and without a NULL check.

tcp_cleanup_ulp() resets icsk_ulp_ops right after having called
->release(), with the subflow socket lock held, and the other paths
releasing the context either clear icsk_ulp_data or run after
icsk_ulp_ops has been reset. subflow_get_info() already takes this
lock, so check icsk_ulp_ops there: once the lock is held, the context
can only be dumped if the MPTCP ULP is still the one attached.

Fixes: 5147dfb50832 ("mptcp: allow dumping subflow context to userspace")
Cc: stable@vger.kernel.org
Suggested-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthew McKeever <matthewmckeever767@gmail.com>
---
v2:
 - Also check that the attached ULP is still the MPTCP one, by comparing
   get_info, instead of only testing icsk_ulp_ops for NULL (Sashiko).
 - v1: https://lore.kernel.org/mptcp/20261217194500.1004935-1-matthewmckeever767@gmail.com/

Notes:
 - Based on v7.4-rc7.
 - Tested with KASAN, with an msleep(50) in tcp_diag_get_aux() to widen
   the window: 649 reports in 20s without the patch, none with it.
   Without the msleep, subflow info is still dumped as before.
 - Also ran a test closing listeners right after accept() while the
   client adds subflows: no crash in 120s.
 - MPTCP selftests and KUnit tests pass (mptcp-upstream-virtme-docker).

 net/mptcp/diag.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/diag.c b/net/mptcp/diag.c
index 70cf9ebce833..59b123215b4b 100644
--- a/net/mptcp/diag.c
+++ b/net/mptcp/diag.c
@@ -14,6 +14,7 @@
 
 static int subflow_get_info(struct sock *sk, struct sk_buff *skb, bool net_admin)
 {
+	const struct tcp_ulp_ops *ulp_ops;
 	struct mptcp_subflow_context *sf;
 	struct nlattr *start;
 	u32 flags = 0;
@@ -30,7 +31,12 @@ static int subflow_get_info(struct sock *sk, struct sk_buff *skb, bool net_admin
 	slow = lock_sock_fast(sk);
 	rcu_read_lock();
 	sf = rcu_dereference(inet_csk(sk)->icsk_ulp_data);
-	if (!sf) {
+	/* The caller read icsk_ulp_ops without the subflow lock: the ULP can
+	 * have been released or replaced since then. icsk_ulp_data is not
+	 * always cleared on release, but icsk_ulp_ops is, with the lock held.
+	 */
+	ulp_ops = inet_csk(sk)->icsk_ulp_ops;
+	if (!sf || !ulp_ops || ulp_ops->get_info != subflow_get_info) {
 		err = 0;
 		goto nla_failure;
 	}
-- 
2.43.0

