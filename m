Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.77.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031731;
	b=BViK7uc2QHgMQ0A6qEY4Kxu9oP3WcHUep1lmaldppB6UNwhhuWhcFL0SOh7nO0tEdh5i
	 oMtA23AO6QJUw8rb+yKFeL0yo4cELWDyzDesCe1kH1Yb0Pxh1p4J5Um8JuohxFgkjeWQz
	 U7aebje3xHjUf+FE8xGe5zDTFyMupGsY1gVOAPT4+OaTA2xHWw60rIKeYG+JE7hqawVNO
	 MxEPweBu5OEID5v4oTzZE8B3Ql1c8wXarhDr27kmHp6axlCfxfvPyg9O2jz3kxTWy9IP4
	 Nbk0h1A65+HOes5lHT0p+lT+r/+m02OXdiX4qZAzg+zLFMhpxROu4FaSVyr+nhG1lvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031731;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-Id:Mime-Version:X-Mailer:Content-Type:
	 Content-Transfer-Encoding;
	bh=RvfcaecuFXome49gx98O63Hp0Rr7wJJu10CYgg+o6IQ=;
	b=vfbGezyG5Rf7D8PfVn55C0px2NOypzP1twundUXEnT+lxD82OrAeDa6AGPXmYPgriGGo
	 yaRLWc5UHaRR6CdOyXK+HjN41TrMK10uaaAn/DA20XkzyKGgEMw0PnzXebEYHCDvklA48
	 /QCies5RnboI6Gn0hRP1eg2bf0z25OU21SekqAgx9tikhqo+gTFhPII6EZBQtPOHKUstn
	 mmNGT/jShNLTmahITqv1q8LqrACXb4NvWNuju2fcENvRoNeHDJiq3H/1KQ5LrAXJdlHW8
	 tayH/aCubrsRmJr7Idl/NgJSTKo2qalLb9Ysviac+EbDPiJeiN047IQjEn/nnJ77yzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b="Xz/eymBb";
	arc=none smtp.remote-ip=77.75.77.23
Received: from mxc.seznam.cz (mxc.seznam.cz [77.75.77.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE44B606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 09:42:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE44B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=Xz/eymBb
Received: from email.seznam.cz
	by smtpc-mxc-86dd6649-b7sl4
	(smtpc-mxc-86dd6649-b7sl4 [2a02:598:96:8a00::1200:585])
	id 2afae6e7d40e544d2a7468ff;
	Mon, 30 Nov 2026 10:40:54 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1796031654; bh=RvfcaecuFXome49gx98O63Hp0Rr7wJJu10CYgg+o6IQ=;
	h=From:To:Cc:Subject:Date:Message-Id:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=Xz/eymBb31cIw0lg1pomKeSuXOcYWO8zL2DQR7zvlpFJe3Y1AZCX8Da9astcfYuSA
	 b4HTatjTuK255WSXfeeWYzWDQofQuQKCVQawFFP6j95WXVfohKKGbY2F2Bz1OBw6Nf
	 idnLUPpjY2y49G4BL2huGJnu7eWTNUZqr3UnKEVuZw9vTLuOatDabxFz5heFaw8dbt
	 PAYzHEbuBHLmHeAvueJjPIbWmr8MBHqtyn7rbyw6DTc3b5ufcrLuUU/OhHE4JXzCar
	 UIciGSoDg+CFto7JjMzqHAH+R1Nv7D6ZyTSe636ZklON5faQPmQzs6MhHhCwz5WBLP
	 4RKNaFF+jQpxQ==
Received: from 215-143.ktuo.cz (215-143.ktuo.cz [82.144.143.215])
	by email.seznam.cz (szn-email-ebox-5.1.36) with HTTP;
	Mon, 30 Nov 2026 10:40:52 +0100 (CET)
From: "Tomas Paukrt" <tomaspaukrt@email.cz>
To: <netdev@vger.kernel.org>
Cc: "Steffen Klassert" <steffen.klassert@secunet.com>,
	"Herbert Xu" <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	"Eric Dumazet" <edumazet@kernel.org>,
	"Jakub Kicinski" <kuba@kernel.org>,
	"Paolo Abeni" <pabeni@redhat.com>,
	"Simon Horman" <horms@kernel.org>,
	"Miika Komu" <miika@iki.fi>,
	"Diego Beltrami" <Diego.Beltrami@hiit.fi>,
	"Kazunori Miyazawa" <miyazawa@linux-ipv6.org>
Subject: [PATCH ipsec] xfrm: use encap_family when comparing tunnel addresses
Date: Mon, 30 Nov 2026 10:40:52 +0100 (CET)
Message-Id: <18m.Zrrn.2XmAJnzOvk9.1h3KIa@seznam.cz>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (szn-mime-2.2.25)
X-Mailer: szn-email-ebox-5.1.36
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable

For tunnel mode states, xfrm_state_ok() compares the outer addresses
with the template using the family of the inner packet instead of the
encapsulation family.  The kernel generated states already use
tmpl->encap_family here.

With IPv6 in an IPv4 tunnel this compares all 16 bytes, so any garbage
after the IPv4 address makes the check fail.  This happens e.g. with
strongSwan after MOBIKE moves an SA from IPv6 to IPv4, and all inbound
packets of the SA are dropped.

Fixes: 76b3f055f389 ("[IPSEC]: Add encapsulation family.")
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
---
 net/xfrm/xfrm_policy.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_policy.c b/net/xfrm/xfrm_policy.c
index d2e938d4db9a..de1736b745e6 100644
--- a/net/xfrm/xfrm_policy.c
+++ b/net/xfrm/xfrm_policy.c
@@ -3399,7 +3399,7 @@ xfrm_state_ok(const struct xfrm_tmpl *tmpl, const st=
ruct xfrm_state *x,
 		(tmpl->allalgs || (tmpl->aalgos & (1<<x->props.aalgo)) ||
 		 !(xfrm_id_proto_match(tmpl->id.proto, IPSEC_PROTO_ANY))) &&
 		!(x->props.mode !=3D XFRM_MODE_TRANSPORT &&
-		  xfrm_state_addr_cmp(tmpl, x, family)) &&
+		  xfrm_state_addr_cmp(tmpl, x, tmpl->encap_family)) &&
 		(if_id =3D=3D 0 || if_id =3D=3D x->if_id);
 }
 
-- 
2.43.0
