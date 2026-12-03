Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267769;
	b=ilcIAPL6K6OKgF4nEpasUsFG43/22OSQhmbAUzuSU/QeBvAZ1YqqfCDTbfypw5QvjXsD
	 dxSDV1+9jGrA3/NHAOIeRPVuyqitVc+pmqO/ItGVrXI0oM0NHF1V+5aWNGlR4weVAOnQr
	 k3Hkf7XRkhT9ZN+LebnpR4U2obaULznbqDWuSLpJ7bQW6M8iSu6gF/u8mQlF4HXJT+5yZ
	 obEgJJQkERCWRoZuSBJmxgudaEuF7T8wK3ogX3Wzh/9iJnGc5L/C3uTfUYEAxrHox6v5N
	 dgFeFr8X0Ou0BbDMNmECzTmVRgsjvN0bnPEDo+uK+hYrk48J1KIkupuAPt5cNDgSxhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267769;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cPXKIX2y4t2Z46fxy0+U71WzVFtk0JUefL33BaGdZ0w=;
	b=FZ2bXt6wXy1c9EJwnU7b98UMD3kh3sxv8cOlMnxiopr8VBH2Ps+l3fmf2dDviaQf93SW
	 V+bQRywA5Z8ig/iYF0Xb7AjgBLVoMxe7QQVpQx5LShyy6lbVS2e1x6A/P9k0w1pEhMtyQ
	 Pc9XI2Tm52w9wfDkaXS1eW495pb3tWlx0CriBpRdSnZsjW3bZtnsLRNKbZT8hg9ss45f3
	 UNF0GTt9wEVO7I6YTv4EtN3GiKXRuT0QOFk3R+2IMc3bnoLgLDOMAWTxsr6rm3NdOfB7W
	 ziekdI0OwxRtsynzaMjcPwTfE//dtkZrfnYtoTJJTBHbapdOXttS4FogZEcK47a+IJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b="P/B10HJ5";
	arc=none smtp.remote-ip=79.135.106.27
Received: from mail-10627.protonmail.ch (mail-10627.protonmail.ch [79.135.106.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE5EF606A334
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 03:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE5EF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=P/B10HJ5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1796267765; x=1796526965;
	bh=cPXKIX2y4t2Z46fxy0+U71WzVFtk0JUefL33BaGdZ0w=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=P/B10HJ5Wvuol04PpdpAz1M8t5rDHZTbJwutsY4gpvT1eNowaTNbyqFo2JpaQsGlD
	 XmY/62rN24WsN1XlM8HQNhFqMrBGrdSxWc+O8k9P5sLcvBJXanAZCQfj1GVPCSNAM1
	 d1b4sG3RL+8h5I7pfiSUxa78BXLsBJzxLEkJCoNC0fpOcMTdK9spUnem2FNk905JvS
	 dIQaj5fvDpAtSYEynD9JCw2VUElB8daA9JSGmhFyFtsyxcrKrAIK8fgOqirtdLIcva
	 nRWUyvhPMmeb/LOmHN4y2iTXPyRn78dQVsRZozKoIpUnhs+ASHZNmrH/yKEb8dONHL
	 99HK1rTKn4dPw==
Date: Thu, 03 Dec 2026 03:15:58 +0000
To: Andy Moreton <andy.moreton@amd.com>
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Alex Austin <alex.austin@amd.com>, netdev@vger.kernel.org, linux-net-drivers@amd.com, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next] sfc: wait for RCU readers before reclaiming failed CT entries
Message-ID: <179626774776.1539442.17436520173285566977@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: f53c402984011a6dc6cf737bb22bfe13a0247cfc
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

efx_tc_ct_replace() publishes a new entry in ct_ht before parsing
and programming it. If later setup fails, the release path removes
the entry and immediately releases its counter and frees the object.

efx_tc_ct_stats() may already have found the entry under RCU and
still be using conn->cnt. Wait for an RCU grace period after removing
a failed published entry before reclaiming its resources.

Fixes: 1909387fcfcf ("sfc: offload conntrack flow entries (match only) from=
 CT zones")
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
 drivers/net/ethernet/sfc/tc_conntrack.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/sfc/tc_conntrack.c b/drivers/net/ethernet=
/sfc/tc_conntrack.c
index 77ce2eca4..38688ae4e 100644
--- a/drivers/net/ethernet/sfc/tc_conntrack.c
+++ b/drivers/net/ethernet/sfc/tc_conntrack.c
@@ -443,11 +443,13 @@ static int efx_tc_ct_replace(struct efx_tc_ct_zone *c=
t_zone,
 =09mutex_unlock(&ct_zone->mutex);
 =09return 0;
 release:
-=09if (conn->cnt)
-=09=09efx_tc_flower_release_counter(efx, conn->cnt);
-=09if (!old)
+=09if (!old) {
 =09=09rhashtable_remove_fast(&efx->tc->ct_ht, &conn->linkage,
 =09=09=09=09       efx_tc_ct_ht_params);
+=09=09synchronize_rcu();
+=09}
+=09if (conn->cnt)
+=09=09efx_tc_flower_release_counter(efx, conn->cnt);
 =09kfree(conn);
 =09return rc;
 }
--=20
2.43.0


