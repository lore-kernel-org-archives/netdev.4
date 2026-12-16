Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433495;
	b=ECLb7A76ARNbbzVhohn8tqoI85QNk1XoQHLrjYGX/WRBOvhOUekr3/JPoJil316M/KO8
	 j3aLDDlp0gzyWyT0rXL4UtxzG6cMJjGjVm14bHfKUOIiy9Vgm94Wvz8G15T9Lm6SOxpVL
	 vpGQQpR4k32kZAZO0qwHJocKCFFUpd3ceNxO+U4MVg4I6ge3lcrAxb/F43ItcvHQRm5GV
	 F7rJOQ7WbhQ7R3daj0cxemJHOX2tRb5stG7gSWQuaTvfTqSqvLsYyIH5O2y320JZg6FzB
	 KSG/8iQAGPpn8e3TU55sWw0TJLrH9FWNnSbVFuTntRpQPkzG7liSbwPhz07wUgwCq8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=FLEhzGhD3+5oZ9JyoDiOeqbpjUZTbVoQrmVmtRojHFk=;
	b=5UkzXKOcvEu8wJ7muC5eHhIuwdTXdlZ/kPhgqSX6ZU0ZbKdsPf8QBdUyaDdiklSzjD5q
	 gnE45da/qmSoZbMv28WSkf26uDeFS7GBGixQETgjxn4SuUXnqcra23TX7+rWy6O2t/7yq
	 PrhjFZKpFVVp6Ba8f134z6svUfyvmq+X7erC4JUzTaXeal2leWAztTPft+YnA6zgp8Z5L
	 tyBBD0tBwZkhSFZSYCr6ky/Gk7VtFHtOuKzJZHvnA1VwXqWPqS6s5RHBxl0gEAtob+qn/
	 b7tKs+JD8Hzx/K139vFikG9AzTAMPXMVOzpxuByRkDG2WO1XNjSXCitmpkbc8J/pfUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="TTcTu+/b";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F33606A324
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F33606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=TTcTu+/b
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso89789f8f.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:04:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797433492; x=1798038292; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FLEhzGhD3+5oZ9JyoDiOeqbpjUZTbVoQrmVmtRojHFk=;
        b=TTcTu+/b0nhyvImLIN7FXcIXMgx6yGI8KY9GhtfgJxYpdCW2kdpY/A9GNnkkUKx2mo
         aSRIzbvxLrq5+xJTjUMeMY7E3BCyJtxPHB+IiRkGAC783otpAt9bje7oIlk/lSK/PQYb
         ok9QfduzVCxTWOxXKLT4c4AUcnBS3aj8fbdWyTrEGQggT647vZ6Mq+GLmrtIvA16mc3P
         SSJmpbn1/KxNhaYZl2xr7nWB/4/IDC5YFz6kmMCwQEIYGNz1WwtVHwGL6kN/GI7DoeF3
         LtWyRSR2kwwOCzWEMZpHAgQvXt/10ra04DDhMgfv+GduFmyj9x8QGN/AX9xAQSX5hEub
         7ufQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433492; x=1798038292;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FLEhzGhD3+5oZ9JyoDiOeqbpjUZTbVoQrmVmtRojHFk=;
        b=TJfLcEKDIpQ47bAoBSkYCKe2IFy9PxnlvLn7VWJ7zhXUNZToTH0ZxWxaHQEqxgH7d0
         CSSUt3OgBz+f+6yqzLEqb0Dw/p3OfUYMkjOlPjGTBYlu0Hcsls8MEsDAuz1pDmZQRtRK
         Pa6F9hW3OzhnstjAgi3GgAflCv4/hnUWbXjtJiE1QqEEw398viwJU+lGlUhd7Xqse975
         1axWAPLxeE6KAVAZtjozMvjCZim0EK8d11nH0yKDAfjVIZU+C5Fj0Yj/9imP7oRB/wMf
         RkG6Noc9nVHEayaV3vaXHXoBNmLh+XCXoiiaAGa8+JzgUE0+h2UZp7UK9+lZu4EljOST
         U0Mg==
X-Forwarded-Encrypted: i=1; AL+hErFR5nSe5EBAS0Nd2BYolk+HE5CqnEnr1WANT8gH+StuekHqrxydnRP48PhzTCumDUG9scSeWKc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGR8GELM9DvYAGB8gVomv0odqe4xu4cFOytTVBoNxtcaSH268Vt
	WYm+On7CbTH2Y3gF8ri97TgseA86EP2p9EhttnCZXmpv4qrwVoaJiKcJPbpdryfsSg==
