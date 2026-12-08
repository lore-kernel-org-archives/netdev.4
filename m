Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740614;
	b=i2WpohhdPu6WK1dBtMq7OzgzDWA+aPPtHlts/CoNFLcuZW54KPs9JE4o9DHV4tNqsGA5
	 qfxIpnauLUupz88R7WNcqwRw4jHzEVYw5d8/3FM8MJbsmMWzChzrl15/cK55WV7HTq20y
	 XQpFWzvakjMrPDWhAoc279y0ZVfwvIFY/KB+tSsUM7Zvs1mkxQwPc81ZuYx+MFmWDxdQc
	 6//x7PiCMeA3qale9YQpN01ALtXHndEm7nbYkYBjjJARKjrpTxEAxbsVnUqjT8VafmxSa
	 ZQRCba6IbamYWaQBif3jUscqoo8QjJwC5SVXfkYpwX/7EVJCHTlOk0lJOtX8/G0Gw5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=pRbfGOCth5GSrMcrdwHoY9fKPG2yOQPupjXKJEvLJXI=;
	b=qEo7MN6sx3BwdKGVj2FDBEdcMymfLX0K4V0wdSgTv1DeESBjmPTZfDZywPLdIVYI9ttC
	 /rLCyVu9vbRv7m639ZRlMgQNmJWOkNNqgcEtXn6xopwQaJW4LW+ADLoCbkvvbgT+KCOQ+
	 wCnARlZmBvvDs5WLs2es0F+xsfLYsFeCdwNd/IshSSoDNmSL8KrwDpGPAjuzFub9PkNvW
	 M6tnxDWgdsQh9r0ZiV0KDRPjkF3/qUSQdBBk+pFp7b/EolNYMyUbJ5nTgPkWa7HrwzcPU
	 tBhQPKqDJIvPazJkt87zR2zwdCGgI8VuZmW9O0PFp3bDO/gUkTaTVeJ+VQBU3Q2hL0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6wm3tV3;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7222D606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 14:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7222D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6wm3tV3
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f02f04a426so36364935ad.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 06:36:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796740614; x=1797345414; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pRbfGOCth5GSrMcrdwHoY9fKPG2yOQPupjXKJEvLJXI=;
        b=J6wm3tV3YPIntnJA6+f35vWHT0V3ZUd2rd0ThB9foxnUiUoQnLpLYpn6QqzyfeRuZW
         XQkqCVVGJysubPGuLh8k2zwMVS/J5CHozVf0sCbJrTvp8QZHTmUlBqRtAFgDyH1/yArk
         +a3hfRHJfcoiBQUE5O9nmWUXWw4JDtBNOHDcMWQQbhN6RGA71toKcyGUkggD+dVF+1yT
         fHix/hjleKl4HuZSyx+EKAomxHOPYR2vQbNbBexDW6l0MIsVsesLo0+vUo5C/V9EOLEX
         TjmT6KlMkyfhckQpe20LGLqyljaCoAtDo084duI/LHDdbT4UTARB7irK1GCIBP8Xkx34
         jnBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740614; x=1797345414;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pRbfGOCth5GSrMcrdwHoY9fKPG2yOQPupjXKJEvLJXI=;
        b=ywSNHzMk/txVQsaftnWc5roufNeOPP2PTqCeNFBIo82IJhYSdRYLxRZkGStl2DBrju
         k8VDZTjZdBUCNbFE8Rx9MQY5TXEsNe5BTlcVgCdvZ5AhW9NKw2gxJYpF6dnb84LfW9pM
         RS2JgOm1cNbqJPsy/egkpnCaQdKEjWE23FcIfx/jVOgJmiDsQouK8a0BcPfRg2LEZzea
         wOc6oAo3bqROWEc+TaIMmMosrjEPFKRvI4luVVP94GNGdV0pRjxNSmi4fu/NSg3nvUfC
         vfkMM6JKtCeZNzaILatc3T9MAM0bmyIZf2hALE+BZodcH80kFUMf+aLJ+tXz9LV8ghE6
         Pa1w==
X-Gm-Message-State: AB4q+uEF22jyPDgLC1WGn17iQ69iTUH8/9xHUVZlOOwZdGdGlW2GCI3n
	qR+ugIAc8sqaFK0fXr0UYqx/9dRlSfwwrc7vslAqNZBn5/uwCf/h2kTHTWXBWAP4bGg=
