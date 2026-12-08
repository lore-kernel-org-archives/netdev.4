Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796694732;
	b=hm+EK3R1KOUD1TQwLSk06s6I03Y3XAQG4E/41jY4ZiDbtLaqgNaCdCAY7w6LEsmhWkJd
	 y5YFdjqAuWCgYZMpQ7e8fs6VGXJHxGWGjIbrVbGatYsVv5UXlaoRd5kmauTACuh5toYOz
	 eFFBISpMnXYsVqlFb7+WsnMyx/TV/L7VaVJx0lJ1v+CpeuZ350A5TfkdFDmixyaKTWkfP
	 b2gURufEZWN1XrJHJjchQbdzVMPJWBx6VvFToL/WJi0QGaEy6olykXO4S8gX3nuO4QieI
	 jP67UuLGDXwdwHpKjIuOeAax8duNKD2WNRXxvHCe8ipGwDHBVIG9Cb8U7/1LDNMcP6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694732;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=jTV5TNOI1Vo/eBiim4wlKxKtRWozz2746LIX4Oo15FA=;
	b=QkqR9Jhyzt76QBmD1uFjt426n5372qYQW4M0fdc+jTucLcWgpFwAqy0Bey7BCky/VJmx
	 FvMoSg792sMsEzTqXv4heUd8Hc3wmFbvcNDAkyk7iioud+wBKn4n4WcDlB5ufmU5aIRA0
	 Yhbtb5aeEZy+U9wbZZeqPugt/ss4zbg37DsX4/xYlbEUAUQarYGQCHsberIud+oSYrZod
	 qZxEFypqG2k2LpNzmtN61V2iC2kCUAuxY7PAPlScTUhiyx6S3AysQr8BfFlaZo1Y+pYX9
	 PXCq1jqrbSGVvF1EZj+vtB0HxSW0KDaEn2Pne/6GJW0msYBPELVOL6JyU5DCd7PnbzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUBJBKFU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A898606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 01:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUBJBKFU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796694732;
	b=vgHDAMlaj+kH71IDW8uCQuLJr4iS2tDc3spQtL6iqKePQix//bjfKVqubFRg2Rf3Sni/
	 XpXsfJmmmD7+h0fUpH5YqwkNaycbfYDViYm0DLmlEe9Bt+05rA8nyGZxKcSQwc0frEiYS
	 qEEAjf/atlZvzfhZH7cgLvwfaBteFkSblpLv/X+XB3bPefvwsVVoZ1jbYa7EA6C+qg8RD
	 GSpMGTb6pUWGhF+eSKIaQC1sSBECsa1HFW9MNk7kJBWxbswUTvhhw2yh/cIzSl7bJ0Pw+
	 7Je/hpZymXUUdtrM9GiYRQU1a4JS86lvYf4PNcR1MrTE5IIqDzQxkrgEuE4aAxTsrYg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796694732;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=jTV5TNOI1Vo/eBiim4wlKxKtRWozz2746LIX4Oo15FA=;
	b=dHO5bYIAd9RqWkRaP4hgBe9SycJg+Ngb6ZvUCE38WbG1BqItsZOqslep+R62+8Znxgbj
	 5m7C83Gp6Ttlu2e6NfRnWzaDykrdhGRqt5TZr2gzXEMMg6DAgCx+Nw7iPFIO8BYlMbc6F
	 Z7W1tRstWL/lejE5/6NPnBk2bxmyfHFiL3c74XhijmB+VS//wxls+ietojm6xmivsv15y
	 85LWdhg7NmnrsMhQ+2gEA5Q2xiGv70kpIB+0gKIYvbLDXuk/Wni2pR462Mx52UJqd0mKB
	 TTBIXSgsVrXXwRwpFeW4QQn0lQys7AjddGuO/Tf2bh4xgJ1zgGPrznHl2LTDOggdmzw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8FF611F00A10;
	Tue,  8 Dec 2026 01:52:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694732;
	bh=jTV5TNOI1Vo/eBiim4wlKxKtRWozz2746LIX4Oo15FA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=gUBJBKFUR+wvQeI5CN/UZVz+8RwP1heMXfUhq3il29F/JC8QwTMt2JP8SnXFgLWLy
	 +HEVHzlabycl/U/YVjNpHEK+FK48Ozbp0YXS8PYp4D5iZb7G+DBCXig9DQSkxCsmjV
	 cNVVB7Le+SmnFSUaklr4R9mZ+0u0aPawJK2FztLYTp3hg8Xh+LaKNNfucOGftti+UG
	 vP+lCHh0kLrLLConL4LnIRSBmhVrWW1Ej2ngnuFryI00gdFSsjYvnqcJCA5TgajNo0
	 4JcOK7z+idOY94oW/RYx7afZkohrPZEuhe5nvxFbIpnPS3gyMYI6eVZ1PHP/xwFCS7
	 xyPIzeO1zXxcA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E984F51077;
	Tue,  8 Dec 2026 01:52:10 +0000 (UTC)
