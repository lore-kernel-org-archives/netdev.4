Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798520193;
	b=TCodSjk7i9Eo2bW4HFAKqjQoG4cZLdzMJpovm7O9PwOXq4tD+Om3T7adfDciqB0bBPnX
	 cDOmACBD87rNvRw4NA9ZxQomwR5uSGMEasWxdqJ5Okw1V7uUcSgNxdtWg352ul1+XLgsK
	 mbyE3sN0276sZGmGnvMVnKVspjk8farrqmN001Tn3Ef/Lv+FaaqjX6STKSP+NmAwbxtZP
	 /lb0RVoYxcHdtI8QR/N6sEQkwgsCvOSIYcTZqCtc+FmYP+0lv/7mN+xJY6TUjU1J+bFoP
	 PoLEQgSmoLVQbbLZIjePrH/c4rcoH6Qslj9Aq4j5CsN3ZoMjzfFLxATJF+RfyAWIb7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798520193;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Date:Message-Id:
	 Content-Type:Mime-Version:References:In-Reply-To:X-Lms-Return-Path:To:
	 Cc:Subject:From:Content-Transfer-Encoding;
	bh=ucTmLhCRTlVCkQhSyVKVrU6PZPdUCBmtcoYN3X6cG3M=;
	b=o4EnpnhsIK3tajtBMTozZWvlxwktmc7rScpbJ1Vfxl6x/VTre8/zc8VUGBhfR0w2s+aU
	 eGuIw62QL5Z2YNs1b718Q43ELsrKk9R0ZPAtKL/opjfXpiy4OWb6jqfmBM5p50OeDkdzz
	 0WocO4mljRqOlHTVtm0ZVKgaJtG1Bd0l1YqEaj94gHInj2BelX4OgXY63be+N2dm5swHj
	 u7Ercp7PVrW2W9B45PqsmH3PLieTqjaTyuEFeCFrxNVPgarkSP94e73bJA6Jd4w9QnjD3
	 yR27scAVRuRx/koA3bKfAzGyrdQOGQzxVIdkw80r0uz0k2cbFA6ejYZsIeWNU/mQenA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.51
