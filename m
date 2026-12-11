Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957467;
	b=SzVYz9Y6QfbRXCYaoU+wPkV4HFO3MMm7ZHHlqOeCGdmmb25QHY2x/g+DzzZ/uRnS64gX
	 NxsqDuoWwrZZSriwQ4xA0IRCtZ1pDwIG8N6mYPxxqz0gTa174MvKMJNoxbHSvgu65JEGr
	 C5y+/Yrik6QUuNtlau2wThqzvS/y0/x+AfAxzuqkpqRBuNGqkFwdHR2t48c6ezcnykkf1
	 pja129mqt3DrwHzatZcc/JexMxq6quc3a/hMBzt8UWvjGg6ppeDDChfdxpHqwiH0Ji4Fu
	 8EO6XO0S8BaiKtb6RK7vvimhxE2lH+GTIFkMseVS54deUD/ota4YPxv/CxhJcUeiHeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ua94/ocOBXGY6NoAaDxC2dN8EumS24/XlAjR30yWkBs=;
	b=pR9efVWY79GULZkAW1acibtL0EvUj4w6emnc8YKD4wJCHhUEY9ui6uoTJ0J7UzH0YCuX
	 nBlQfhDpPSFU46b+J7dqT4MQXK7/2tMfZOruJA48pPjwu4SHGjxxrIzEH9TcQYEcHc6ok
	 mTqJ+sdtwq7afpHMMUIvk6iadDdf1Z345gyjVspFgRDZ6eyZWdf+xZh1uqcfVqosXFL8g
	 x1cMVBAo1rTdPXMLjoRayJFqP2eLEhhymDkfZEZDYO/Be7Ga1+STe0dOiCFLumeRNmy2B
	 5OTCXcjDPvs7pOCYSr8FM+VYl1uZQLmtSCnoCrqE+ju6CmeVQLvPlg7N8KVDCyXDGlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EgsqUOJv;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A094606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A094606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EgsqUOJv
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94975041698so50814685a.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:51:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796957466; x=1797562266; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ua94/ocOBXGY6NoAaDxC2dN8EumS24/XlAjR30yWkBs=;
        b=EgsqUOJvnPGmBIZqKH6DITWFtf3uJ4BgwTz9w7gsTG6/5cHb/bEHGl1VW59nfZrcGX
         4cMPnAnzGVYIaTewtJ/JoITCx5cOWwuwKWd5SPX0KPmMX6yC93SSyU3ctmt1hoBsHET3
         6qnrJi5aE+aM1N5Kq4oyYawrSqhpqIS9GmlCismnc/wT6NdZ2I3X793kWfMoMJFK8iw9
         shVCBbuvchUN17kvHlG9994la0qIwJ9T9owT3acZW8AhhGjTKyjjbk/dy/Xv/JKmcIer
         gjFxvgR8eFp7X/rvx6vxeTvn9nZ/gA+VYOiTG1LWcNFTLBnIoNpZ7zE21DrKYEH8itoB
         h/MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957466; x=1797562266;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ua94/ocOBXGY6NoAaDxC2dN8EumS24/XlAjR30yWkBs=;
        b=AO8ZAyk7jBe2RgWEW0pHv2lo8nAQLrOik3fuDosPuy1YWIn8blCaxzsYCPf6zoSFI/
         36nvbcH47DWXGqYee3DDz/U6ETU1I5lqZggu7LFP2Qwo4b0H2SD7H0Jza48Sno/9Wzxy
         fngUnMqLrduT+jk2AvQaavt82AlyP3ech/x5dRb8nUuf0IXD+nc/UQQzldseS8lW3aym
         j9fU1nWq44fv0y4MQJJg3igIRW4NygTTbs6qwSzqlqBQvtdJeNwMOHBPyPz6lYgk3IZc
         7eUyfyvbj9+7kho58SZDdE5JenDDhEDn22s6IBW4mkWzmP1J3sqmO8t6R/T0RTe3qPb/
         fjBQ==
X-Forwarded-Encrypted: i=1; AL+hErEojADqtle3BWry1jk2wQybBSr+cmmRqYG1eeKPY6a07Dr0jKfjcSZ0WASar3EuOOmoainWPtw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UkavornwKByZoCmwdBb+u8vpy2RhGAJouNaTD69F+kSpzwo1B
	KEB9MYdmAwOJI+NzZW/GvcRgDzvn5OqmE9UJSd+PlOlsaS+MmqL5se47+USU9O+7AFfdVudR9P3
	zKzhoplazRg==