X-Gm-Gg: AZFdTZdGC8SCzxgNOIJxHnAUKHKk24GkQ1xyM+cyPd88OOjJfVMCuP+YBJ13vScpUee
	WF5nvHPjD/MZSN+vcQs/VxyBgfT7z1fSTNNkoCgM0bPfLb+MmWO/9hJv/Mt9o5MfpHe6hoApZbg
	XQY9rlp4DkavSdKbYatWNN1rqnqJ3W+RZMtvweH8qzbgOQfl7xo7C3pFjA0as65w3OVMJFy6Sg+
	enz6RmaqN2DMLrkEA8TFgrhNFIdMnPDp/RxobvhYOzKWpH5MIV8yMe4C4yyIRIoB75U2LGoMDr3
	7aMBsMtiBHif4NqY96Ly2td/ZijJrQCzdcN5Jre1wIe3U4+bV7oC0WgojWSJcwPoxt6zw668akK
	y/FWLAjV3u9Bes1/ZYT8jDUPgDkk69nH/st4s0UHSleMSl1ij9nbmE7J8w74hcY2vWSrCEKIfaZ
	KY3tk33YkdGKUNJYehj1yZ27tAOMro3Xo5b6/LFz6m7zjDHxRZ4nHREvBn345bvJY7I8Ox9p7/r
	nHM/TCKqwk7Q7sCpHjuJOak/lOmLsxJ9OR1GNuTLLbz3StXwfUDsVlkKIxyEcDPpYmP8loQOXCW
	ZjZd/0HtTFvEm3Jrip3Gu+rM/HpQkBk4SyArhr+7abQfHdG/YlNlSFfqUo9eRYTGnXimqFd2wGT
	/vw==
X-Received: by 2002:a05:6000:4a1a:b0:4e3:212b:2031 with SMTP id ffacd0b85a97d-4eb83cae112mr601698f8f.10.1797433492146;
        Wed, 16 Dec 2026 07:04:52 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6f9bsm5950153f8f.54.2026.12.16.07.04.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:04:51 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 16:04:49 +0100
Message-Id: <DNM8ZTWZXPD7.2C7XZ731TKN6Y@9elements.com>
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
 <marcello.bauer@9elements.com>, <linux@armlinux.org.uk>,
 <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-3-8197af91cffb@9elements.com>
 <179743125681.3136.18174532911063210337@kernel.org>
In-Reply-To: <179743125681.3136.18174532911063210337@kernel.org>

On Wed Dec 16, 2026 at 3:27 PM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The binding in Documentation/devicetree/bindings/net/hpe,gxp-
>   umac.yaml has no valid way to describe the UMAC that hosts the shared=
=E2=80=A6
>
> --
>
> dt-bindings: net: add HPE GXP UMAC Ethernet controller
>
> This adds a YAML binding for the HPE GXP UMAC Ethernet controller and its
> MDIO bus. One UMAC connects to an external SGMII PHY through an internal
> SGMII PCS, and that PCS sits on the NC-SI UMAC's MDIO bus.
>
>> diff --git a/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml b/D=
ocumentation/devicetree/bindings/net/hpe,gxp-umac.yaml
>> new file mode 100644
>> index 0000000000000..9cde099faaea9
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
>
> [ ... ]
>
>> +allOf:
>> +  - $ref: ethernet-controller.yaml#
>> +  - if:
>> +      required:
>> +        - use-ncsi
>> +    then:
>> +      properties:
>> +        phy-mode: false
>> +        phy-handle: false
>> +        pcs-handle: false
>> +    else:
>> +      required:
>> +        - phy-mode
>> +        - phy-handle
>> +        - pcs-handle
>
> [Severity: Medium]
> How should a board describe the UMAC that hosts the PCS MDIO bus if
> that UMAC is used for neither NC-SI nor an SGMII PHY?
>
> This block allows only two forms for a UMAC node. Either use-ncsi is
> set, or phy-mode, phy-handle and pcs-handle are all present.
>
> The use-ncsi description says the property "implies that the physical
> connection is present and should be used". The top-level description
> says the PHY/NC-SI split is only "typically" the case. So boards
> without the NC-SI connection seem to be expected.
>
> On such a board, the second UMAC can't truthfully set use-ncsi. It also
> has no PHY to point phy-handle at. The only schema-valid choice left is
> to disable the node.
>
> If that node is disabled, umac_probe() never runs for it, so
> devm_of_mdiobus_register() never registers its MDIO bus. The
> dedicated-PHY UMAC, using the driver added later in this series, would
> then hit this path:
>
> drivers/net/ethernet/hpe/gxp_umac.c:umac_setup_phy() {
>     ...
> 	umac->pcs_phy =3D of_mdio_find_device(pcs_np);
> 	of_node_put(pcs_np);
> 	if (!umac->pcs_phy)
> 		return -EPROBE_DEFER;
>     ...
> }
>
> It would defer probe forever, and dt_binding_check would still accept
> the DT.
>
> I couldn't find an in-tree GXP DTS with UMAC nodes, so I couldn't
> confirm that a board like this exists.

There exists no such board.

>
> Could the binding allow a configuration where the node only hosts the
> PCS/MDIO bus? One option is to relax the else branch when the node has
> no PHY. Another is to model the MDIO/PCS block as a separate node.

Modeling MDIO as a separate block would be worse IMHO, since UMAC block
and the MDIO share the reset line.

>
> The binding text also doesn't say that one MAC's PCS can live on the
> other MAC's MDIO bus. It doesn't say which ethernet-pcs@N address
> belongs to which MAC either.
>
> In the example, ethernet@c0004000 uses pcs-handle =3D <&int_pcs0>, which
> is ethernet@c0005000/mdio/ethernet-pcs@0. Nothing references
> ethernet-pcs@1.
>
> Right now this relationship is only described in the commit message.
> Could it be documented in the binding itself?

Sure.=20

>
> [ ... ]
