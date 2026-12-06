Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582844;
	b=DiINb8FEfNOjHoR/vwQXAOiFah1TaWG5Ji1D3mgwlGFaKRlqAenZ8lRE9Ghi9ZhkM0Go
	 g1bMUs/B7a/wW6FSqoSiB56J8Z7xuG5IAB8OMpo+xlxTnuOyOIkIDEqCuldVu1Sjd9qQm
	 MEPpNcUIAkPA9l21eugZDPP6uKIr0a0cPzMY/atkKbg4uIr3zlnE2zRXMzoSf2cG2GSzz
	 v6/GML32RhZmrmp+bU32P/TB27AGbBztoPkXlNxOqktN3JjfsvrxgIU04zqKrJVvZ1f4E
	 lyJdLaEm/FjmTDFJjWRFlfCCfO2+SoHgRujgF1pFyPC1TglEMouAfLZvjUmj3o83xyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582844;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status;
	bh=47w3v/GbG+g0Q47yC61reKlMixmKHUrrG353MnhCtq4=;
	b=v3SYeiTd9pYbm6dlbyywLdogsBSF/OhP59FeyHnLZn851b4wOjztxMJ9l/mZ0yT/LllX
	 MRMdQsnvFt+9ioF/03ycT6V40loIR4ncZtgWhWFSpnxj5HNy7j7i/qnAeYOn5Nz+/zNhy
	 DXtNgfta0SduPyKURrbjnbiKzwXSzVomEP2SpZLnlj04iKavC4NxiY84xesamLNVjZavv
	 PmKEoxTBwBlFbcd8NoxOQyQ/uk8F+4anL5Vr6Yx3z88pR07IuErpYtyqBGohBFOifZOvG
	 O+py/As2+77Yv5rXSKhGUCz9rx54t8K0ecKsU7/J4PitH/RvIZNt9UXS1Ji9/C94RYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=lRL6ZIZM;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=JODsO5xV;
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp-2015.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24532606A322
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 18:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24532606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=lRL6ZIZM;
	dkim=pass (2048-bit key) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=JODsO5xV
Received: from smtpauth-2019-1.uniroma2.it (smtpauth-2019-1.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 6B6IkXQI015765;
	Sun, 6 Dec 2026 19:46:39 +0100
Received: from localhost.localdomain (unknown [160.80.105.87])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id E5CE3120450;
	Sun,  6 Dec 2026 19:46:29 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1796582789; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=47w3v/GbG+g0Q47yC61reKlMixmKHUrrG353MnhCtq4=;
	b=lRL6ZIZMHTaucr/9KWy+zlLZaGjHHxGXJWE++/ee0+O1eTJwyUXIxDhwQGKeqJLpGfD4kD
	PN2/X1hKmB85hkAA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1796582789; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=47w3v/GbG+g0Q47yC61reKlMixmKHUrrG353MnhCtq4=;
	b=JODsO5xVty4iiAIuMqXUk1sW+onLzZnMUerek3+d3QdUHCJxLSox4tvhfTiEagsibPP9fm
	QMq/VFL15TEWVAakxQTqQ1cTFUb3wJt7+8Ethr4k/MKC9i7x/FOe321H2+876aqo75gk1C
	xCRhgK59WFA9AQKwdFQzO7ANdwZ7VaS45l/9CrakFK6qf+JwIsNeoRKFn+Q4jfE5O++9PW
	q1uJsgl68wOvpJmJtGQ7znxSDT/CNL3Wdp6GG/F9nvmoxT7xc4D5PlLeGZMeBjB+Ql1TdW
	k6wVw8BXghAzPHgnSa8YuEASZ6/+iScJcKlOF4ALZTHC2FFFjcGcla7d8J8IoA==
From: Andrea Mayer <andrea.mayer@uniroma2.it>
To: "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
        David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
        Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, Kuniyuki Iwashima <kuniyu@google.com>,
        Alexander Aring <alex.aring@gmail.com>,
        Stefano Salsano <stefano.salsano@uniroma2.it>,
        Hui Peng <benquike@gmail.com>, Dickson Wu <dickson.wu@certik.com>,
        Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: [PATCH net v2 0/2] ipv6: rpl: fix skb->csum and unclone the skb
Date: Sun,  6 Dec 2026 19:45:11 +0100
Message-Id: <20261206184514.38-1-andrea.mayer@uniroma2.it>
X-Mailer: git-send-email 2.39.5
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
X-Virus-Scanned: clamav-milter 0.100.0 at smtp-2015
X-Virus-Status: Clean

This series fixes two issues in ipv6_rpl_srh_rcv(), which processes the
RPL Source Routing Header (SRH) of a received packet:
 - With CHECKSUM_COMPLETE, skb->csum is not updated correctly when the
   SRH is rewritten and when the Hop Limit is decremented. This was
   introduced by commit 8610c7c6e3bd ("net: ipv6: add support for rpl sr
   exthdr").
 - The packet data is modified without first uncloning the skb. An
   AF_PACKET socket on the ingress device can then read the modified
   packet. This is a regression from commit a2f4c143d76b ("ipv6: rpl:
   Fix Route of Death."), in v6.4.

The series is organized as follows:
 - Patch 1/2 fixes the skb->csum update. Since it updates a copy of the
   SRH, Segments Left and the destination address are now written into
   the packet after the pskb_expand_head() that comes later in the
   function, as patch 2/2 needs.
 - Patch 2/2 replaces that pskb_expand_head() with skb_cow(), which also
   unclones a cloned skb.
   It depends on patch 1/2.

The series targets net because patch 2/2 fixes a regression, and
patch 1/2 is the base of that fix. One other issue remains: the packet
is not always rebuilt correctly, for example when an extension header
comes before the SRH. It was introduced by commit 8610c7c6e3bd ("net:
ipv6: add support for rpl sr exthdr") and is not a regression. The
series does not depend on the fix for this issue, which will follow for
net-next once this series lands.

Tested in a VM on net/main. Without the series, the copy read from the
AF_PACKET socket is modified. With skb->csum computed by an nftables ct
rule, UDP can drop the datagrams sent through RPL segments of the same
node. With this series, the copy is unmodified, and these datagrams are
delivered when no extension header comes before the SRH and the
rewritten SRH is not shorter than the received one. The packets
described in commit a2f4c143d76b ("ipv6: rpl: Fix Route of Death."),
with up to 127 addresses, are still delivered without any kernel report.

v2:
 1/2:
  - new patch, for the skb->csum update when the SRH is rewritten,
    based on the diff in the review of v1 by Kuniyuki Iwashima.
  - also update skb->csum for the Hop Limit decrement.
 2/2:
  - merge the unclone into the existing pskb_expand_head(), now
    skb_cow() (suggested by Kuniyuki Iwashima).
v1: https://lore.kernel.org/netdev/20261001182136.33-1-andrea.mayer@uniroma2.it/

Thanks to Kuniyuki Iwashima for the review of v1 and the suggestions.

Thanks,
Andrea

Andrea Mayer (2):
  ipv6: rpl: fix skb->csum updates in ipv6_rpl_srh_rcv()
  ipv6: rpl: unclone the skb before modifying the packet

 net/ipv6/exthdrs.c | 47 ++++++++++++++++++++++++++--------------------
 1 file changed, 27 insertions(+), 20 deletions(-)

-- 
2.43.0