X-Received: from qknpe27.prod.google.com ([2002:a05:620a:851b:b0:94a:746c:276b])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:1a28:b0:94a:68ac:6232
 with SMTP id af79cd13be357-94aec738ff3mr7464885a.1.1796957465711; Thu, 10 Dec
 2026 18:51:05 -0800 (PST)
Date: Thu, 10 Dec 2026 21:51:05 -0500
In-Reply-To: <axRK7-_y0UmjBOHL@lore-desk>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204-stmmac-rx-mb-v14-2-5506796fd39e@oss.qualcomm.com>
 <179646788129.3146.10432733850677593398@kernel.org> <axP6DyBA-92gZtO9@lore-desk>
 <axRK7-_y0UmjBOHL@lore-desk>
Message-ID: <willemb.2a2b2b6b252@google.com>
Subject: Re: [PATCH net-next v14 2/5] net: stmmac: remove software VLAN tag stripping
From: Willem de Bruijn <willemb@google.com>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>, netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, ast@kernel.org, 
	daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com, 
	sdf@fomichev.me, Jose.Abreu@synopsys.com, boon.leong.ong@intel.com, 
	horms@kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	matthew.gerlach@altera.com, boon.khai.ng@altera.com, linux@armlinux.org.uk, 
	willemb@google.com, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org, nb@tipi-net.de
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Lorenzo Bianconi wrote:
> On Dec 05, Lorenzo Bianconi wrote:
> > On Dec 05, netdev-bot+sashiko@kernel.org wrote:
> > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > issue(s) to consider.
> > >=20
> > > Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
> > >=20
> > > If you believe none of the issues are legitimate, please reply to eac=
h
> > > issue of Medium severity or higher and explain why the AI is wrong.
> > > If any of them are legitimate and you plan to respin, please let patc=
hwork
> > > know by including "pw-bot: cr" as a separate line at the end of your =
reply
> > > (one such reply per series is enough).
> > >=20
> > > - [Medium] With this patch, the PHY is allowed to stop RXC in LPI on
> > >   dwmac100/dwmac1000 and on DWXLGMAC builds that have no vlhash/vlins=
.
> > >=20
> > > --
> > >=20
> > > net: stmmac: remove software VLAN tag stripping
> > >=20
> > > This removes the software VLAN stripping fallback in stmmac_rx_vlan()=
.
> > > stmmac_has_ip_ethertype() is reworked so it still recognises IPv4/IPv=
6
> > > behind a single in-payload C-tag on RX. NETIF_F_HW_VLAN_CTAG_RX and
> > > NETIF_F_HW_VLAN_STAG_RX are now advertised only on cores that actuall=
y
> > > provide hardware RX VLAN offload.
> > >=20
> > > > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/dr=
ivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > > index b3524d46863da..c429cb9e1ccbe 100644
> > > > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > >=20
> > > [ ... ]
> > >=20
> > > > @@ -8282,15 +8255,15 @@ static int __stmmac_dvr_probe(struct device=
 *device,
> > > >  	ndev->features |=3D ndev->hw_features | NETIF_F_HIGHDMA;
> > > >  	ndev->watchdog_timeo =3D msecs_to_jiffies(watchdog);
> > > >  #ifdef STMMAC_VLAN_TAG_USED
> > > > -	/* Both mac100 and gmac support receive VLAN tag detection */
> > > > -	ndev->features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> > > > -	if (priv->plat->core_type =3D=3D DWMAC_CORE_XGMAC)
> > > > -		ndev->features |=3D NETIF_F_HW_VLAN_STAG_RX;
> > > > -
> > > > -	if (dwmac_is_xmac(priv->plat->core_type)) {
> > > > +	if (stmmac_rx_8021q_offload(priv)) {
> > > > +		ndev->features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> > > >  		ndev->hw_features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> > > >  		priv->hw->hw_vlan_en =3D true;
> > > >  	}
> > > > +
> > > > +	if (stmmac_rx_8021ad_offload(priv))
> > > > +		ndev->features |=3D NETIF_F_HW_VLAN_STAG_RX;
> > > > +
> > >=20
> > > [Severity: Medium]
> > > Can this change let the PHY stop RXC in LPI on cores where it never c=
ould
> > > before, with CONFIG_VLAN_8021Q=3Dy?
> > >=20
> > > Before this patch, NETIF_F_HW_VLAN_CTAG_RX was set on every core. Now
> > > dwmac100/dwmac1000 have no .vlan ops, and dwxlgmac2_vlan_ops has no
> > > .rx_hw_vlan. On those cores without vlhash/vlins, NETIF_F_VLAN_FEATUR=
ES
> > > is therefore empty by the time stmmac_phylink_setup() runs:
> > >=20
> > > stmmac_phylink_setup() {
> > >     ...
> > > 	if (!(priv->plat->flags & STMMAC_FLAG_RX_CLK_RUNS_IN_LPI) &&
> > > 	    !(priv->dev->features & NETIF_F_VLAN_FEATURES))
> > > 		config->eee_rx_clk_stop_enable =3D true;
> > >     ...
> > > }
> > >=20
> > > Because of that, RX clock stop is now on by default for dwmac1000 wit=
h EEE
> > > and for DWXLGMAC without vlhash/vlins.
> > >=20
> > > stmmac_set_rx_mode() still writes the MAC address, hash and frame fil=
ter
> > > registers through stmmac_set_filter() with BH disabled. It does not c=
all
> > > phylink_rx_clk_stop_block():
> > >=20
> > >  *  FIXME: This may need RXC to be running, but it may be called with=
 BH
> > >  *  disabled, which means we can't call phylink_rx_clk_stop*().
> > >  */
> > > static void stmmac_set_rx_mode(struct net_device *dev)
> > >=20
> > > If a multicast join, unicast address change or promisc toggle arrives
> > > while the link is idle in LPI and RXC is stopped, can the hardware fi=
lter
> > > end up out of sync with the software lists? One example is a missed I=
Pv6
> > > solicited-node multicast address, which would break ND until the next
> > > set_rx_mode call.
> > >=20
> > > The commit message acknowledges this window and says a dedicated
> > > follow-up will fix it. That follow-up does not seem to be part of thi=
s
> > > series. At the last commit of the series ("net: stmmac: rework stmmac=
_rx
> > > to support XDP rx multi-buff"), stmmac_phylink_setup() still uses the
> > > same NETIF_F_VLAN_FEATURES gate.
> > >=20
> > > The patch also carries "Fixes: 534df0c1724b", so stable could pick it=
 up
> > > without the decoupling change. Could eee_rx_clk_stop_enable be decoup=
led
> > > from NETIF_F_VLAN_FEATURES before this patch, or in the same series?
> >=20
> > As previously pointed out this issue is not introduced by this patch
> > (CONFIG_VLAN_8021Q=3Dn) so I think it should be fixed with a dedicated =
patch.
>=20
> I posted a dedicated fix for this issue here:
> https://lore.kernel.org/netdev/20261205-stmmac-keep-rxc-running-v1-1-35f8=
cb71cb98@oss.qualcomm.com/T/#u

On standard kernels where CONFIG_VLAN_8021Q=3Dy or =3Dm (STMMAC_VLAN_TAG_US=
ED
defined in common.h:20-21), __stmmac_dvr_probe() previously set
NETIF_F_HW_VLAN_CTAG_RX unconditionally on every core. Because
NETIF_F_VLAN_FEATURES includes NETIF_F_HW_VLAN_CTAG_RX, stmmac_phylink_setu=
p()
(stmmac_main.c:1424-1426) kept config->eee_rx_clk_stop_enable =3D=3D false =
on all
cores.

With this patch, DWMAC_CORE_GMAC (dwmac1000: hwif.c has .vlan =3D NULL,
dwmac1000_dma.c supports dma_cap->eee at line 237, and neither vlhash nor
vlins is ever set on dwmac1000) and DWXLGMAC without vlhash/vlins
(dwxlgmac2_vlan_ops has no .rx_hw_vlan) now have an empty
NETIF_F_VLAN_FEATURES mask even under CONFIG_VLAN_8021Q=3Dy/m. This patch
therefore actively flips eee_rx_clk_stop_enable from false to true by defau=
lt
on those platforms.

Patch 1/5 in this very series exists because Patch 2/5 newly exposes RXC
clock-stop failures on default configs, yet stmmac_set_rx_mode() (running i=
n
BH-disabled context without phylink_rx_clk_stop_block()) is left broken unt=
il
a separate, unmerged follow-up. The linked 2026-12-05 patch was superseded =
by
PW #1234181 ("net: stmmac: preliminary RXC gating fixes", still new/unmerge=
d
on net-next), which converts to ndo_set_rx_mode_async() and wraps VLAN ops =
but
still leaves EST/PTP unaddressed and does not decouple eee_rx_clk_stop_enab=
le
from NETIF_F_VLAN_FEATURES.

Additionally, carrying "Fixes: 534df0c1724b" invites stable backports of th=
is
commit without PW #1234181, which would regress default CONFIG_VLAN_8021Q=
=3Dy/m
kernels on stable branches as well. Either land/order the RXC gating fix
(PW #1234181 or decoupling eee_rx_clk_stop_enable) before this patch and ke=
ep
the Fixes: backport safe, or avoid enabling eee_rx_clk_stop_enable until th=
e
atomic register accesses are fixed.

(^ bot analysis, obv.)
