Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.187.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889413;
	b=kf8UoHz+NkcVsyzNPq5xbvPVNnGOGuofOnlagBSL2Jp32u9PHR2Kvl5Wa/zz1LJn4EdO
	 H625N7ZJfRe2AKl722vst/Wo27zwbBbiK1NE/BVSoUMdwydFciLkIv2fkhduzZ2XmG9LA
	 3PnQtk4QzgI9pBZ/C5fzmDVW/si/IvqvU5yEtndVaER8EZG4L+FWPTzxqp6mS0lHrEmhD
	 3avmy3foSOCwc8FrMXzDekhu5+w8sZrGestB7HeHBSjHsf4gB1oFrehUTVHYz6kG3vR2S
	 fc9eDyySpt7W35vmzJdq9AH23GEB7OlqIvjAtcOeI/L2ksEfT3DDan6utzpjjBd25Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889413;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=gP1r+IolVBUd953M7Mg/cczuoSZEucnHJLfbcbLQlbI=;
	b=d0rbvFcQSBl5t4u4Smhh0x6i4S70OXZeOoVvVP4B4hJsxLF4+frjRAyu9F3yNmmg3wt3
	 t0KQkZmz8BilPicv3Jfey9f5ziFY7u29yPI4ZFMIzSgETWqlZWCOi5J9krDBJq9ZZk4fR
	 OqIsWf/Vrmon/S02GexDWp3NZ98XHX2N5XX/i2zw5Y+5SdnuC1jYix97emXS82wQHIZHK
	 l4eI+Shrjrw/EOWYL67oN5e25Z+W9YrUthAO8yGzuqosSqEX6/HiN+s5tnIDQLq1wMKTH
	 h6Ul0xhHdJiMlOdHtWFWAaGBon7+w8XhtvvwSsafTm0qrYA03v8aAhQ851CeCPzl7Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=WvI1yHx7;
	arc=none smtp.remote-ip=66.163.187.31
Received: from sonic308-56.consmr.mail.ne1.yahoo.com (sonic308-56.consmr.mail.ne1.yahoo.com [66.163.187.31])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B6B606A683
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 11:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35B6B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=WvI1yHx7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798889411; bh=gP1r+IolVBUd953M7Mg/cczuoSZEucnHJLfbcbLQlbI=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=WvI1yHx7O6r+QUXASqGOfxGUQ27jJ/oxACDWFZkWV1ctxQxIWK/aMyWyIRUL+fKSJlXt7x61xEk
 SN1NZAKuIqzsAz7dUXvdnotWEA6dAyOMUC961YKWLdq1Aext5A758o9flrT56pWnhGJwdJs8hXCMz
 oVEWQPSPwlCRHREL7NY0O4AKFKXovhdJZWRgZPdLTcpjJxA/bWtqm9R3ohGUNEfSyosLZi9nQbTsY
 XCktXFwWkA4UbhpzdvlIV3diI7NRR3LFRSSSO358fqr3x47k0tWHaz5VqA49sO9nu6g6imEak/6Fr
 dRV3afzNDYmOVItTv63664QfvDws7aGdEYZg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798889411; bh=PdD7AApCibfyG1zCsxQGsBP2DezJ3LqmQMcVjhFAYPk=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=f3gkATTdQfp5QttEnhPM2P+IGQf
 7Qu7qpLwk64yjDqFeWLiEq4AzUnymPQg1SOZZ+5IdluL2iDdpQgbShXVawBd6FbdX6t8E8/zPegEb
 lRmfQw2L/CIXKZLkrYZytEqlSjwbQPomud4uC7syGwaUSFsDEr9q7dVqECj6vI3thHCSZItdmOCYJ
 27rypjxe3cEd49NYT+0ybI5KIgfBaLKXJWWS3bMqckVKBqcEq+og//5lcYF70r0lFTFZjd3rMOH6r
 NaHpArPsEjr+sJdq1ttxToZByQEyfvvH+kJX4Ot16PPaKfvzTJ37f4sa1LfwXDsN+Kbl+QlOv4UsL
 Ysr20yQ==
