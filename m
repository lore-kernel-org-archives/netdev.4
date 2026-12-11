Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999878;
	b=yDw8VFdg1nnHuVgsmyA1bWtzSB8o6wINZUDsDiKljasYvTrcnNKfWkAHQYNpM1kwNhe0
	 bkXBgGtGW/IVPhYLAqSGiVNPbYhN+zTjMaTlDZEqSpFx4S9EzlEhIQsNgs2Ac4QQScVYT
	 Rvza+MTGQBWRlT1UjTLtRWUsgR7HD1+zh3+zNyLiU21ipYxpMa3Xt6Joae//F26pvom4L
	 A7JKUaIXjWbxOuSKRr0G9FZ+pObauHfrMdug7G8rSHJhWY9KNQ637dAdhfu29qN+4tRhs
	 7NgNjTLBdeluiEHkyGo+bxpc7E9wMt46wsJS4fFHuIlt6mQoRrQ66UcfdfYwMvelAsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999878;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jYy7QBmcvlZ6rhPufb+jRUEcWEsPwn2j3YJuUJSHk+U=;
	b=0zu+mC9q6IzM07JzPymcxqdr5KDUrYShyLCIbbiUVkqZlO2axldNCmiU1q5C1wpt/RDj
	 zHlqik+WrnjlAmDx8ddmTU058B5EXk8jywKrnZX9f050Z/8qS5igXGOu+SmiceK4sGAEc
	 +MP4BADFQA3JjD6BjlSeaBbppaIhanvZ6o3kL2zk00zt5+dYd/1ihQB8WTk9GBnqzsPPP
	 PSM4/mL6ywnbvo0VmIGIkecyZ1xWTXshSmuUNOZbxsOHxMLJo/hV6wQYK3jei3Y8R/MuI
	 OIKiofpgWSFVfH0VXbF1pz0wFwx2arGuddL6jWAGz4TSj9VpU/XzZBGiY6Y569G6T4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QI6xM6Kc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LQHnTogs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC97A606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 14:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC97A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QI6xM6Kc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LQHnTogs
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pY402956638
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 14:37:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=jYy7QBmcvlZ6rhPufb+jRUEc
	WEsPwn2j3YJuUJSHk+U=; b=QI6xM6KcK2Pt7IhoII6TtUmhWNOK4W6WEjdNLFCT
	N67XiMEunyaUUqRqS/aZhZq3IliOkYJAxpHm3LHXp+WmvBBdevvSsPbDpyyJYAC6
	TCkFuL5OPc08ky4VR3iUtyGwLkV9mOX6As1JbdIB7ESswgwqWME9cJbE12ambKOF
	Rk3MkPJGjfSMJfQTeQpGRRWOoN6HW73yKZoVC6lzJFG6Q+YLYc5hbKXkhuouZKZR
	7Ycfmmi6KFlGMBz6W5TTwuiUTHZ9ZBCCBdgsSdzLQVfRl5xafD9aZZBOnK54x9qg
	JZfsHELHXg75//ndKKk7bc6Ph74irTwU2c/02SGUw6Bffg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw3bwq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 14:37:56 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2ef6a9f18so927519137.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 06:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999876; x=1797604676; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jYy7QBmcvlZ6rhPufb+jRUEcWEsPwn2j3YJuUJSHk+U=;
        b=LQHnTogsDUHFxssFTZmGjvZXkJ4mQXHmjkNqFTRWYpVp9Y29B0etjsheaKcsyh0LgC
         esEPG7TtJIrOUhQe5WGyF6GAe5SsD2FKNx99J8rPJ1LnYKuUhVrgAGg/m4Z52EhdqMEP
         sdoBwjDdEgs3uBxEMnmD+oSKeKshGAMzuu5TGx4Es59bN/WAC08BNtPcHVG+rB8L12kk
         1wrGdzEWLEcWpEQAR+wOBvDiPiEbhOXiT7FpHsZbOmYx5h9sEYgtY+RtMupwY1nk8ixK
         0MSDUzJIVEnXrMz459vIctQnILoTBQ9mgsNy5U6OhSpCrRft53UjqxSWYDyx9EwSBqgl
         s/QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999876; x=1797604676;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jYy7QBmcvlZ6rhPufb+jRUEcWEsPwn2j3YJuUJSHk+U=;
        b=TG3RmmlKzrm7kCMKOztbWr0Dmmx9YceI1UMBFKzTFRIJJltMS2QwuwcdYulbat4sNv
         Ca6W0isNyPlcmueJgjAbezS55bw8+8m5+TZDagPoEnMTHIlXV8pgIlZu25IRpBLq/Qgl
         oVOyKfcgrRuXjQK+6MrgAsLHsTbXEHX83Hw3Xd5rTqS3ff73jsFZCIDiMSNLDRjc/maQ
         2rAU4iBqtueDlsrPTlU0m5YH50nmOiJ6GXkJjsQWDGNM6PluqFDmM+lzW7BJP8H/djq0
         7sRDCii0vSAhihjX8PXUD4GUWlOYSH18FIvTdzg9ZeeAEmkgbc7hSGxzqN9UXwioNbdS
         i8Og==