X-Gm-Gg: AZFdTZfqvS4xP0WCww2RU1cYAv9hsyih84J39yJH04YjkZln0ubILfjktSpXhUCCGMd
	TEVgDcKkO9QEMjc92RDf5oSrPncwESdbZ3Wk2g7fsMVZ9P1Qc1V1ynfrTNeXngaIMK693ui15+A
	KERB+Oy/CAXIMIU+74MueCcfdr8Sp6yt5Lv6A0gqLwrFUvtYT6ZUGtzC2N26FIQ6L6WepqERikg
	Ydt9+PR6pxYHy8B79lssD/n1I+EFKLFtvVfQAtSuFyFDYdm62MVG7r1a78+2xvr+RhVpOGCJSdU
	KjcbVw/Qcds8PtiE9cdhJo0z5TMst/rdYPz9rjrkaKpW18nBbkmnl0hJYKOANQ3dVtR2IYMz6ve
	MtklGt+L6YSeOMUptU1742/xyVNnGN8ra8CIcOnj4f8nglw3GwFdXfDNqVhB8hVwoGR3A80T9fI
	wE1k+A9zfdRrtrwh90vGUAB8JdzmFuOvdXM6KncFXVdKvotFoLk3kq7DoEbTR2as6NWnBKpvHaO
	EythQURd04LLOivh52qPLPkStAY+Gd+FopjUGH0uulF0HpJuGfvNCs4Hh7GT0eT3E6oKdQvjqv4
	wmLet+6DcC1ecU4o0FuVdf4iZoIAUqJSQ7Yz3SrCncyprLAmVITk8LMdKT1AOCkOou/52fEW9+f
	Yq7dH1/4cEw==
X-Received: by 2002:a17:902:ce82:b0:2f1:1420:24d3 with SMTP id d9443c01a7336-2f1ba223736mr144283595ad.52.1796740613520;
        Tue, 08 Dec 2026 06:36:53 -0800 (PST)
Received: from patch.eml (n11212047167.netvigator.com. [112.120.47.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3bdbc4a8esm35249995ad.28.2026.12.08.06.36.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:36:51 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: netdev@vger.kernel.org, dev@openvswitch.org
Cc: Aaron Conole <aconole@redhat.com>, Eelco Chaudron <echaudro@redhat.com>,
 Ilya Maximets <i.maximets@ovn.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Vega <vega@nebusec.ai>, Ren Wei <weir@nebusec.ai>, xuyq21@lenovo.com
Subject: [PATCH net-next] openvswitch: give the CT limit exit helpers their
 real pointer type
Date: Tue, 08 Dec 2026 22:36:39 +0800
Message-ID: <20261208223639.82501-1-xuyuqiabc@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

ovs_ct_limit_exit_start() returns the detached RCU pointer through void *,
so rcu_replace_pointer() has to convert struct ovs_ct_limit_info * to
void *.  sparse reports that conversion as an incompatible initializer
because the macro types its temporary from the replacement argument.

Return the real pointer type from ovs_ct_limit_exit_start() and take the
same type in ovs_ct_limit_exit_finish(), instead of casting the NULL
replacement argument.  No functional change.

Fixes: 403f96c32c9e ("openvswitch: Fix CT limit teardown use-after-free")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261206192628.ueMIjtzc-lkp@int=
el.com/
Assisted-by: LLM
Signed-off-by: Yuqi Xu <xuyuqiabc@gmail.com>
Reviewed-by: Ren Wei <weir@nebusec.ai>
---
 net/openvswitch/conntrack.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/net/openvswitch/conntrack.c b/net/openvswitch/conntrack.c
index d3326edcabf7..17a957d170b1 100644
--- a/net/openvswitch/conntrack.c
+++ b/net/openvswitch/conntrack.c
@@ -1631,7 +1631,8 @@ static int ovs_ct_limit_init(struct net *net, struct ov=
s_net *ovs_net)
 	return 0;
 }
=20
-static void *ovs_ct_limit_exit_start(struct ovs_net *ovs_net)
+static struct ovs_ct_limit_info *
+ovs_ct_limit_exit_start(struct ovs_net *ovs_net)
 {
 	return rcu_replace_pointer(ovs_net->ct_limit_info, NULL,
 				   lockdep_ovsl_is_held());
@@ -1641,9 +1642,9 @@ static void *ovs_ct_limit_exit_start(struct ovs_net *ov=
s_net)
  * RCU grace period must elapse before this function runs.  The pernet core
  * guarantees the grace period between the .pre_exit and .exit callbacks.
  */
-static void ovs_ct_limit_exit_finish(struct net *net, void *data)
+static void ovs_ct_limit_exit_finish(struct net *net,
+				     const struct ovs_ct_limit_info *info)
 {
-	const struct ovs_ct_limit_info *info =3D data;
 	int i;
=20
 	if (!info)
--=20
2.56.1