X-YMail-OSG: glteQWAVM1kHqfPCeMgxcEO29MELHuJi5XvJibpYQeoeq069OcS2fm0V8OPYVr5
 cTG9gzbLhDYZuPEgpGpnydd4wTu6DllgbgpEt3p9JzQXqIA8QZ83Jk.Xzd4MiDuqoUnqPkIcny2T
 rAg_m9XxXGWdZfVIGuCP9vwDrZOLTanWDdsJIoPYJR4BGky8x3VsST2fzRP25L_aEs.dERcdgOQ6
 2V_C1XoZailBJ_uVv2yapQVIBMuN9muJpARsPNr56rG2M9rugZi2bDX1Q7hODj8Pofu1fB9rQoha
 Af6ogm2LE86kEkgoIYhylHxnIea9GhBVC9_RMD3aWYcOR9JKQ8G._d9nqgo4rSkI2zrvHVuLGHd2
 jYZiYq5Y_vk55TmSHqYHbtUWpRAIsiT3v5K_ys_Oni_ljYlpc8KgKud6Unrr9mHtQMxDuLRUiiXf
 xx8SxUNMVC2T9fjsX.FQ.uQvhVGpDOLb80cirNH5XBD5QhIFNs_3Xd40PpI74YnKapTRU3o1gkex
 sUwtBSTN0if_vEQ3bdBh08gMl4EHlg3pfYX7C21aeiUQTGTZZJIRSbbazH9rNEpYCzxZAXruK7NI
 DLe5Dk2jLnqh9hrLY7Y8n0rGhNyO5FpjV..kI_G4CkWTa7hTt4xPNeI6Mun8dV1TAjMwy1KciNEZ
 YD2Hz3QL2L6T5EO.ibQZVm5tFRoCxZQ_59FaQsGHu9ecYz0TrrLr5OFtWHHIW0NCfu78wYoKW7bj
 G2MU0t_H.B2TXo59zSmsEN_04Nn.0orQJbKdcpKtENY14meEH5tpr6x5HlzTbNbJNnI54_gy.q27
 HQ0gXFRMYKj6faQ1NzObc9v2Ja5_x6oa4OwOWMVFxVOBXhSVCcwMqFwonBN4PM4OQPl_vHuZlpZi
 39ojIK_UV13nCaQWAk7KPSgC98RLvzmWc22sKDNUwPLYFPbAM_tU6cJ4xzsb4S7zrgbDfLGmwLDd
 NfREdlUAxHzeB1zmA0azv3TUquMBefiI9uya0jtjFlJwYwlTCtzgKfF09K5p1xhoET5sg8wjU58U
 YAoo2C2fe66hEtqkjoQXaI6FYyw0dNHWqicEnbanWscwgpPDMaYa8mwZtcRLhRQahTxH2cQUwzhz
 .NMUc4hsP8OblP.j.lDFGSOTP.4qa.oNYa91zHu37Qh9QBDW0CBK.OhprOiKT7dJOsKYkA7MyciU
 JjQTVv5_WnG05q0UYODNO83w9ytRLaghB8MlyC81LjiIJYKDvKAj4MWLOk7xjLw6ybLpEIez9DIy
 Cj38xRKVV6xAYOSCJsJ1U_IEpX8ZgrUxNxkNKwfB0zJMaGySMHrxKLYPivTWGNymEQqxKvILmVlm
 ZslXShEov6J384VF.skgyQ5MKQNSdmXgs9ah7PjZa4oamxYGQK87RbVCvJnDi7aMQLPzW4aWZKPz
 HrB0mKG2zwm8xoe_gXlyvCfbm7Vq8QoPp3jeY1btt87vP3aI.rwknuNavbvlOn1Q34__CspO14Uj
 Q.g0zxEvBO0TYWG0ljLBP6d6AIQ9psPpH9Kyr4Vt6WNUW6GbR_wGSbvrDx8BsG4lBfvdI3_zO535
 uhMChlsY9E2R8EL6kJgARkrrhcfLX8PbaV1LANesgBf63F1lhVrz.MESh3yxe6XMunDCb_jBFVvF
 8Mi4DwfkuG7ZzNoL4MWnjVcUMld2E77NHSqP0VP0cziWr0y92t2NY5NjHAcgrC0TBFYIDiijGawg
 aLHrg5AduVmjm1zhXvSwxoKQFNyXOSUIpnWw9invG.KvXse7wkkh3aBydr6PCjXJOJ1rItoFcCPO
 c3UQ.UDv.xhtT7xgUgzqWgdD3Cd2FWwf7HNcVIwZR.MVOnJOxSyUx0ImRP.x_7rVCFedjPUHUNfV
 6j.R0AMrJ5kZ3E.AZ7kCWlXrAxDap_EbLJJe0zyvcZnp_shUK4fK0DLdPwuEZuINWsyCFaRXNHVN
 UC3FhN3QAHdRGdjDK7T4CmjeZrcTX4hLWcRnCP05wAEYOa3aK9NMC.RozB9wrRWWpi1.cL.J6sdq
 fCmsNZCNuIjTODtAHXvKMZrh_i1Lpumi_ZjfI1i0HI_qQUs2HI2Ikc7yt7okU4cVaEeNVrw_Tbic
 vQSeLYrC_rX2NV2gYq7yxiDGGsksZnMafN9U_G3bG8dLogVaEV7TT81nA5aLGTXWoLHukkw1kaSU
 b9Nuq3vFpsxRkTyVX.YolzeikXMxY0DPAM8d3tIbZ1yR9Ic.HQln5c70H4X_dVH0JOoiZ7aCTgk.
 89rdHw43_YLN3y4rQbiQoRfryIcuE3eo05_ZCfky9WIIhZzupyhCBEw.4N5LLL0oFH0.B3MdHz9_
 0q9EhTvqwRyXAXc8ra12wQBxWflTFnddHkh5uzC61
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: fd62efbf-3d10-4493-b206-90a17fe8d3e4
Received: from sonic.gate.mail.ne1.yahoo.com by sonic308.consmr.mail.ne1.yahoo.com with HTTP; Sat, 2 Jan 2027 11:30:11 +0000
Received: by hermes--production-ir2-7c4859dc89-9kgzz (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 02c7b0b16e136ac676f7b4126c6f563a;
          Sat, 02 Jan 2027 11:30:05 +0000 (UTC)
Message-ID: <9025c7c3-ca3a-4b88-a327-bb33e34005b0@yahoo.com>
Date: Sat, 2 Jan 2027 12:30:02 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v25 04/15] net: dsa: realtek: rtl8365mb: set
 speed for family D