X-Forwarded-Encrypted: i=1; AL+hErH0IPtk44CcEJgg49Uiq1bY+RsSkhhUDwGTawwwGab26H4Ij2KJfTMdxrB8HOyDGEQ/O6juecE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQx59L0JOUk3pGjzn681nVjn/BTqunid9kZ94TcOPWv9ek3bWo
	GW4gjnunz8PpHTnnf/t++tlJ8/ARDFre0pJ8xcOPSu3F70ExZsjztEgOpyyTBF9cO4yjTqfM0/Q
	VqBVojSV+LNHJNqCM8Wuv4awEWPunEB5eSYkd/kxt1XoiP/3q8cc0ZxTYaYc=
X-Gm-Gg: AZFdTZeEcHkLcAIN0M+zUDPBPJmryd6rZEMrk7s8YTmahzmOvmEoquEwWfN6xzEBnIr
	9+T8AKTUfUdN2YgdtCoOTl4cQWwkl6Fdun9vb43fOC5sLAK2IUAFv8TsijPaYzJBb9aEF1Ygty8
	OLWu7Hmg8+qfxnwmm59rZUKNnmknu0QprFo+cyRAlG+oaScr4kvBN0eKK6QS/YJhUYbZ+WV8F4v
	2APKWbKLgd4dZeRViygkLE/U75FByX0cEX2jKX1yq8HakJJsonf0C7ikK2D4Md0GK0+LVGHrPuu
	59zuHYCvYslTLvYlhGfSyR2KkQRHeY3VSiE61z6SplXYyavtAetIeU+3Ds4Glk4Esms94in4i0w
	T9J8ymQ/qfPQuo2hB6fyacwwhzblkNrYuV5zUTaO1DuVEgit7ibLlFK+V0QPekms=
X-Received: by 2002:a05:6102:808a:b0:7d2:7266:2c8a with SMTP id ada2fe7eead31-7db732fcc69mr2363378137.32.1796999875435;
        Fri, 11 Dec 2026 06:37:55 -0800 (PST)
X-Received: by 2002:a05:6102:808a:b0:7d2:7266:2c8a with SMTP id ada2fe7eead31-7db732fcc69mr2363339137.32.1796999874638;
        Fri, 11 Dec 2026 06:37:54 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b33eesm6074957f8f.9.2026.12.11.06.37.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:37:53 -0800 (PST)
Date: Fri, 11 Dec 2026 15:37:53 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
        Jacob Keller <jacob.e.keller@intel.com>,
        Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next v2 1/2] net: stmmac: implement
 ndo_set_rx_mode_async callback
Message-ID: <axwKwYvRA6zqdl-S@lore-desk>
References: <20261210-stmmac-rxc-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com>
 <20261210-stmmac-rxc-clock-fix-p0-v2-1-eded2a70d723@oss.qualcomm.com>
 <96f786da-2ee2-4058-b401-c6620990eef8@bootlin.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="i+nUZhEd5SYgDgCy"
Content-Disposition: inline
In-Reply-To: <96f786da-2ee2-4058-b401-c6620990eef8@bootlin.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfXwnmvhDz+zM60
 MZ+kkruP96lq0YlRwlN6MEZxuBgpfutv5QELw0YYlZ8BZUyVdyYaVhaaZV31MSH8rIxx4XB4c++
 IvDMYSYQXSCFAAwYZb7qPM+haFDgAQm6VybBooFL7ZxMR+4kbIn2wiHkrbtJ1Hp6QnE27yyeCnf
 iPnbfoi2pGGAdxMa7Niv5a3DnEpA1OyhvhIlpBGlVQQoExUxhzqViSq3OEfqElAxudwaenb+0Mp
 S0e6zNWDWe0i+xel+yxJN5zPZa+U6SHJGT0CnqMdV1li25lk/rz7Gl/KDEMYh0E58MQ7d6e5QGr
 U78zuo1T8yClzJHL66VD1TT8ff7+yhU5rU2buYT4NR+BsAcobAkUduh6j/8XSTS3RIvS3oQOv+O
 lc6BW/Yq9gsGrFbW1ufR/huQiw+bWrEA6duzRsVF/PRyygO3dwgfPWdQsBj5XwuM+rG7ipxVXT+
 j1h0ozNQmpXWv5bRg3Q==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1c0ac4 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=p5HornLiqJpxwEfiY4UA:9 a=CjuIK1q_8ugA:10 a=tBK8ZEkJJc6rMQ8AvyUA:9
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: nvEqBUX579dSvFG7Vn9WhfAn7uIbC7Oe
X-Proofpoint-GUID: nvEqBUX579dSvFG7Vn9WhfAn7uIbC7Oe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX9HuQlMGR/qvb
 zGXS45npTrd943BApUyqHmOGqUNCwIT/V6jfOep69Tcq4Rqz4mRx0Oc1501E9H9BRBrvQxMDX8K
 D8gRr3y751mhnlRQhV9ca7xaR3Dx3yg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110058