Received: from out28-51.mail.aliyun.com (out28-51.mail.aliyun.com [115.124.28.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5550606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 04:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5550606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07437553|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.339683-0.0131651-0.647152;FP=9691023319482551091|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=10;RT=10;SR=0;TI=SMTPD_---.kYE6-hJ_1798520185;
Received: from localhost(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kYE6-hJ_1798520185 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 12:56:26 +0800
Date: Tue, 29 Dec 2026 12:56:23 +0800
Message-Id: <e457d7c64cc913174affb10b272225cc3cbe88a3.acc533ee.f59b.4ea2.b268.b56836ccb8ff@feishu.cn>
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261229034747.1730864-1-wangxiaolei01@kaihong.com>
	<DU0P189MB236939C3A038F7C590A7D4C7C621A@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
In-Reply-To: <DU0P189MB236939C3A038F7C590A7D4C7C621A@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
X-Lms-Return-Path: <lba+16b333d77+8ea121+vger.kernel.org+wangxiaolei01@kaihong.com>
To: "Tung Quang Nguyen" <tung.quang.nguyen@est.tech>
Cc: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"syzbot+d00b329f053c4ed77a7a@syzkaller.appspotmail.com" <syzbot+d00b329f053c4ed77a7a@syzkaller.appspotmail.com>, 
	"jmaloy@redhat.com" <jmaloy@redhat.com>, 
	"davem@davemloft.net" <davem@davemloft.net>, 
	"kuba@kernel.org" <kuba@kernel.org>, 
	"pabeni@redhat.com" <pabeni@redhat.com>, 
	"edumazet@kernel.org" <edumazet@kernel.org>, 
	"willemb@google.com" <willemb@google.com>, 
	"horms@kernel.org" <horms@kernel.org>
Subject: Re: [PATCH] tipc: fix uninit-value read of destnode in tipc_skb_dump()
From: "Xiaolei Wang" <wangxiaolei01@kaihong.com>
Content-Transfer-Encoding: quoted-printable


> From: "Tung Quang Nguyen"<tung.quang.nguyen@est.tech>
> Date:=C2=A0 Tue, Dec 29, 2026, 11:57
> Subject:=C2=A0 Re: [PATCH] tipc: fix uninit-value read of destnode in tip=
c_skb_dump()
> To: "Xiaolei Wang"<wangxiaolei01@kaihong.com>
> Cc: "netdev@vger.kernel.org"<netdev@vger.kernel.org>, "syzbot+d00b329f053=
c4ed77a7a@syzkaller.appspotmail.com"<syzbot+d00b329f053c4ed77a7a@syzkaller.=
appspotmail.com>, "jmaloy@redhat.com"<jmaloy@redhat.com>, "davem@davemloft.=
net"<davem@davemloft.net>, "kuba@kernel.org"<kuba@kernel.org>, "pabeni@redh=
at.com"<pabeni@redhat.com>, "edumazet@kernel.org"<edumazet@kernel.org>, "wi=
llemb@google.com"<willemb@google.com>, "horms@kernel.org"<horms@kernel.org>
> > Subject: [PATCH] tipc: fix uninit-value read of destnode in tipc_skb_du=
mp()
> >
> > syzbot reports a KMSAN uninit-value on the TIPC tracepoint dump path:
> >
> > =C2=A0 BUG: KMSAN: uninit-value in tipc_skb_dump+0x238b/0x2cc0
> > =C2=A0 =C2=A0tipc_skb_dump
> > =C2=A0 =C2=A0trace_event_raw_event_tipc_sk_class
> > =C2=A0 =C2=A0tipc_sk_filter_rcv
> > =C2=A0 =C2=A0tipc_sk_rcv
> > =C2=A0 =C2=A0tipc_node_xmit
> > =C2=A0 =C2=A0tipc_node_xmit_skb
> > =C2=A0 =C2=A0__tipc_shutdown
> > =C2=A0 =C2=A0tipc_release
> > =C2=A0 Uninit was created at:
> > =C2=A0 =C2=A0kmalloc_reserve
> > =C2=A0 =C2=A0__alloc_skb
> > =C2=A0 =C2=A0tipc_msg_create
> > =C2=A0 =C2=A0__tipc_shutdown
> >
> > When a connection is still in TIPC_CONNECTING, close() makes
> > __tipc_shutdown() send a FIN built with SHORT_H_SIZE. =C2=A0tipc_msg_in=
it()
> > only initialises the first SHORT_H_SIZE bytes and deliberately leaves
> > word 7 (the destnode field) alone for short messages, while the skb com=
es
> > from __alloc_skb() and its tailroom is uninitialised.
> >
> > tipc_skb_dump() formats msg_destnode() unconditionally. =C2=A0Unlike
> > msg_orignode(), which falls back to word 3 through msg_short(), that
> > helper is a plain msg_word(m, 7) with no short-message check, so dumpin=
g
> > a short header reads 4 bytes of uninitialised memory.
> >
> > Only print the destnode field for long messages.
> >
> > Verified with a KMSAN-enabled 7.4.0 kernel: a short-header FIN sent fro=
m
> > __tipc_shutdown() reproduces the report before this change and produces
> > no report after it.
> >
> > Fixes: b4b9771bcbbd ("tipc: enable tracepoints in tipc")
> > Reported-by: syzbot+d00b329f053c4ed77a7a@syzkaller.appspotmail.com
> > Closes: https://syzkaller.appspot.com/bug?extid=3Dd00b329f053c4ed77a7a
> > Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
> > ---
> > =C2=A0net/tipc/trace.c | 3 ++-
> > =C2=A01 file changed, 2 insertions(+), 1 deletion(-)
> >
> > diff --git a/net/tipc/trace.c b/net/tipc/trace.c
> > index 7d2931521e0eb..d863094ca0380 100644
> > --- a/net/tipc/trace.c
> > +++ b/net/tipc/trace.c
> > @@ -71,7 +71,8 @@ int tipc_skb_dump(struct sk_buff *skb, bool more, cha=
r *buf)
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 i +=3D scnprintf(buf + i, sz - i, " %u", ms=
g_hdr_sz(hdr));
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 i +=3D scnprintf(buf + i, sz - i, " %u", ms=
g_data_sz(hdr));
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 i +=3D scnprintf(buf + i, sz - i, " %x", ms=
g_orignode(hdr));
> > - =C2=A0 =C2=A0 =C2=A0 i +=3D scnprintf(buf + i, sz - i, " %x", msg_des=
tnode(hdr));
> > + =C2=A0 =C2=A0 =C2=A0 if (!msg_short(hdr))
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 i +=3D scnprintf(buf=
 + i, sz - i, " %x", msg_destnode(hdr));
>=C2=A0
> This is wrong because it breaks user space tools which always expect dest=
 node printout.
> This is incomplete because there is another place that requires the non-s=
hort message
> check before calling msg_destnode() =C2=A0as well.
>=C2=A0
> I am working on the complete fix.
Thanks, i will wait it.

Thanks
Xiaolei
>=C2=A0
> ---
> pw-bot: rejected
>=C2=A0
