Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.71.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839690;
	b=2M1ziv95GVlNe3Th98gnzMRq9nMIKzHg0p5Nr5U/Q/dVDgjjCih9R5nQMfH0TLfGtxys
	 dwRgR2WEOVBOXD+5x7c+2HUhbct7uvAr7JoUiT8rwP67QKp41nWIeWlSH6QQ7snb19K33
	 yr6vWwSCYeVGj1AUzm91AvApacDAjn2lDWZlpWIYHV9gaUH2SE0YjbYRIVJmFmT4NKDCL
	 QDpWcg67yLtx83HI2OPxevIqmL8PqpGgKMrKKjXABu8vBJdYxY+HadiXRLkjOaLTnQ1CF
	 fFnj8lLH4FU/x7W6hKQo+q/Uac65h7NJ6Z/5ZyRs7794BvLBupqs6MbvEbx60N1BBpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839690;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=30BNK3JWxwGd/gshUk+qJA8AuWERMyD/fJo52giGVqI=;
	b=D9gIDGU0/Y+iAtqY6ofjdmIAoq9HKigHJWTXxizpuuK0RwPtckNN4kY3l/Y8YR2qKZeI
	 kwpZ9wSXTymKpvvy7J2DlV572xyi+K3Gs1HC1ILC8xnKBsJg9DCmtQs7n3l8a1C87rl4g
	 7/CxgcasZhK2D1/GtiJ6xvj3Ni0Np09G736xfLpY3lNkwpEsJWVitTfMMIje/A0zQHKSX
	 Ix7/RypQ+0huiKEC1dC6HZQ70zsNF1kew2uGzbeas1qZT/sADFqF0H8tVO8wL+EQAnDB7
	 UQgQimmAS9qKKkHet5vc73yQjgyW+NySTgUDwyjqlt4ErmcQ6PrT2gzu5dzSltZnviQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dilluti0n.com;
	spf=pass smtp.mailfrom=em840244.dilluti0n.com;
	dkim=pass header.d=dilluti0n.com header.i=@dilluti0n.com header.a=rsa-sha256 header.s=s840244 header.b=XBHztgTW;
	arc=none smtp.remote-ip=170.10.71.143