From: Vincent Jardin via B4 Relay <devnull+vjardin.free.fr@kernel.org>
Subject: [PATCH iproute2-next v2 0/2] ip: support LISP (RFC 9300) tunnel
 devices
Date: Tue, 08 Dec 2026 02:52:03 +0100
Message-Id: <20261208-iproute2-lisp-v2-0-2351d992fa39@free.fr>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMNiF2sC/3WNwQ6CMBBEf4Xs2Zp20VY8+R+GA8JWNjGl2WKDI
 fy7DQdvHifz5s0KiYQpwbVaQShz4imUgIcK+rELT1I8lAyo0RqDTnGU6T0TqhenqGzddM2J0Hm
 qoWyikOdl993hhwZaZmhLPXKaJ/nsb9ns0B9xNkqrwV+oM+786LW9eSE6eoF227Yv2NlCMLcAA
 AA=
To: David Ahern <dsahern@kernel.org>, 
 Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, Matthieu Baerts <matttbe@kernel.org>, 
 Vincent Jardin <vjardin@free.fr>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796694730; l=1860;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=+O8/Vat1OKD5nPkOX66oIkmYEVwaab0em72qZCmIFh8=;
 b=+qh619pkk2gVIq1SWVzL3kvm+pWfWcoITWYl/lnalVfypYkC61u0257RttibchfDBNO2kzVE8
 akrKiA98m3yAF9D1k/4po2n72UNYOysNZEi7hA/aidnftCL6uO0rjaF
X-Developer-Key: i=vjardin@free.fr; a=ed25519;
 pk=hppgLeFpGpKOi7LNwGEZ4jOYofJCoGd4Jf1ltAabiLw=
X-Endpoint-Received: by B4 Relay for vjardin@free.fr/20260525 with
 auth_id=871
X-Original-From: Vincent Jardin <vjardin@free.fr>
Reply-To: vjardin@free.fr

This series adds the lisp link type to ip, for the LISP (RFC 9300)
tunnel devices of the kernel series
  "lisp: add a LISP (RFC 9300) tunnel device"
posted for net-next:

  https://lore.kernel.org/r/20261202-for-upstream-lisp-v1-v3-0-5106ead913fd@free.fr

The purpose of this serie is to support the selftest of the kernel:

  https://lore.kernel.org/all/8707e3b0-c948-44ea-8afc-d33387925173@kernel.org/

A LISP device carries the packets of an instance ID, or of the
instance IDs that have no device when it collects metadata. The routing
locators of a destination come from the encapsulation of its route or
of its nexthop, which ip already sets: the series only adds the device.

  ip link add link wan name lisp101 type lisp id 101 local 192.0.2.1
  ip -6 nexthop add id 1 encap ip dst 198.51.100.1 dev lisp101
  ip route add 10.2.0.0/24 vrf site nhid 1

Patches:
- patch 1 link type, with its manual page
- patch 2 test

---
Changes in v2:
- ip: print "local" label without the color (Stephen Hemminger)
- Drop uAPI header patch
- testsuite: remove blank line at the end of the test
- Rebase on iproute2-next
- Link to v1: https://lore.kernel.org/r/20261127-iproute2-lisp-v1-0-df8ea175bc06@free.fr

---
Vincent Jardin (2):
      ip: add the lisp link type
      testsuite: add test for lisp

 ip/Makefile                             |   2 +-
 ip/iplink.c                             |   2 +-
 ip/iplink_lisp.c                        | 140 ++++++++++++++++++++++++++++++++
 man/man8/ip-link.8.in                   |  66 +++++++++++++++
 testsuite/tests/ip/link/add_type_lisp.t |  58 +++++++++++++
 5 files changed, 266 insertions(+), 2 deletions(-)
---
base-commit: 06b62d179bbb5b62cba965dcda48a613dbc59416
change-id: 20261127-iproute2-lisp-639a94e27fe3

Best regards,
-- 
Vincent Jardin <vjardin@free.fr>