--i+nUZhEd5SYgDgCy
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Hi Lorenzo,
>=20
> On 12/10/26 12:10, Lorenzo Bianconi wrote:
> > The DesignWare MAC requires the receive clock to be running when the MAC
> > address and multicast hash filter registers are written. When EEE LPI is
> > active the PHY may stop RXC, and a filter update issued while RXC is
> > stopped can be lost, leaving the hardware filter out of sync with the
> > software address lists.
> >=20
> > ndo_set_rx_mode() is called in atomic context under netif_addr_lock_bh(=
),
> > while phylink_rx_clk_stop_block() requires RTNL and may sleep (MDIO
> > access), so the RXC clock-stop cannot be blocked around those register
> > writes. This also addresses the FIXME in stmmac_set_rx_mode(), which th=
is
> > patch removes.
> >=20
> > Switch the driver to ndo_set_rx_mode_async(), which runs in process
> > context under RTNL. The callback blocks PHY RXC clock-stop while it
> > programs the filter. The async callback runs without netif_addr_lock
> > held, so pass the unicast/multicast snapshots supplied by the core
> > through the mac set_filter op instead of walking the live dev->uc/dev->=
mc
> > lists.
> >=20
> > Keep stmmac_set_rx_mode() for the direct change_mtu() and resume()
> > callers; it now takes netif_addr_lock_bh() while programming the filter
> > and blocks RXC clock-stop around it too.
> >=20
> > The selftests change the MAC filter lists while holding RTNL (ethtool -=
t),
> > so the deferred rx-mode work cannot run before the loopback check and t=
he
> > filter tests time out. Flush the pending update with netif_rx_mode_sync=
()
> > after each address list or promiscuity change, so the hardware filter is
> > up to date before the loopback checks and before the next test runs.
> > Export netif_rx_mode_sync() so the stmmac module can call it.
> >=20
> > Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20
> For clarity, can you split this down further ? The uc/mc parameters now
> being parameters to a bunch of helpers can be split into a dedicated
> patch.
>=20
> Looking at the end result, we have a sync and an async version of the
> set_rx_mode stmmac helper.

ack, fine. I will look into it in v3.

Regards,
Lorenzo