Received: from a5i143.smtp2go.com (a5i143.smtp2go.com [170.10.71.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF0A1606A68B
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 07:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF0A1606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dilluti0n.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em840244.dilluti0n.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dilluti0n.com header.i=@dilluti0n.com header.a=rsa-sha256 header.s=s840244 header.b=XBHztgTW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dilluti0n.com;
 i=@dilluti0n.com; q=dns/txt; s=s840244; t=1797839682; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=30BNK3JWxwGd/gshUk+qJA8AuWERMyD/fJo52giGVqI=;
 b=XBHztgTWMl/kOlBJw93SoZcwzKDyL9X4yIGUdDfkllkdQtAPv+GyoW0GrYxxZGwyMYREK
 Ro/3ckU8gfIWak8/Eznu9oRwSFJ3C41EIr8Qv2/uAjmRFnvrFXAWLa6IWBcqvtN5cfmcHoF
 cV/veDEbEdYolWXAnRQp4ShT7acfH1xRNubwkNU/pU2VsauFD3JDgvzphLS2rip5n/2YIbo
 lFC7jbFmXNpKcoKmaWwmejq2hdO9CbgD9d0PG0xhsi6YRxbJEM7S3xl5olLrcxzS/8DGRov
 iLwGEmuyr85EgJ5THK3HVnaZkWAN/W1udXRy+WihNxDbCLc651lhjbvND8sw==
Received: from [10.40.244.132] (helo=dilluti0n.com)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <hskim@dilluti0n.com>)
	id 1xfYE7-AIkwcC8yTC7-8Gcy;
	Mon, 21 Dec 2026 07:54:36 +0000
Received: from localhost (<unknown> [10.42.0.2])
	by dilluti0n.com (OpenSMTPD) with ESMTP id 4d22852a;
	Mon, 21 Dec 2026 07:54:26 +0000 (UTC)
From: Hee-Suk Kim <hskim@dilluti0n.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 maxime.chevallier@bootlin.com, daniel@makrotopia.org,
 nic_swsd@realtek.com, andrew+netdev@lunn.ch, linux-kernel@vger.kernel.org,
 javen_xu@realsil.com.cn, bjorn@kernel.org
Subject: Re: [PATCH net-next v2 1/4] net: ethtool: add 500baseT2 link mode
In-Reply-To: <179679322548.3148.11909285611172581520@kernel.org>
References: <20261205-giga-lite-v2-1-5b84410edb9f@dilluti0n.com>
 <179679322548.3148.11909285611172581520@kernel.org>
Date: Mon, 21 Dec 2026 16:54:26 +0900
Message-ID: <87jyl3oyq5.fsf@dilluti0n.com>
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
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 840244m:840244atORciv:840244sa_QQ-eHhd
X-smtpcorp-track: aFP5x5OFIx4W.ldPj_kXE_Cai.TUDPegu8mAM

netdev-bot+sashiko@kernel.org writes:

> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [Medium] This patch adds SPEED_500 as a new uAPI speed, but the bonding
>   802.3ad speed mapping in drivers/net/bonding/bond_3ad.c was not=E2=80=A6
> - [Medium] The link_mode_params entry for 500baseT2 is
>   `__DEFINE_LINK_MODE_PARAMS_PAIRS(500, T2, 2, 2, Full, T)`, i.e.=E2=80=A6
> - [Low] net: ethtool: changelog omits 500baseT2 UAPI rationale and GMII
>   restriction
>
> --
>
> net: ethtool: add 500baseT2 link mode
>
> This commit adds ETHTOOL_LINK_MODE_500baseT2_Full_BIT and the SPEED_500
> uAPI constant. It also adds the matching LINK_CAPA_500FD phylib
> capability, which is advertised for GMII interfaces.
>
>> diff --git a/include/uapi/linux/ethtool.h b/include/uapi/linux/ethtool.h
>> index 9e60c17b48c81..aa978de7390af 100644
>> --- a/include/uapi/linux/ethtool.h
>> +++ b/include/uapi/linux/ethtool.h
>
> [ ... ]
>
>> @@ -2204,6 +2205,7 @@ enum ethtool_link_mode_bit_indices {
>>   */
>>  #define SPEED_10		10
>>  #define SPEED_100		100
>> +#define SPEED_500		500
>
> [Severity: Low]
> The changelog says what is added but not why. This adds a new link
> mode bit and a new SPEED_ constant to include/uapi/linux/ethtool.h,
> and both become permanent once merged. Could the commit message also
> explain the reason for them?

Will add more context for v3.

>
> 500 Mbps over two pairs is not an IEEE 802.3 mode. From the rest of
> the series, the motivation seems to be Realtek's proprietary Giga Lite
> mode, which is used by "net: phy: realtek: add Giga Lite support" and
> "r8169: enable Giga Lite on RTL8168H/EP/FP". Anyone who later runs git
> blame on ETHTOOL_LINK_MODE_500baseT2_Full_BIT or SPEED_500 will find
> only this commit. It would help to name Giga Lite here and say that it
> is a vendor extension and not a standard mode. Earlier non-standard
> additions, such as the BroadR-Reach link mode added for bcm54811,
> described the motivating mode in the uAPI commit itself.
>
> The phy_caps_from_interface() change also needs a sentence in the
> changelog. The new check grants LINK_CAPA_500FD only when interface is
> PHY_INTERFACE_MODE_GMII. It sits outside the RGMII/SGMII/QSGMII/GMII
> fallthrough that every other gigabit capability uses, so RGMII and
> SGMII users never get the capability. The in-code comment says the
> only PHYs known to support 500baseT2 are attached over GMII. The
> changelog does not say which PHYs those are, or why GMII in particular
> is the right gate. Could you spell that out? Could you also say what a
> future driver using a different interface mode would need to change
> to expose 500baseT2?
>
> [Severity: Medium]
>
> SPEED_500 is now a valid speed. Should the bonding 802.3ad speed mapping
> in drivers/net/bonding/bond_3ad.c be updated to match?

Yeah, I think this should be updated along with since if user puts
Giga-Lite NIC as bond slave this may occur.

    ip link add bond0 type bond mode 802.3ad miimon 100
    ip link set enp1s0 master bond0
    ip link set enp1s0 up

Are there any other feature the kernel offers to handle internal PHYs
like this?

>
> enum ad_link_speed_type has no AD_LINK_SPEED_500MBPS. __get_link_speed()
> has no case for SPEED_500, so a slave that reports 500 Mbps takes the
> default branch:
>
> drivers/net/bonding/bond_3ad.c:__get_link_speed() {
>     ...
> 		default:
> 			/* unknown speed value from ethtool. shouldn't happen */
> 			if (slave->speed !=3D SPEED_UNKNOWN)
> 				pr_err_once("%s: (slave %s): unknown ethtool speed (%d) for port %d (=
set it to 0)\n",
> 				...
> 			speed =3D 0;
>     ...
> }
>
> This seems to cause the following:
>
> - ad_update_actor_keys() builds the LACP actor key with speed 0 and logs
>   "speed changed to 0 on port N".
>
> - Because speed is 0, it takes the !speed branch and skips setting
>   AD_PORT_BEGIN. A real speed change, such as a downshift from 1000 to
>   500, then does not restart the LACP state machine.
>
> - __get_agg_bandwidth() also has no 500 Mbps case and returns 0 for the
>   aggregator, so ad_select=3Dbandwidth can pick the wrong aggregator.
>
> This case can happen later in the same series. "net: phy: realtek: add
> Giga Lite support" makes the PHY report SPEED_500, and "r8169: enable
> Giga Lite on RTL8168H/EP/FP" sets MAC_500FD. An RTL8168H/EP/FP bond slave
> linked at Giga Lite would therefore reach this path. No patch in the
> series touches bond_3ad.c.
>
> Earlier speed additions such as SPEED_800000 and SPEED_1600000 did update
> these tables.
>
>> diff --git a/net/ethtool/common.c b/net/ethtool/common.c
>> index ec67fbd6bb86a..f8fc67e1f3a2c 100644
>> --- a/net/ethtool/common.c
>> +++ b/net/ethtool/common.c
>
> [ ... ]
>
>> @@ -469,6 +471,7 @@ const struct link_mode_info link_mode_params[] =3D {
>>  	__DEFINE_LINK_MODE_PARAMS(1600000, KR8, Full, K),
>>  	__DEFINE_LINK_MODE_PARAMS(1600000, DR8, Full, D),
>>  	__DEFINE_LINK_MODE_PARAMS(1600000, DR8_2, Full, D),
>> +	__DEFINE_LINK_MODE_PARAMS_PAIRS(500, T2, 2, 2, Full, T),
>
> [Severity: Medium]
>
> Is (2, 2) the right pair encoding for this mode? It sets both min_pairs
> and pairs to 2, which says 500baseT2 only works on a BASE-T port with
> exactly 2 pairs.
>
> phy_caps_medium_get_supported() in drivers/net/phy/phy_caps.c keeps a
> pair-aware mode only when:
>
> 		if (link_mode_params[i].mediums & BIT(medium) &&
> 		    (!link_mode_params[i].min_pairs ||
> 		      (link_mode_params[i].min_pairs <=3D pairs &&
> 		      link_mode_params[i].pairs >=3D pairs)))
> 			linkmode_set_bit(i, supported);
>
> On a 4-pair port the check "pairs >=3D 4" fails for this entry, so the mo=
de
> is dropped. Here is the path:
>
> phy_setup_ports()
>   phy_default_setup_single_port()
>     port->pairs =3D 4 (taken from 1000baseT)
>   phy_add_port()
>     phy_port_update_supported()
>       phy_caps_medium_get_supported(.., BASET, 4)
>
> The same happens for a DT-described port with pairs =3D <4>.
>
> 500baseT2 is then missing from port->supported, which user space sees
> through ETHTOOL_A_PORT_SUPPORTED_MODES. phy_setup_ports() then ANDs
> phydev->supported with that mask, so the mode is removed from
> phydev->supported as well.
>
> 10baseT and 100baseT also use 2 pairs of a 4-pair cable, and they are
> encoded as (2, 4). Giga Lite also runs over ordinary 4-pair RJ45 cabling.
>
> Should this be __DEFINE_LINK_MODE_PARAMS_PAIRS(500, T2, 2, 4, Full, T)?
>
> The only user in this series, rtlgen_config_init() from "net: phy:
> realtek: add Giga Lite support", avoids the filter only because it sets
> the bit in config_init(), which runs after the probe-time
> phy_setup_ports(). A PHY driver that declares 500baseT2 in get_features()
> or probe would silently lose the mode.

Good catch, I'll update it for whenever that happens. 2 and 4 are
semantically correct anyway.

Thanks,
hsk

>
> --=20
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261205-giga-lite-v2-0-5b84410edb9f%40dilluti0n.com
