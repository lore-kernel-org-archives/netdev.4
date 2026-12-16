Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422652;
	b=nZ25saa2rhAlXESUFgv2PngALFEJTvuX1g5yz7m9hA3bfZaLDP5YJN9va0gEW5BK0I+B
	 f5BJH2ezrbCqa9Lmy5mJRlgcxeLDwr3DwW2wAZMbHMelZpUbC8SDNjyhCw4jILV1j7NMr
	 LEnLWxNerdJPpFLTiaSibYtRTGDO+zxshY2oIGP91sIxfKICDUBwdpF2jyVU1GiJDPsLt
	 BP2TVT+4CAYLHSh+R71TydkQQrXSzSbdqHwUa51aQncpmOUE/CiGRlMpKPyCVBCmbGr9q
	 TR7gBeWA7iCdEp3+WsD0643onT/q/wjUq+6TUtRsK7kWEZI+SVnBe+PAN0glEce6q4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422652;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FHfUfkvk6Y7fmmMg9ZLdc+heRqvXJCkted29gqgWlJk=;
	b=1U4eeJoA4IWx20zUGqC8nkuyZUGivJHMd0fWrjXtCffDgv1xICSoX0pbj/cNfnG/4y1z
	 RwI86XMy4B+6kdVcjfAp/zK4usV7msP5MCuET5Gh8gOzDrhEdnTQvoK21Yx0giqOf1cVg
	 YCY+w7N05rI0TYTtYSW4jSg1/b9pwA3mZ1S5RVtWdDep/zc11N1IWQfY8zH5IHQLEajeK
	 JzHBNLwfkBTMtQEi1SU+7sAsANB7CYGl5MAQR3wpIkdfKS8JCwR+fZTa1UnCzMNG08+yX
	 DbeR6ZHDAN+UEDzbozWB6Tkr++x6Hvk1z25cwlo3v1Bl7oHqGGMTC/q3GU7fYKgNrMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nV2JuRf0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF6D606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nV2JuRf0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B21A91F00936;
	Wed, 16 Dec 2026 12:04:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422651;
	bh=FHfUfkvk6Y7fmmMg9ZLdc+heRqvXJCkted29gqgWlJk=;
	h=From:To:Cc:Subject:Date;
	b=nV2JuRf0LhKPd9c9aObbmowtQTWa8yJI/Co1f09ras9Jujb+yrMHncfsXX/z2orUr
	 TYMJUPnlEHaywS6Ww5GyWBMuaEJQOIhiwlkFBgFfNvbFUnaO79sq9kGFpl06krZpTo
	 WS2mV3b4v6lDnX+70/y2btQZhgS5qNITEWbxm9pQPWArtgIlQEc2NjT6q9HhKAgXxh
	 bICKLrtWMAXA0jWubiNqSLqtB9A30CPA+EGPze+tWUrjESagLqJSEahRPyWjv3QQc8
	 RqHO+3K0nph9mkQkg7PwHkzLEMrTY5XFcPgCh5XNIMPngnMOrlPqhcCG/dGDUcF2y3
	 k38Oy3VbiBcIw==
From: Eric Dumazet <edumazet@kernel.org>
To: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Neal Cardwell <ncardwell@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>
Subject: [PATCH net 0/2] tcp: do not let tcp_data_queue_ofo() drive sk_forward_alloc negative
Date: Wed, 16 Dec 2026 13:04:02 +0100
Message-ID: <20261216120404.199298-1-edumazet@kernel.org>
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

Manas reported that sk_forward_alloc can become negative when an skb
replaces smaller ones in the out of order queue, because the covered
skbs are freed after memory was scheduled for the new skb, but before
this skb is charged.

Under tcp memory pressure, this can trigger a WARN_ON_ONCE()
in check_copy_size(), called from tcp_sendmsg_locked().

First patch fixes the issue, in the same way tcp_collapse() was fixed
in commit 031c403d13e5 ("tcp: do not let tcp_collapse() drive
sk_forward_alloc negative").

Second patch adds a packetdrill test, failing without the fix.

Eric Dumazet (2):
  tcp: do not let tcp_data_queue_ofo() drive sk_forward_alloc negative
  selftests: net: packetdrill: check sk_forward_alloc after ooo replace

 net/ipv4/tcp_input.c                          |  5 ++
 .../packetdrill/tcp_ooo_replace_fwd_alloc.pkt | 53 +++++++++++++++++++
 2 files changed, 58 insertions(+)
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_ooo_replace_fwd_alloc.pkt


base-commit: a219d9ce3b857f5ee15fd9c410213d24e78a56e4
-- 
2.53.0

