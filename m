Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796361090;
	b=av8HOKH7/Hb8Q2hfaJzRgomGYt0dwlvRQ5PeZk8bDsRw9eB3pwiaqHnHJb64v3GDzE9A
	 kqXSKt5gLPw9hRvDZE/X7GWn0R8uDzpBCGsmAg+FJMD43tneSoxpRjz/SFjxjZirQh91J
	 qYZ8iVgxGk5CYl8TLcBzFS+DFcz6RLxL6j6QFgkcqIwTCJRiKGHYGeg+QmeeVgTzZjHhi
	 256UnVlEItSWOKBqw163dmEzfDjBq3v6rHYX4DXDI4ESHnRuV4wodX592DuXv7M0IDQNF
	 kAbFpENylUR167jG1RvRYj2WQOePQuOYeUf7aFYZCrPHXCpARtwYIJEzvILbDGOiOzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361090;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0BuGoWJ9ktChrsNe/mq+70OjM4CygQ9n1+L8p3EZvIk=;
	b=Z4P64tTdm3EaOqzVWKjfvaf0GdaO7JDJDtPDty6/NMHL7g1aMnaKZs0EEag3EKNyORjb
	 0hzU4AaMAwZzChj7lW4VZDhHhBlCdxW+kdBeE+I5rqmyHMtSOFZdWoYrAqBLMF/ZOnC/Z
	 GS9FmKgJh0OJxMVJfbPR544cjAlRZU4Kkk2kwOxxpXjUDZ2ZZ+9UBMnrgp+1qnlIJQaNn
	 X3FT1DMev9nbXf2YN1qjJVjlq4JFJJdXm/eniHQzY2AurpugZIS6Duhg6FVrb/KeIgskR
	 4CATwtd0b2NifIZbu1BGugEdemz1b0PnvcVZrF+L6HwUz3Y5NgAFVYcD99OUpLdeYvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=sQcyCpLn;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=elg2i3ni;
	arc=none smtp.remote-ip=125.209.209.75
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 654B9606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 05:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 654B9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=sQcyCpLn;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=elg2i3ni
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796361082;
	bh=UHkq7xmerD6+1L7Ees8sVBZSpwQ09OmGGisD2qMKMcg=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=sQcyCpLnE0xZEzlQgPxkKfJcGdqjAfY+8qhzvOqzDze6YYWXJomUROIFfUZXKqoxy
	 TZLOejkrfVcIuAr84nU2zJUatldW6+AkAKRTDrjm/55sVHO1ok7KceL3ZOwvtE9tig
	 CMnF0yHJYhSO24xelDxR/nSCXuXdzyf7hn90NoW6f90gw9cwi+mbFjJzhrFkKF8Zit
	 5Ww8izlw+zVJj0ye+vMIsrv45oMLxf/hkZ/KjITIczDiG23zIsf2O3wRLVvSa/kMpo
	 evSeU9wp11fpd0WduuzJla/sw/5SOYbQi3298P3byGhoLsBIxlX+qo+9X4zY+h+PCs
	 f0M/PsMzFyEPw==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id YED+akWPTcaRNUX8NyZ9Xw
  for <netdev@vger.kernel.org>;
  Fri, 04 Dec 2026 05:11:22 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796361082; bh=UHkq7xmerD6+1L7Ees8sVBZSpwQ09OmGGisD2qMKMcg=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=elg2i3ni4N42h3OYvbKLVozVtygJ6BXZ8m8IuhMl5nIMyZpVCaCDp6JkRYcbxCf9z
	 xn9eXqXmYpBsNJR4MLoGmiTzJdeA401hARWsXxx4D96qgScS5TVh1GNHv93kWdHYPR
	 uUugBMWzoIXj5ZlE7J3ALKNf4OCZ+lbz/WLVu2w6+YxKNGcYcHLIeqT7SibOsNqZwq
	 uC8uhFvYcepy5dE4GO9PA6PbGSfCSKRf/tHShrEpCjrER1DfedrakkzQkpNSuMButl
	 1vnNwFnOj0GdqpHRVN+ltcGbxh5fx2fqWFFsHOWg+/4pCPnSQpBGdOvdbS1IDHnW06
	 A3KiNVyU591lA==
X-Session-ID: nqjSfjnvQD+ItYJPdSv2ZQ
X-Works-Send-Opt: wdKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAuZjAuraAvqKAU/FokYjHmm
X-Works-Smtp-Source: YdYZKqMlFqJZ+HmwaAM/+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id nqjSfjnvQD+ItYJPdSv2ZQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 05:11:21 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Matthieu Baerts <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Geliang Tang <geliang@kernel.org>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Kalpan Jani <kalpan.jani@mpiricsoftware.com>,
	netdev@vger.kernel.org,
	mptcp@lists.linux.dev
Subject: [PATCH net] mptcp: pm: preserve the port when removing ID 0
Date: Fri,  4 Dec 2026 14:11:20 +0900
Message-ID: <179633974213.577499.3953204420789445318@skku.edu>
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

The ID 0 removal path copies the MPTCP socket's local address, then clears
its port before looking for a pending ADD_ADDR.  An ID 0 ADD_ADDR that was
announced with a port is stored with that port, so removal misses the
entry.  A later announcement of the same address finds the stale entry and
warns:

  WARNING: net/mptcp/pm.c:451 at mptcp_pm_announced_alloc
  RIP: 0010:mptcp_pm_announced_alloc (net/mptcp/pm.c:451)
  Call Trace:
   mptcp_pm_create_subflow_or_signal_addr (net/mptcp/pm_kernel.c:377)
   mptcp_pm_nl_add_addr_doit
     (net/mptcp/pm_kernel.c:983 net/mptcp/pm_kernel.c:1049)
   genl_family_rcv_msg_doit (net/netlink/genetlink.c:1114)

Use the port supplied with the removal request.  Portless removals continue
to use zero, while port-specific entries can now be found and removed.

Fixes: 2ac7d6e62076 ("mptcp: pm: kernel: drop pending ADD_ADDR when removing ID0")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
This issue was found by an LLM-guided test generator used in our research prototype.
A reproducer is available on request.

 net/mptcp/pm_kernel.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index f7396628490e..99bc851408a4 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -1151,7 +1151,7 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
 		lock_sock(sk);
 		/* Drop a possibly pending ADD_ADDR for this address. */
 		anno_addr = msk_local;
-		anno_addr.port = 0;
+		anno_addr.port = addr->port;
 		announced = mptcp_pm_announced_remove(msk, &anno_addr);
 		spin_lock_bh(&msk->pm.lock);
 		if (announced)
-- 
2.43.0