> So, we could use the sync version in the selftest, and avoid exporting
> the netif_rx_mode_sync() helper, am I correct ? Sorry I didn't spot that
> when I made the comment on the previous patch.
>=20
> Also, I'd put the selftest fix in a dedicated patch, I'm OK with
> the ethtool -t selftest not bisecting cleanly.
>=20
> Thanks for that work anyway, nice to see that FIXME go away :)
>=20
> Maxime
>=20
> > ---
> >  drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 15 +++++----
> >  .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   | 16 ++++++----
> >  .../net/ethernet/stmicro/stmmac/dwmac100_core.c    | 10 +++---
> >  drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  | 15 +++++----
> >  .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 15 +++++----
> >  drivers/net/ethernet/stmicro/stmmac/hwif.h         |  4 ++-
> >  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 37 ++++++++++++--=
--------
> >  .../net/ethernet/stmicro/stmmac/stmmac_selftests.c | 11 +++++++
> >  include/linux/netdevice.h                          |  1 +
> >  net/core/dev.h                                     |  1 -
> >  net/core/dev_addr_lists.c                          |  1 +
> >  11 files changed, 79 insertions(+), 47 deletions(-)
> >=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/driver=
s/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> > index fdd0f53b4123..e1cd070914f0 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> > @@ -725,13 +725,16 @@ static int sun8i_dwmac_rx_ipc_enable(struct mac_d=
evice_info *hw)
> >  }
> > =20
> >  static void sun8i_dwmac_set_filter(struct mac_device_info *hw,
> > -				   struct net_device *dev)
> > +				   struct net_device *dev,
> > +				   struct netdev_hw_addr_list *uc,
> > +				   struct netdev_hw_addr_list *mc)
> >  {
> >  	void __iomem *ioaddr =3D hw->pcsr;
> >  	u32 v;
> >  	int i =3D 1;
> >  	struct netdev_hw_addr *ha;
> > -	int macaddrs =3D netdev_uc_count(dev) + netdev_mc_count(dev) + 1;
> > +	int macaddrs =3D netdev_hw_addr_list_count(uc) +
> > +		       netdev_hw_addr_list_count(mc) + 1;
> > =20
> >  	v =3D 0;
> > =20
> > @@ -740,14 +743,14 @@ static void sun8i_dwmac_set_filter(struct mac_dev=
ice_info *hw,
> >  	} else if (dev->flags & IFF_ALLMULTI) {
> >  		v |=3D EMAC_FRM_FLT_MULTICAST;
> >  	} else if (macaddrs <=3D hw->unicast_filter_entries) {
> > -		if (!netdev_mc_empty(dev)) {
> > -			netdev_for_each_mc_addr(ha, dev) {
> > +		if (!netdev_hw_addr_list_empty(mc)) {
> > +			netdev_hw_addr_list_for_each(ha, mc) {
> >  				sun8i_dwmac_set_umac_addr(hw, ha->addr, i);
> >  				i++;
> >  			}
> >  		}
> > -		if (!netdev_uc_empty(dev)) {
> > -			netdev_for_each_uc_addr(ha, dev) {
> > +		if (!netdev_hw_addr_list_empty(uc)) {
> > +			netdev_hw_addr_list_for_each(ha, uc) {
> >  				sun8i_dwmac_set_umac_addr(hw, ha->addr, i);
> >  				i++;
> >  			}
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c b/dri=
vers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
> > index 66337cfd9824..1630f1072e55 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
> > @@ -147,7 +147,9 @@ static void dwmac1000_set_mchash(void __iomem *ioad=
dr, u32 *mcfilterbits,
> >  }
> > =20
> >  static void dwmac1000_set_filter(struct mac_device_info *hw,
> > -				 struct net_device *dev)
> > +				 struct net_device *dev,
> > +				 struct netdev_hw_addr_list *uc,
> > +				 struct netdev_hw_addr_list *mc)
> >  {
> >  	void __iomem *ioaddr =3D (void __iomem *)dev->base_addr;
> >  	unsigned int value =3D 0;
> > @@ -156,7 +158,7 @@ static void dwmac1000_set_filter(struct mac_device_=
info *hw,
> >  	int mcbitslog2 =3D hw->mcast_bits_log2;
> > =20
> >  	pr_debug("%s: # mcasts %d, # unicast %d\n", __func__,
> > -		 netdev_mc_count(dev), netdev_uc_count(dev));
> > +		 netdev_hw_addr_list_count(mc), netdev_hw_addr_list_count(uc));
> > =20
> >  	memset(mc_filter, 0, sizeof(mc_filter));
> > =20
> > @@ -164,16 +166,16 @@ static void dwmac1000_set_filter(struct mac_devic=
e_info *hw,
> >  		value =3D GMAC_FRAME_FILTER_PR | GMAC_FRAME_FILTER_PCF;
> >  	} else if (dev->flags & IFF_ALLMULTI) {
> >  		value =3D GMAC_FRAME_FILTER_PM;	/* pass all multi */
> > -	} else if (!netdev_mc_empty(dev) && (mcbitslog2 =3D=3D 0)) {
> > +	} else if (!netdev_hw_addr_list_empty(mc) && (mcbitslog2 =3D=3D 0)) {
> >  		/* Fall back to all multicast if we've no filter */
> >  		value =3D GMAC_FRAME_FILTER_PM;
> > -	} else if (!netdev_mc_empty(dev)) {
> > +	} else if (!netdev_hw_addr_list_empty(mc)) {
> >  		struct netdev_hw_addr *ha;
> > =20
> >  		/* Hash filter for multicast */
> >  		value =3D GMAC_FRAME_FILTER_HMC;
> > =20
> > -		netdev_for_each_mc_addr(ha, dev) {
> > +		netdev_hw_addr_list_for_each(ha, mc) {
> >  			/* The upper n bits of the calculated CRC are used to
> >  			 * index the contents of the hash table. The number of
> >  			 * bits used depends on the hardware configuration
> > @@ -194,7 +196,7 @@ static void dwmac1000_set_filter(struct mac_device_=
info *hw,
> >  	dwmac1000_set_mchash(ioaddr, mc_filter, mcbitslog2);
> > =20
> >  	/* Handle multiple unicast addresses (perfect filtering) */
> > -	if (netdev_uc_count(dev) + 1 > perfect_addr_number)
> > +	if (netdev_hw_addr_list_count(uc) + 1 > perfect_addr_number)
> >  		/* Switch to promiscuous mode if more than unicast
> >  		 * addresses are requested than supported by hardware.
> >  		 */
> > @@ -203,7 +205,7 @@ static void dwmac1000_set_filter(struct mac_device_=
info *hw,
> >  		int reg =3D 1;
> >  		struct netdev_hw_addr *ha;
> > =20
> > -		netdev_for_each_uc_addr(ha, dev) {
> > +		netdev_hw_addr_list_for_each(ha, uc) {
> >  			stmmac_set_mac_addr(ioaddr, ha->addr,
> >  					    GMAC_ADDR_HIGH(reg),
> >  					    GMAC_ADDR_LOW(reg));
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac100_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwmac100_core.c
> > index 94d24d355d95..450f83083796 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac100_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac100_core.c
> > @@ -76,7 +76,9 @@ static void dwmac100_get_umac_addr(struct mac_device_=
info *hw,
> >  }
> > =20
> >  static void dwmac100_set_filter(struct mac_device_info *hw,
> > -				struct net_device *dev)
> > +				struct net_device *dev,
> > +				struct netdev_hw_addr_list *uc,
> > +				struct netdev_hw_addr_list *mc)
> >  {
> >  	void __iomem *ioaddr =3D (void __iomem *)dev->base_addr;
> >  	u32 value =3D readl(ioaddr + MAC_CONTROL);
> > @@ -85,13 +87,13 @@ static void dwmac100_set_filter(struct mac_device_i=
nfo *hw,
> >  		value |=3D MAC_CONTROL_PR;
> >  		value &=3D ~(MAC_CONTROL_PM | MAC_CONTROL_IF | MAC_CONTROL_HO |
> >  			   MAC_CONTROL_HP);
> > -	} else if ((netdev_mc_count(dev) > HASH_TABLE_SIZE)
> > +	} else if ((netdev_hw_addr_list_count(mc) > HASH_TABLE_SIZE)
> >  		   || (dev->flags & IFF_ALLMULTI)) {
> >  		value |=3D MAC_CONTROL_PM;
> >  		value &=3D ~(MAC_CONTROL_PR | MAC_CONTROL_IF | MAC_CONTROL_HO);
> >  		writel(0xffffffff, ioaddr + MAC_HASH_HIGH);
> >  		writel(0xffffffff, ioaddr + MAC_HASH_LOW);
> > -	} else if (netdev_mc_empty(dev)) {	/* no multicast */
> > +	} else if (netdev_hw_addr_list_empty(mc)) {	/* no multicast */
> >  		value &=3D ~(MAC_CONTROL_PM | MAC_CONTROL_PR | MAC_CONTROL_IF |
> >  			   MAC_CONTROL_HO | MAC_CONTROL_HP);
> >  	} else {
> > @@ -106,7 +108,7 @@ static void dwmac100_set_filter(struct mac_device_i=
nfo *hw,
> >  			   MAC_CONTROL_IF | MAC_CONTROL_HO);
> > =20
> >  		memset(mc_filter, 0, sizeof(mc_filter));
> > -		netdev_for_each_mc_addr(ha, dev) {
> > +		netdev_hw_addr_list_for_each(ha, mc) {
> >  			/* The upper 6 bits of the calculated CRC are used to
> >  			 * index the contents of the hash table
> >  			 */
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c b/driver=
s/net/ethernet/stmicro/stmmac/dwmac4_core.c
> > index efbe2ec4c213..263d6da15c00 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
> > @@ -504,7 +504,9 @@ static void dwmac4_set_eee_timer(struct mac_device_=
info *hw, int ls, int tw)
> >  }
> > =20
> >  static void dwmac4_set_filter(struct mac_device_info *hw,
> > -			      struct net_device *dev)
> > +			      struct net_device *dev,
> > +			      struct netdev_hw_addr_list *uc,
> > +			      struct netdev_hw_addr_list *mc)
> >  {
> >  	void __iomem *ioaddr =3D (void __iomem *)dev->base_addr;
> >  	int numhashregs =3D (hw->multicast_filter_bins >> 5);
> > @@ -536,18 +538,19 @@ static void dwmac4_set_filter(struct mac_device_i=
nfo *hw,
> >  		}
> > =20
> >  	} else if ((dev->flags & IFF_ALLMULTI) ||
> > -		   (netdev_mc_count(dev) > hw->multicast_filter_bins)) {
> > +		   netdev_hw_addr_list_count(mc) > hw->multicast_filter_bins) {
> >  		/* Pass all multi */
> >  		value |=3D GMAC_PACKET_FILTER_PM;
> >  		/* Set all the bits of the HASH tab */
> >  		memset(mc_filter, 0xff, sizeof(mc_filter));
> > -	} else if (!netdev_mc_empty(dev) && (dev->flags & IFF_MULTICAST)) {
> > +	} else if (!netdev_hw_addr_list_empty(mc) &&
> > +		   (dev->flags & IFF_MULTICAST)) {
> >  		struct netdev_hw_addr *ha;
> > =20
> >  		/* Hash filter for multicast */
> >  		value |=3D GMAC_PACKET_FILTER_HMC;
> > =20
> > -		netdev_for_each_mc_addr(ha, dev) {
> > +		netdev_hw_addr_list_for_each(ha, mc) {
> >  			/* The upper n bits of the calculated CRC are used to
> >  			 * index the contents of the hash table. The number of
> >  			 * bits used depends on the hardware configuration
> > @@ -569,13 +572,13 @@ static void dwmac4_set_filter(struct mac_device_i=
nfo *hw,
> >  	value |=3D GMAC_PACKET_FILTER_HPF;
> > =20
> >  	/* Handle multiple unicast addresses */
> > -	if (netdev_uc_count(dev) + 1 > hw->unicast_filter_entries) {
> > +	if (netdev_hw_addr_list_count(uc) + 1 > hw->unicast_filter_entries) {
> >  		value |=3D GMAC_PACKET_FILTER_PR;
> >  	} else {
> >  		struct netdev_hw_addr *ha;
> >  		int reg =3D 1;
> > =20
> > -		netdev_for_each_uc_addr(ha, dev) {
> > +		netdev_hw_addr_list_for_each(ha, uc) {
> >  			dwmac4_set_umac_addr(hw, ha->addr, reg);
> >  			reg++;
> >  		}
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index d5bcbd6dfadf..5527d825a299 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > @@ -498,7 +498,9 @@ static void dwxgmac2_set_mchash(void __iomem *ioadd=
r, u32 *mcfilterbits,
> >  }
> > =20
> >  static void dwxgmac2_set_filter(struct mac_device_info *hw,
> > -				struct net_device *dev)
> > +				struct net_device *dev,
> > +				struct netdev_hw_addr_list *uc,
> > +				struct netdev_hw_addr_list *mc)
> >  {
> >  	void __iomem *ioaddr =3D (void __iomem *)dev->base_addr;
> >  	u32 value =3D readl(ioaddr + XGMAC_PACKET_FILTER);
> > @@ -515,17 +517,18 @@ static void dwxgmac2_set_filter(struct mac_device=
_info *hw,
> >  		value |=3D XGMAC_FILTER_PR;
> >  		value |=3D XGMAC_FILTER_PCF;
> >  	} else if ((dev->flags & IFF_ALLMULTI) ||
> > -		   (netdev_mc_count(dev) > hw->multicast_filter_bins)) {
> > +		   netdev_hw_addr_list_count(mc) > hw->multicast_filter_bins) {
> >  		value |=3D XGMAC_FILTER_PM;
> > =20
> >  		for (i =3D 0; i < XGMAC_MAX_HASH_TABLE; i++)
> >  			writel(~0x0, ioaddr + XGMAC_HASH_TABLE(i));
> > -	} else if (!netdev_mc_empty(dev) && (dev->flags & IFF_MULTICAST)) {
> > +	} else if (!netdev_hw_addr_list_empty(mc) &&
> > +		   (dev->flags & IFF_MULTICAST)) {
> >  		struct netdev_hw_addr *ha;
> > =20
> >  		value |=3D XGMAC_FILTER_HMC;
> > =20
> > -		netdev_for_each_mc_addr(ha, dev) {
> > +		netdev_hw_addr_list_for_each(ha, mc) {
> >  			u32 nr =3D (bitrev32(~crc32_le(~0, ha->addr, 6)) >>
> >  					(32 - mcbitslog2));
> >  			mc_filter[nr >> 5] |=3D (1 << (nr & 0x1F));
> > @@ -535,13 +538,13 @@ static void dwxgmac2_set_filter(struct mac_device=
_info *hw,
> >  	dwxgmac2_set_mchash(ioaddr, mc_filter, mcbitslog2);
> > =20
> >  	/* Handle multiple unicast addresses */
> > -	if (netdev_uc_count(dev) + 1 > hw->unicast_filter_entries) {
> > +	if (netdev_hw_addr_list_count(uc) + 1 > hw->unicast_filter_entries) {
> >  		value |=3D XGMAC_FILTER_PR;
> >  	} else {
> >  		struct netdev_hw_addr *ha;
> >  		int reg =3D 1;
> > =20
> > -		netdev_for_each_uc_addr(ha, dev) {
> > +		netdev_hw_addr_list_for_each(ha, uc) {
> >  			dwxgmac2_set_umac_addr(hw, ha->addr, reg);
> >  			reg++;
> >  		}
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/e=
thernet/stmicro/stmmac/hwif.h
> > index 6895ae21f918..ee139725dac2 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
> > @@ -355,7 +355,9 @@ struct stmmac_ops {
> >  	int (*host_mtl_irq_status)(struct stmmac_priv *priv,
> >  				   struct mac_device_info *hw, u32 chan);
> >  	/* Multicast filter setting */
> > -	void (*set_filter)(struct mac_device_info *hw, struct net_device *dev=
);
> > +	void (*set_filter)(struct mac_device_info *hw, struct net_device *dev,
> > +			   struct netdev_hw_addr_list *uc,
> > +			   struct netdev_hw_addr_list *mc);
> >  	/* Flow control setting */
> >  	void (*flow_ctrl)(struct mac_device_info *hw, unsigned int duplex,
> >  			  unsigned int fc, unsigned int pause_time, u8 tx_cnt);
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 15a3fa41879c..e9eda9235b24 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -6329,23 +6329,30 @@ static void stmmac_tx_timeout(struct net_device=
 *dev, unsigned int txqueue)
> >  	stmmac_global_err(priv);
> >  }
> > =20
> > -/**
> > - *  stmmac_set_rx_mode - entry point for multicast addressing
> > - *  @dev : pointer to the device structure
> > - *  Description:
> > - *  This function is a driver entry point which gets called by the ker=
nel
> > - *  whenever multicast addresses must be enabled/disabled.
> > - *  Return value:
> > - *  void.
> > - *
> > - *  FIXME: This may need RXC to be running, but it may be called with =
BH
> > - *  disabled, which means we can't call phylink_rx_clk_stop*().
> > - */
> > +static int stmmac_set_rx_mode_async(struct net_device *dev,
> > +				    struct netdev_hw_addr_list *uc,
> > +				    struct netdev_hw_addr_list *mc)
> > +{
> > +	struct stmmac_priv *priv =3D netdev_priv(dev);
> > +
> > +	phylink_rx_clk_stop_block(priv->phylink);
> > +	stmmac_set_filter(priv, priv->hw, dev, uc, mc);
> > +	phylink_rx_clk_stop_unblock(priv->phylink);
> > +
> > +	return 0;
> > +}
> > +
> >  static void stmmac_set_rx_mode(struct net_device *dev)
> >  {
> >  	struct stmmac_priv *priv =3D netdev_priv(dev);
> > =20
> > -	stmmac_set_filter(priv, priv->hw, dev);
> > +	phylink_rx_clk_stop_block(priv->phylink);
> > +
> > +	netif_addr_lock_bh(dev);
> > +	stmmac_set_filter(priv, priv->hw, dev, &dev->uc, &dev->mc);
> > +	netif_addr_unlock_bh(dev);
> > +
> > +	phylink_rx_clk_stop_unblock(priv->phylink);
> >  }
> > =20
> >  /**
> > @@ -7585,7 +7592,7 @@ static const struct net_device_ops stmmac_netdev_=
ops =3D {
> >  	.ndo_change_mtu =3D stmmac_change_mtu,
> >  	.ndo_fix_features =3D stmmac_fix_features,
> >  	.ndo_set_features =3D stmmac_set_features,
> > -	.ndo_set_rx_mode =3D stmmac_set_rx_mode,
> > +	.ndo_set_rx_mode_async =3D stmmac_set_rx_mode_async,
> >  	.ndo_tx_timeout =3D stmmac_tx_timeout,
> >  	.ndo_eth_ioctl =3D stmmac_ioctl,
> >  	.ndo_get_stats64 =3D stmmac_get_stats64,
> > @@ -8678,9 +8685,7 @@ int stmmac_resume(struct device *dev)
> > =20
> >  init_coalesce:
> >  	stmmac_init_coalesce(priv);
> > -	phylink_rx_clk_stop_block(priv->phylink);
> >  	stmmac_set_rx_mode(ndev);
> > -	phylink_rx_clk_stop_unblock(priv->phylink);
> > =20
> >  	stmmac_vlan_restore(priv);
> > =20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c b/d=
rivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
> > index df696e2c1528..975dd90746c3 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
> > @@ -621,6 +621,7 @@ static int stmmac_test_hfilt(struct stmmac_priv *pr=
iv)
> >  	if (ret)
> >  		return ret;
> > =20
> > +	netif_rx_mode_sync(priv->dev);
> >  	attr.dst =3D gd_addr;
> > =20
> >  	/* Shall receive packet */
> > @@ -636,6 +637,7 @@ static int stmmac_test_hfilt(struct stmmac_priv *pr=
iv)
> > =20
> >  cleanup:
> >  	dev_mc_del(priv->dev, gd_addr);
> > +	netif_rx_mode_sync(priv->dev);
> >  	return ret;
> >  }
> > =20
> > @@ -665,6 +667,7 @@ static int stmmac_test_pfilt(struct stmmac_priv *pr=
iv)
> >  	if (ret)
> >  		return ret;
> > =20
> > +	netif_rx_mode_sync(priv->dev);
> >  	attr.dst =3D gd_addr;
> > =20
> >  	/* Shall receive packet */
> > @@ -680,6 +683,7 @@ static int stmmac_test_pfilt(struct stmmac_priv *pr=
iv)
> > =20
> >  cleanup:
> >  	dev_uc_del(priv->dev, gd_addr);
> > +	netif_rx_mode_sync(priv->dev);
> >  	return ret;
> >  }
> > =20
> > @@ -711,6 +715,7 @@ static int stmmac_test_mcfilt(struct stmmac_priv *p=
riv)
> >  	if (ret)
> >  		return ret;
> > =20
> > +	netif_rx_mode_sync(priv->dev);
> >  	attr.dst =3D uc_addr;
> > =20
> >  	/* Shall receive packet */
> > @@ -726,6 +731,7 @@ static int stmmac_test_mcfilt(struct stmmac_priv *p=
riv)
> > =20
> >  cleanup:
> >  	dev_uc_del(priv->dev, uc_addr);
> > +	netif_rx_mode_sync(priv->dev);
> >  	return ret;
> >  }
> > =20
> > @@ -757,6 +763,7 @@ static int stmmac_test_ucfilt(struct stmmac_priv *p=
riv)
> >  	if (ret)
> >  		return ret;
> > =20
> > +	netif_rx_mode_sync(priv->dev);
> >  	attr.dst =3D mc_addr;
> > =20
> >  	/* Shall receive packet */
> > @@ -772,6 +779,7 @@ static int stmmac_test_ucfilt(struct stmmac_priv *p=
riv)
> > =20
> >  cleanup:
> >  	dev_mc_del(priv->dev, mc_addr);
> > +	netif_rx_mode_sync(priv->dev);
> >  	return ret;
> >  }
> > =20
> > @@ -848,6 +856,8 @@ static int stmmac_test_flowctrl(struct stmmac_priv =
*priv)
> >  	if (ret)
> >  		goto cleanup;
> > =20
> > +	netif_rx_mode_sync(priv->dev);
> > +
> >  	for (i =3D 0; i < pkt_count; i++) {
> >  		struct stmmac_packet_attrs attr =3D { };
> > =20
> > @@ -886,6 +896,7 @@ static int stmmac_test_flowctrl(struct stmmac_priv =
*priv)
> >  cleanup:
> >  	dev_mc_del(priv->dev, paddr);
> >  	dev_set_promiscuity(priv->dev, -1);
> > +	netif_rx_mode_sync(priv->dev);
> >  	stmmac_sft_remove_pack(&tpriv->pt);
> >  	kfree(tpriv);
> >  	return ret;
> > diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> > index 694b6d29f680..506a048931a9 100644
> > --- a/include/linux/netdevice.h
> > +++ b/include/linux/netdevice.h
> > @@ -5233,6 +5233,7 @@ static inline void __dev_mc_unsync(struct net_dev=
ice *dev,
> > =20
> >  /* Functions used for secondary unicast and multicast support */
> >  void dev_set_rx_mode(struct net_device *dev);
> > +void netif_rx_mode_sync(struct net_device *dev);
> >  void netif_rx_mode_schedule_retry(struct net_device *dev);
> >  int netif_set_promiscuity(struct net_device *dev, int inc);
> >  int dev_set_promiscuity(struct net_device *dev, int inc);
> > diff --git a/net/core/dev.h b/net/core/dev.h
> > index 4e9e8cd15697..eda16e148396 100644
> > --- a/net/core/dev.h
> > +++ b/net/core/dev.h
> > @@ -177,7 +177,6 @@ void __dev_set_rx_mode(struct net_device *dev);
> >  int __dev_set_promiscuity(struct net_device *dev, int inc, bool notify=
);
> >  void netif_rx_mode_init(struct net_device *dev);
> >  void netif_rx_mode_run(struct net_device *dev);
> > -void netif_rx_mode_sync(struct net_device *dev);
> >  void netif_rx_mode_cancel_retry(struct net_device *dev);
> > =20
> >  /* Events for the async netdev work, tracked in netdev->work_core_pend=
ing. */
> > diff --git a/net/core/dev_addr_lists.c b/net/core/dev_addr_lists.c
> > index 1a8e47244223..e8fe494b830e 100644
> > --- a/net/core/dev_addr_lists.c
> > +++ b/net/core/dev_addr_lists.c
> > @@ -1642,3 +1642,4 @@ void netif_rx_mode_sync(struct net_device *dev)
> >  	if (__netdev_work_core_cancel(dev, NETDEV_WORK_RX_MODE))
> >  		netif_rx_mode_run(dev);
> >  }
> > +EXPORT_SYMBOL_GPL(netif_rx_mode_sync);
> >=20
>=20

--i+nUZhEd5SYgDgCy
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxwKwQAKCRA6cBh0uS2t
rK11AQC2GDcfONT/DfHDEtEWI+WEceqrcKltn2mXUzj9LojYwwEAz/V70UPawmBA
3lybfSl02oRLlQ0g7sORCnla6/MmqAk=
=TQPO
-----END PGP SIGNATURE-----

--i+nUZhEd5SYgDgCy--
