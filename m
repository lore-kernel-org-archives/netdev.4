Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013131;
	b=bp6g05Ln4GJik+0kWAd2RqlxtR7YsD6SSt8KbnYZ8AFcw9Jus9iZYrFVz6FyDwdlO9s3
	 qh7E23FZ/eOaD7gSg9u4Rie2ftRt9uCxrXouMwHKLk4BBhPz1Vpds6A3u8XNSKu5HqSRC
	 hlkXB2B2CtBT4pb+D7n6i8F+JnazSXNe2sDOGim+G6Va9cj5CW6dFrMItw44T2BlPc0cR
	 yabcKwS3rIF1iIcxbe7zXh4D1wq4O1uxjx9TaztWwhmHM/EJdAGRCBuIIGUz276TpYti9
	 InUyS3q0+/9TjgEGUG43kkEe/g035HXa6l1+2hvg9L5S9yQGMT0DIQlqKrxj6N9bfLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013131;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-META:X-MBO-RS-ID:X-Rspamd-Queue-Id;
	bh=ZrlAZdrCzDgdoGXJaAAVHiiIMxTlk92bJa0chipX5PM=;
	b=Hzu8Fyymw9p0jFNIL5RLpPOb/UYlVL/NQbIdsnJU3LLqqXgqgCmHCeZ4+GrBujfiYN/n
	 zdIbkFrOcodzSYb67Q4UHt0fHA4TWgbT5fgEBPuO1gQVWx0t+zVzv44gy87wGrPywkYho
	 d2D32rVmhRhwulqiZnyRmxRI04fsEg6ESeD20rMg5KZFi0edplU1MlNjjVhhb/H3GmV/t
	 Ui7SoQGxXJqmqbCkoTF/rRoNDS55cFgbND4h8mFZauH8OKf8GqsCqFix8UCrlSmUV/Fij
	 iDM3JKoe9XPyFFqDiCc6s34Otw7DgOhcMmBUPC9jEGEqI2lstlGS124FDX29NGwVLDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=WlDzq8jK;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95078606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 08:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95078606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=WlDzq8jK
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jvPgN192bzMm6r;
	Wed, 23 Dec 2026 09:05:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798013126;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ZrlAZdrCzDgdoGXJaAAVHiiIMxTlk92bJa0chipX5PM=;
	b=WlDzq8jKiFSsBbFdXNsFBB6XKmNA1kLefvTcfNPJxMHI5JdMaEpPKf+jyuEcoW7ZyfsuTc
	xj4hE3RBvqNJ+dySNDpcxAYbuPSuT54jcFc0aiw8cLIGk/zE8HLN1bkVotzDqZO9eVqaRZ
	O0iW911ssMs9GrHedHH459r2B+vC+eiW9nZizaX/xl2KfYGfgTCxUIYKDQLXlQO49REbVe
	2OikWePRmXZdxwTSB2Lw9AeNBfDXZy5nr/ge4mE3ePDiS5BJGqJPSMdfLSDPDrsoyjHI5R
	shMg0x6xqm0JZK4LofVzPM0e+n3SjvayJ8wVeu6mUBnsO6HPwH2McJMjoruyJw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of a0yami@mailbox.org designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=a0yami@mailbox.org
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
	benquike@gmail.com,
	a0yami@mailbox.org,
	netdev@vger.kernel.org
Subject: [PATCH net v3 0/2] ipv6: rpl: fix the in-place SRH rebase
Date: Wed, 23 Dec 2026 15:50:52 +0800
Message-Id: <20261223075054.406709-1-a0yami@mailbox.org>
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
X-MBO-RS-META: 4jt5qyz33e6rgorsj6dg7cksgu94b69d
X-MBO-RS-ID: fc06dd153e751f75556
X-Rspamd-Queue-Id: 4jvPgN192bzMm6r

ipv6_rpl_srh_rcv() drops extension headers before the RPL header when it
rebuilds a packet for the next segment.  Patch 1 preserves that header
chain so IP6CB offsets remain valid.  Patch 2 separately fixes the
overlap between the MAC header move and the header-chain copy.  Hui
Peng reported the overlap when the RPL header shrinks [1].  Ordering
the two copies according to the direction of the move covers the
reverse overlap when the RPL header grows.

Changes in v3 [3]:
- In patch 1, trim the KASAN backtrace and remove commit message text
  already in the cover letter.
- In patch 1, fix the local variable ordering.
- In patch 2, order the MAC header rebuild and the header-chain copy
  according to the direction of the move instead of saving the MAC
  header aside.

Changes in v2 [2]:
- Preserve the preceding extension headers instead of resetting IP6CB
  offsets.  The v1 reset also broke RPL segment continuation.
- Split out the MAC header overlap fix as patch 2.
- Include the decoded KASAN backtrace in patch 1.

On patch 1 alone, the KASAN out-of-bounds report disappears and each
packet visits the routing handler three times, but the MAC overlap
still makes UDP checksum validation fail.  With both patches, UDP
receives the payload and the hop-by-hop options control message; the
test with a growing recompressed RPL header also delivers successfully.

[1] https://lore.kernel.org/20260919210618.3028986-1-benquike@gmail.com
[2] https://lore.kernel.org/20261210142959.254926-1-a0yami@mailbox.org
[3] https://lore.kernel.org/20261215134005.64036-1-a0yami@mailbox.org

Qing Ming (2):
  ipv6: rpl: preserve the header chain across the in-place SRH rebase
  ipv6: rpl: fix the MAC header overlap during the SRH rebase

 net/ipv6/exthdrs.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)


base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
-- 
2.34.1

