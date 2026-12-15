Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342087;
	b=5TNL1Y64g95tfK29t8iPZOLwJX9aZG1LXfxxuV9bfc4uatqyRLChwbdor2EuUvA/dMv/
	 aZ8OP50RM+O3JaSc8EiWlEPVHp5akXgzDEY6v62XvGWHbWyEIW3NMQgVlBoz7S7p6QBUy
	 qh4JKL2XGnCu93woty1IofVmZHvbWQcvGadX/54dwZd7HuFYDvE802Q6ThOuNcAh/XRWl
	 PLwmhQbQhVu3eIdUN4IIUeybdK4oQ4h4CzqEG1GNQEAWhl2SF+HOT8zCndyWXsWIBPZOG
	 rSNi72Ti7afpCUYXQKyRPKOiqF1rFbQvsHYYJB8p27uOmNZ3hAYvenKeo1idH1IlYOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342087;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=9q2fMtoam6hxSgpwgTWqj4nkyVlQ0lO2gJp1zjwlsJs=;
	b=QEzcGZyVKSamiiUraZKrPtsPujpPzftsu5ZOZBmYLFYz9VFqsZ4wYApakh1D3NQWoA8J
	 15MJk4Pnhv5/dDaQOJ9ApQQCoaXGxbISLtecsLpeADf9HfV6tTCLUhanrEZcvy+1LJ+tn
	 UWE0ORmCLgh+rFKAvyUgIyxUOu9gN7fCUjcGpqiRicVt8AQ3tP52tcrDaWvvmMsNmDsUm
	 w7Fms7KWVnPEdZVqhPq56LoIKsgF0XF7g/WZU31bHFNndy4w28NJPk3dMJNxgD6jv9UVW
	 oFfLIf0/olQK6dEM0kXZ/zOTHhZEx4RhMdRAV0zK0WcpvMjqZPKddAH3HL07F83aq4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=MT626Rkc;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A84606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 13:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24A84606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=MT626Rkc
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jpdVn74rKzKtwV;
	Tue, 15 Dec 2026 14:41:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797342082;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=9q2fMtoam6hxSgpwgTWqj4nkyVlQ0lO2gJp1zjwlsJs=;
	b=MT626RkcE79FE4gED6QeNA2mRp4JbCyM3dr7AqlsPahN7Exa08M7GS28elxQeSTQQX5lks
	uczwlMrWgFB5ZTtGzzPjOL5VqyOpHs5CGmWjIaDTbU093RZpetGlaYN64YvJ3wklpdaC5S
	nIaVe60Ksa5kJTox0VEK3Q0bWgbBAZ+ynuz4Y9Y0hE1GIuQHbc1tnmFEOJfSAlMe+6Poid
	QEfNd/RuW7v2HbwOz1mGC3K9m8Y7JO/WErx8UWkMsP3bIyVstBko3AYzEAHeMyVumCwGYm
	YoMXG66prYcLEX8RAMMPGeqnenqYfOFOxugidEChX9GLYJqY3tAhzoL9/oW1JQ==
From: Qing Ming <a0yami@mailbox.org>
To: dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Cc: horms@kernel.org,
	alex.aring@gmail.com,
	netdev@vger.kernel.org,
	benquike@gmail.com,
	a0yami@mailbox.org
Subject: [PATCH net v2 0/2] ipv6: rpl: fix the in-place SRH rebase
Date: Tue, 15 Dec 2026 21:40:03 +0800
Message-Id: <20261215134005.64036-1-a0yami@mailbox.org>
X-Mailer: git-send-email 2.34.1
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
X-MBO-RS-ID: 9d08b8c001e91c0a3ec
X-MBO-RS-META: qbdb3m5ao4tponyzxnu4zxhshuc7xbqq

ipv6_rpl_srh_rcv() drops extension headers before the RPL header when it
rebuilds a packet for the next segment.  Patch 1 preserves that header
chain so IP6CB offsets remain valid.  Patch 2 separately protects the
MAC header while the chain and RPL header are moved.  Hui Peng reported
the overlap when the RPL header shrinks [1]; saving the MAC header also
handles the reverse overlap when it grows.

Changes in v2 [2]:
- Preserve the preceding extension headers instead of resetting IP6CB
  offsets.  The v1 reset also broke RPL segment continuation.
- Split out the MAC header overlap fix as patch 2.
- Include the decoded KASAN backtrace in patch 1.

On patch 1 alone, the KASAN out-of-bounds report disappears and each
packet visits the routing handler three times, but the MAC overlap
still makes UDP checksum validation fail.  With both patches, UDP
receives the payload with the hop-by-hop options intact; the test with
a growing recompressed RPL header also delivers successfully.

[1] https://lore.kernel.org/20260919210618.3028986-1-benquike@gmail.com
[2] https://lore.kernel.org/20261210142959.254926-1-a0yami@mailbox.org

Qing Ming (2):
  ipv6: rpl: preserve the header chain across the in-place SRH rebase
  ipv6: rpl: save the MAC header aside across the SRH rebase

 net/ipv6/exthdrs.c | 33 +++++++++++++++++++++++----------
 1 file changed, 23 insertions(+), 10 deletions(-)


base-commit: 3caa9b7e43fc622e8edefb207a69941472b46570
-- 
2.34.1

