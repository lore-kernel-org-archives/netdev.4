Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475894;
	b=YqE9uISiItHv61rMaoV6j+RKVKmqjNISvVnnlAAjyKAk9D1rm5c1q4KNnn8PhSHYed3X
	 nr45Mcz/WlXkTJxxW6Do+B7zksLwMDO64BrKbj5hh5SJ+SWtUGFtQ9qvDD0+qTB/bOHyn
	 wWgBzDB/bi/Fr6urr2jLC6o+YinNDq5ZUgIsSs4MczVe4cY7bJ4OQ8IksEsD7Go5shHo6
	 3DH3xAK9wA52wv6HsBhrmJyuzTpXeZcT0qLCT5PmbL+5wlPYO2bk/Ktwd0b6PQVFMhm8V
	 +bPsUj/zdBeI7sU4GDh2LV82h99CA9QGMJFw1R1gxOZ+kffxv0pN35aZX6pB9IMd2bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475894;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Subject:Date:X-OQ-MSGID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CI8qwsaZp7Ce1PPS6as4pXmLM/dUY1LkDUMLDdX88yg=;
	b=qt599d8AltWdi3wUHpr/8qK2hSjb4JJQJbrRhkuwaJB9/MHNYGKVYZ57TY7Ax3UHfAax
	 qlt3JnWkbfvPK/z2gvumSL1tvfsUOxRfHG+aVSA4SRriNxvujDfq8T4JU6YZ4xL7xgH4i
	 hLLIfPBFqFJqBIRJwpklsPxWYmiQQvkGydrI0URw/DN5xg/rVaM8nhy9GE8qXiLaaAOIb
	 p6alJvsQsrEh8mWgmtOXD4H1Bv5fNuZ9NkfpF+cgp9iqBcLq31Bztb4XXGT+XEuXRhjIm
	 iRIoo5vFEXd9IVnWSBIeG0enuhRtFbL9pyTw18XGbaFRnTSvpriCK8Pxp1c66FvqpYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=mSotCBGR;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC7C1606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 16:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC7C1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=mSotCBGR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798475889; bh=CI8qwsaZp7Ce1PPS6as4pXmLM/dUY1LkDUMLDdX88yg=;
	h=From:To:Subject:Date;
	b=mSotCBGRP5gfvZbrsfraNucZhzFTV2bArFkwGnyhNiiR+nhak4rlyxSnds4sEJGEY
	 RsBSUWM/tElUJtk0QBsrXRh/PVN55sjbOnwRJdTePoHWEXG+aekS6fkhy62E2G4xss
	 CcYFLy+wrm/5arDXeiXkxbUeSW6ujJHQAKzvuCoo=
Received: from martis.localdomain ([218.26.158.176])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 968BB2DE; Tue, 29 Dec 2026 00:37:40 +0800
X-QQ-mid: xmsmtpt1798475860t605op6i8
Message-ID: <tencent_EDDB8B52D7789EE4DFC50F8F36CCEDBF6107@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5mOqTLg6lYuRmSI17ASm6loCsqc7sosuYWRCIvsDpReoniE2bvx
	 J4PIU7lLawN8maLFv6iVh7o1vgJ6crh8d4wShgnSi8xtpLGcGAX2Ukgtpp7xTB6S0IfAlqLRcEGv
	 NN9qGM0nqVjmdczHmh5iDoOLBRarvzhLXU9WAhu1xtNu4svhyEG+aa3dIOK1n7q/EXjgFmDo1ZHm
	 rLAw5+IzXd0yFjG+JtwrVhg7EJFU3wL0qzU+piFcv5vj3cE1zO56D/eIZ0RgqemRLPB9uo1SJ3Rf
	 v6qOtfXAS5rVEshiaUrPc10tXvLF4nCQ9rz30NzTgQwEnNuZiZdkgZpVFdJcpG915IN0ObLZfZU6
	 /BR1l56NOfZN1gRzJ4JoMlAS1tzKZP/A8hrA/yLVnlOtjjTPfE/Y9XW/JUHlaSq4LxBLC4VlUbYb
	 UpoFa8MrMEFQEhOd+5WMozKeSJMyUGUWf/CMKsGT0TEXGit3Avox4O96gsYzphQoD/vxIT0MblpZ
	 RoLbpFrlaRmCIVij2Nf/cowxrYIfue3LlbwSKH4Izewo8rlLOmQ2OXDg/onu7ejMHEsj3tCcsEDK
	 TU8RAy+b8AX2X7BO/IFW8W2TqdSvv6fc+iHJckJhJAlx2lZ5W7f9yO9KGH2lHj7vMyqPgyhH/GEZ
	 e9Uni0mmQEw87aY5mZKhdjhXczzHPxksdpZv5h1JsdyhlpIJpmE0Uo/oqVcoElwQ+GOJ1bE3uAOx
	 EllOqwaBkjYOxxzBkOq+8jmaxhcKk2I2Bg7sS8+Q539YLsHORf5dOC87dSQ5upAbDIu8uN8OpG1c
	 07JiwVL2AMFydTyg34glTnJH+rR+NjYEu5yEkk7Bp6vH5TAJ1kZRZpTluQZvsmScIUnqgTkT3tGX
	 R7NexeqGzbB1FbPHuyXvKXl8GpoRhvishJAzVt4D/KEr7c9bBRtVGx5PXBJGZPRNKrEgATffid7R
	 gUjBdXt2Cf/lcgicaBWOlVdPWyfx+dGb3uxm93PaOH8zmSACxf9fRhjDsmJuvxP7UqxK8uum39AF
	 wvAw29Jmj7EF3eW7Wb/SnY4KbZv7eOpaVyS4qc9Q==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Haoxiang Lin <1328216639@qq.com>
