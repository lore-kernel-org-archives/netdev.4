Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416665;
	b=SV8WKPFKutEUIk1NJifWZ3lqzYVF2KEd8G7p+bW9Ul6O9KXFx+hlSdHR/S6xzl3FTlkZ
	 QUxSD5vWa2SxX468hz7fwCVMDSdmeIy08fKaA6+poAlQj9toMQZv/axln9fi3rfkduDjO
	 dfh6s057w45axY118z/R5QGSb91cA/DdxfWlVimRPu3c2zzFjOMd+x4ejB8mLh4cEKlRr
	 0I/uQyfS1sA/hLl9fpHfsQR7QTzZtA0/fulDzZjJkAOH8wD4SD8TJ19nE8mDb4HQNtzQx
	 MeTKKIlDA0tWviqYeKihqjzCFAE4c3tYJC2HBw+M18f6Qk31cNGz5Dt6WwS1hXz7IEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416665;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5JGzYiZngS6XnG9k7LaCAFduJDb4RwhrugXXz+jxxu8=;
	b=F7NMeNmQ0JpE91wBxLNSq+3iwimoTjj0RXB7TTyxgsbvyhOftVFu4fttmnvGvv+y1w6i
	 lAjNAjQ4S97UGc5XccKk3vLoxxz4WeJxKr8Wd0ubxgH5hGAr4B+qbL7RA20OoiPW/Vh5z
	 zL1+JHkbubHbum57r3ExdIkbnhLLTbY+oFn5CAZRhJ9/jHdsDQvf1sUAdiqreUoYVZ+b7
	 N6cEvQafJo7eX46OlxFfu4h6Uyz468pM7Kh5jpLAO7y6+/ANcFvlvaMl6/A3bLl9M2sKr
	 6bZ/z//IwnbPbGLo0No+KTKh4WS7jB5dkXLerEtcOL86fBNhu37zaj4sO8oCtqD8Cmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=lus7r7H0;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 926F9606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 20:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 926F9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=lus7r7H0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796416662; x=1796675862;
	bh=5JGzYiZngS6XnG9k7LaCAFduJDb4RwhrugXXz+jxxu8=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=lus7r7H0fpyBFUHTEaz3f7Tuia35XRsjfExZrQdZKRsLNzJVGRImDEysx3gGj5BeQ
	 xaHmYwo5khk/uSLFOVfoM/Qbe8kLMgnlHC+RnmAXOraaJa7dpLLXhpQRbkTtPm3zvy
	 cZVaLsHZ1iNiRRZCP+5Phhp5olc25Pl3NHsRto933R6E2gTZkH3nUOeNu7zrRACIUo
	 G5pEgOJd+Nze7T+CfDgkt8sTE59eQMYSZ5+Tccji7BTpaju8kfx0JOJ7PKhHV3k0FW
	 +loOYm4/4IvmqlVsXyjIBIRnmUiZvaIAt/uRLI5Q9qIzpD1XaHW8IMNnb3AZJ1BVtI
	 gkp68UB2BDIqg==
Date: Fri, 04 Dec 2026 20:37:36 +0000
To: Donald Hunter <donald.hunter@gmail.com>, Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org
From: "Remy D. Farley" <one-d-wide@protonmail.com>
Cc: "Remy D. Farley" <one-d-wide@protonmail.com>
Subject: [PATCH net] doc/neltink: rt-link: add RTEXT_FILTER_NAME_ONLY flag
Message-ID: <20261204203630.237029-1-one-d-wide@protonmail.com>
Feedback-ID: 59017272:user:proton
X-Pm-Message-ID: 39cbb75c68ec80b38589e7c874012613a2266162
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Fixes: b588019e85f4 ("rtnetlink: add RTEXT_FILTER_NAME_ONLY support")
Signed-off-by: Remy D. Farley <one-d-wide@protonmail.com>
---
 Documentation/netlink/specs/rt-link.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/netlink/specs/rt-link.yaml b/Documentation/netli=
nk/specs/rt-link.yaml
index 81b58633911d..8ad3bd043f2d 100644
--- a/Documentation/netlink/specs/rt-link.yaml
+++ b/Documentation/netlink/specs/rt-link.yaml
@@ -796,26 +796,27 @@ definitions:
   -
     name: rtext-filter
     type: flags
     enum-name:
     entries:
       - vf
       - brvlan
       - brvlan-compressed
       - skip-stats
       - mrp
       - cfm-config
       - cfm-status
       - mst
+      - name-only
   -
     name: netkit-policy
     type: enum
     enum-name:
     entries:
       -
         name: forward
         value: 0
       -
         name: blackhole
         value: 2
   -
     name: netkit-mode
--=20
2.56.1