To: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
 <d369538d-bee2-4550-a661-983e4be1aa1e@yahoo.com>
 <CAJq09z76+qiND+zmEUH2g7Ji7v4+EUm-PdkFmLtmubxd9-j1hw@mail.gmail.com>
Content-Language: pl
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
In-Reply-To: <CAJq09z76+qiND+zmEUH2g7Ji7v4+EUm-PdkFmLtmubxd9-j1hw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

On 1/2/2027 12:35 AM, Luiz Angelo Daros de Luca wrote:
> Are these really digital-interface-only registers? The vendor SDK names
> them MAC_FORCE (0x12c0 + port covers all ports 0..7). Also, please keep
> the naming consistent between the two pairs (_REG_BASE/_REG vs
> _EN_BASE/_REG_EN).

Agreed. The family D registers are now named MAC_FORCE, with consistent
naming:

  RTL8365MB_D_MAC_FORCE_REG_BASE / RTL8365MB_D_MAC_FORCE_REG()
  RTL8365MB_D_MAC_FORCE_EN_BASE / RTL8365MB_D_MAC_FORCE_REG_EN()

> This is only used inside rtl8365mb_main.c and converted back to static in
> patch 15. Avoid exporting it temporarily in rtl8365mb.h ...

Agreed. The helper is now static __maybe_unused in patch 06/13 and is no
longer declared in rtl8365mb.h. It is referenced by the family D
family_info instance and becomes used when the chip table is added in
patch 13/13.

> u32 val;

Fixed.

> A switch (speed) (and switch (duplex) below) would be cleaner than a
> chain of if/else if.

Fixed. Both speed and duplex selection now use switch statements.

> Use FIELD_GET() with a value mask ...

Fixed. The low speed bits now use
RTL8365MB_D_PORT_SPEED_LSB_MASK together with FIELD_GET(), instead of
masking with the register field mask.

The current v26 test series also includes the other comments addressed in
the previous reviews: rtl8365mb_is_d() was replaced with
rtl8365mb_get_family(), family conditionals use explicit switch
statements, the family C force-mode implementation remains behind the
common wrapper, and the series was consolidated from 15 to 13 patches.

The current test series is available here:

https://github.com/namiltd/rtl8367d/pull/11

All 13 patches apply cleanly to the base tree and pass git diff --check.

Could you please let me know whether this direction looks correct before
I post the series to netdev?

Best regards,
Mieczyslaw