To: netdev@vger.kernel.org,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net] ip6_tunnel: validate inner protocol before copying DSCP
Date: Mon, 28 Dec 2026 11:37:37 -0500
X-OQ-MSGID: <20261228163737.36801-1-1328216639@qq.com>
X-Mailer: git-send-email 2.56.1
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

ip6_tnl_rcv() selects ip6ip6_dscp_ecn_decapsulate() for every inner
protocol other than ETH_P_IP. When a tunnel has IP6_TNL_F_RCV_DSCP_COPY
("dscp inherit") enabled, ip6ip6_dscp_ecn_decapsulate() calls
ipv6_copy_dscp() on ipv6_hdr(skb) without verifying that the inner
protocol is actually IPv6. Similarly, ip4ip6_dscp_ecn_decapsulate()
calls ipv4_change_dsfield() on ip_hdr(skb) without verifying that the
inner protocol is IPv4.

For a non-IP inner protocol, skb_vlan_inet_prepare() does not ensure
that an inner IP header is present. Copying DSCP through an IP header
pointer can therefore access data outside the inner packet.

IP6_ECN_decapsulate() already switches on skb_protocol(skb, true) to
skip non-IP inner headers. Apply the same skb_protocol(skb, true) check
before copying DSCP in both ip4ip6_dscp_ecn_decapsulate() and
ip6ip6_dscp_ecn_decapsulate(), ensuring DSCP is only written when
skb_vlan_inet_prepare() has already pulled a matching IPv4 or IPv6
inner header.

This closes the non-IP inner protocol gap left by commit 8d975c15c0cd
("ip6_tunnel: make sure to pull inner header in __ip6_tnl_rcv()") and
commit 81c734dae203 ("ip6_tunnel: use skb_vlan_inet_prepare() in
__ip6_tnl_rcv()").

Fixes: 0d3c703a9d17 ("ipv6: Cleanup IPv6 tunnel receive path")
Co-developed-by: ShiRong Qu <qc_n3ep@outlook.com>
Signed-off-by: ShiRong Qu <qc_n3ep@outlook.com>
Signed-off-by: Haoxiang Lin <1328216639@qq.com>
---
Note: AI assistance was used during problem analysis and draft preparation;
all code changes and commit text were reviewed by the authors.

 net/ipv6/ip6_tunnel.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/ip6_tunnel.c b/net/ipv6/ip6_tunnel.c
--- a/net/ipv6/ip6_tunnel.c
+++ b/net/ipv6/ip6_tunnel.c
@@ -728,17 +728,19 @@ static int ip4ip6_dscp_ecn_decapsulate(const struct ip6_tnl *t,
 {
 	__u8 dsfield = ipv6_get_dsfield(ipv6h) & ~INET_ECN_MASK;
 
-	if (t->parms.flags & IP6_TNL_F_RCV_DSCP_COPY)
+	if ((t->parms.flags & IP6_TNL_F_RCV_DSCP_COPY) &&
+	    skb_protocol(skb, true) == htons(ETH_P_IP))
 		ipv4_change_dsfield(ip_hdr(skb), INET_ECN_MASK, dsfield);
 
 	return IP6_ECN_decapsulate(ipv6h, skb);
 }
 
 static int ip6ip6_dscp_ecn_decapsulate(const struct ip6_tnl *t,
 				       const struct ipv6hdr *ipv6h,
 				       struct sk_buff *skb)
 {
-	if (t->parms.flags & IP6_TNL_F_RCV_DSCP_COPY)
+	if ((t->parms.flags & IP6_TNL_F_RCV_DSCP_COPY) &&
+	    skb_protocol(skb, true) == htons(ETH_P_IPV6))
 		ipv6_copy_dscp(ipv6_get_dsfield(ipv6h), ipv6_hdr(skb));
 
 	return IP6_ECN_decapsulate(ipv6h, skb);
-- 
2.47.0

