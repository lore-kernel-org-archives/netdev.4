Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332097;
	b=zvyjJSGvqn7KJySRhN14+a6K4yJTzL00+MMnowgW2SWG3WBWW2f3wrPWnB0KRj4ZYDZ5
	 iTdV/LWktgxc2PfPIXEL6e/5fW2w6dZq9rPQWiyIDs9YyMwwqD0M/l+we1em6VztKk2WV
	 DDEUq1gypgqjZ5OJYmQz2UftU8neIrSzT2V5igH7jLk2yXqQ5VdF58RhB0faFZxQRDfk/
	 aeuX8IVg70jpFjpYMy7EXDfzGbsGW8W0rvd6HqTWX2oBasvmxNYpW4XbBEebRociHGEu8
	 65ZFfXkN8kUW3d/cDpfRDVSuSPQmawt9LBj50AI0/77fCgyAinshLCs+Uu0dEt62cUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332097;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1XM4dBsRgW05OJzwAa4jP2Sy0Cx1qb3SrVcpWIMPRzM=;
	b=1a6rjMfnjTcBwFuTsLTGH94wjDJDz5RT3h4WQTJXdKMQcjAwfnXLI2ELDkrRyOq4+uQg
	 ikhedB0C/9dLyblFHxcoO+A8pY11A89ltujHNEKfKAODZlDcAN9v5g8XCDd+sYEhUQHg3
	 KwqeGKzewtkCnss4J9eKnPkhT18D3H9POIMIdq6lvTdlxEKOrUhgIHjDXXMysMVtXTkw2
	 +xVXaDiGELrYS2vOOvmEp+NohzqXdRfOhAyI9AuWiRQYDlEoAEOHIbr7EgOosTTjZIQcc
	 EYs7hgiB/TEuFsOcYqsESyzt/jj2oClPNSMOnJr/pzmCkJklYMH3T2eUZLUYz3R4YiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b="kIjuyp/n";
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=IyrKzuA0;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF2B606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 21:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CF2B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=kIjuyp/n;
	dkim=pass (2048-bit key, unprotected) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=IyrKzuA0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796332093;
	bh=f/gbZC0F+pK3jnkbF2OZJdRcvfBl5zknDguqUK6+y/Q=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=kIjuyp/n6u8PANl7/lWmE+QV8nWnfHVrYy8IL6ro5nMxDLPeMSeixip2hgL8p8Rz4
	 kEZxUUrY+QMyDr16w0va7hlfdlQbzwHRZAZGoY1Hl/MaQxJUKEl6QJU2wYJMJWTDGb
	 uTL2AlCtSckK3lpAOw8JUNjNemad0kuKv8mkik6XYJX1nQFVpC4niTiRd3YeF5NBvC
	 hQQrz+npaaeUsA5N3GTzrnzV4fnAF0dT1iW/ZiCxLdrfu4tjH/U+t1+78Y28RRvm17
	 nq+23f1ocuYentuehQEh2xqaHgDfjua/gJ4i0s9GGAgkbkLT1cJk9NKqMwouzvyKoN
	 Nuvg7mYhSCBww==
Received: from kr1-hmac-real-2 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id TIFYK+7rQIKsZS7Isz71+Q
  for <netdev@vger.kernel.org>;
  Thu, 03 Dec 2026 21:08:13 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796332093; bh=f/gbZC0F+pK3jnkbF2OZJdRcvfBl5zknDguqUK6+y/Q=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=IyrKzuA0xHox3ufqJ6nPG1/JL4ABuUsDmLKpwDXZ/073cLHndNU0VoHAWnLKaETv/
	 6w2OgPGHbt4DnSpXsGFTjLQAMkg/d4LoDCKAIqW8q/aTzR60BXP7DT5fFzrGa3NRu+
	 2xRnz2V4s9k3EhgC91njFcwJiSHswC3Kk0AbUCATEBYKKGcn2z16vY7yjwUMl5jp8k
	 gJxIfVkfsRrUR8+97el31GeUNcBVtHCqcg/69tZJBF7wd/AUZZxPArFopPMs5XyBGg
	 rhPIYcKocunSqmYPQMwMfX4ahLSTX09f3A2L+Uc+ELFqk+kYl4vHV96fqrbgzEAYg8
	 NqqhpEyps81Yg==
X-Session-ID: +wLYDthuQ36iVFITysT9fQ
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: V9nlKoMlFqJZ+HmZaxMl+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id +wLYDthuQ36iVFITysT9fQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 21:08:12 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Sabrina Dubroca <sd@queasysnail.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Radu Pirea <radu-nicolae.pirea@oss.nxp.com>,
	netdev@vger.kernel.org
Subject: [PATCH net] macsec: reject lower device type changes
Date: Fri,  4 Dec 2026 06:08:12 +0900
Message-ID: <179633073717.3973710.645966213375260560@skku.edu>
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

MACsec devices require Ethernet lower devices, but a stacked lower
device can change its type after a MACsec device is attached. If the
lower device gains a longer address, macsec_set_mac_address() passes
its six-byte old_addr buffer to dev_uc_del(). The address lookup uses
the lower device addr_len and reads beyond the stack buffer:

  BUG: KASAN: stack-out-of-bounds in memcmp (lib/string.c:665)
  Read of size 8 at addr ffa0000000b36f48 by task test/115
  Call Trace:
   <TASK>
   memcmp (lib/string.c:665)
   __hw_addr_lookup.isra.0 (net/core/dev_addr_lists.c:215)
   dev_uc_del (net/core/dev_addr_lists.c:880)
   macsec_set_mac_address (drivers/net/macsec.c:3770)
   netif_set_mac_address (net/core/dev.c:10267)
   do_setlink.isra.0 (net/core/rtnetlink.c:3246)
   rtnl_newlink (net/core/rtnetlink.c:4252)
   rtnetlink_rcv_msg (net/core/rtnetlink.c:7169)
   </TASK>

Reject NETDEV_PRE_TYPE_CHANGE while MACsec devices are attached, as
macvlan and ipvlan do for their lower devices.

Fixes: 25a00d0cd691 ("net: macsec: revert the MAC address if mdo_upd_secy fails")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
This issue was found by an LLM-guided test generator.
A reproducer is available on request.

Reproduced on mainline fe6ff8d5d675 (v7.4-rc5, with KASAN); the
patch was tested against net (90ae4042bd9f).

 drivers/net/macsec.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/macsec.c b/drivers/net/macsec.c
index 240ba0ae07d1..5dd6f18cd186 100644
--- a/drivers/net/macsec.c
+++ b/drivers/net/macsec.c
@@ -4508,6 +4508,8 @@ static int macsec_notify(struct notifier_block *this, unsigned long event,
 	rxd = macsec_data_rtnl(real_dev);
 
 	switch (event) {
+	case NETDEV_PRE_TYPE_CHANGE:
+		return NOTIFY_BAD;
 	case NETDEV_DOWN:
 	case NETDEV_UP:
 	case NETDEV_CHANGE:
-- 
2.43.0

