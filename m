Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336616;
	b=Olsx4DkAO4Os597hJyg/sR9SlyEo1woqL8QbUjGX354PzZMujjjmV8fGuy7PubrYo35S
	 FcNc4+ENmsJlqj6dEHcO8KXoWAzu2DIoiMKe7p/aSTqTYewprlPQiQuuAqgV9scjv0Er3
	 L+Pu6PQNJ0Idzltbcp+FFky1OwpICwFXceUCVFY0kp1AaQMjzb9XlTCbQyT8urSLrhBjK
	 jA66tvXu5PxANI6ZelGSF4oH9FIBwqHVU9SXQCf9Q3e/vj9qjL10YeCsVUaAN3RuzkCr4
	 7M3BaXcIlKKP6NTuIKpPRgFNtLuLBC43uGqNBivIWgklgfBM3NasR8iHsKAPC+e3iaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=mNRExZH9viOYuKCs8PHC1NP3InXd1/2egJItfgpcpmQ=;
	b=lsv3J4NrIy7wNxd2/YdfdGItXDKmGyu7G5YWjiXHbKOkNls7DvLDh8goRzcgXS/cLXYd
	 CWmG2AIPTKbrNCimwx98HArRI7OhqFUOfUudkxZlsygt1sFOn6qExmrWUXeTPZtGW3Y+t
	 C+0K9j/hKcxTH5AKpmJcfaS+nGnlQ+Xrbhy8WgQv2eQLcs+sjo4pLb3tA7jSbLJE/JhNp
	 olllTg95xLD2u5MhiisptqNe2Dmc/62a2QrCFL1AqiD1Xl6sITXiGI78puryRaBKJrMLt
	 h0H4g4xCYovVolC0O5kkmaJWLPgOHIscExBNzgFA80CKxagYKFmCxVsRG5SVlWEc4Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=X3B+asiJ;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E71606A32F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 12:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99E71606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=X3B+asiJ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso358312f8f.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 04:10:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797336614; x=1797941414; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mNRExZH9viOYuKCs8PHC1NP3InXd1/2egJItfgpcpmQ=;
        b=X3B+asiJLW25zdn7/DcB8vitxiPbIxyHp/Qo8eHBlxj3MFfG24WUc7OEu9qOW17mQT
         NyckVVhZHK/9QfAXR7avUoKh9rWV8O8kKpZvE8FlPc7Nsql8TnvPa5H9QdmfybXEOyzS
         kzF1WKt6cxTeAp9xQxMKWR++9FRVnotoPQbEQEDA86fH7XgwhD7jIXojno2XDZMLwF/s
         htqLYds7swmYXr708kkrm+TLz50UWImiMdv+WvuWXaAult4UuxW/WKy0vvTUqeG9DZ4v
         hSj1O1bjVtTWsU8ICJr+vkH3MOjX/cJ5Pe0qoDhYxGybpohu1YSTcYt2lj5A8RjugVHI
         imcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336614; x=1797941414;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mNRExZH9viOYuKCs8PHC1NP3InXd1/2egJItfgpcpmQ=;
        b=x/Nr1LpSz/8JZa9khb/VthU1djoEmv4jYJT8n8D9C18RZF8AlY76eUmnq6pj+RqYxa
         nhIZ6lmQbfEojZAnnU2FBqSqdC+FQPde98E4z0Eurs/0CXQNgGyzT+B71SizrB8lINXd
         GgDM14zRrxd0IRucO3cCAoxY6f6xcwq2FLEOMJzzye7ZdXJJ54Wxql7vWdodqyo4IyqE
         +dtsj0+nmXAjKhr6aJUUn2iyo3iVxBJlJXr/OHl6NFLbMwE17lruuWHgbqdONGYV22x0
         gdo2XNGiyu/woi94ct0hrA1kZyggBnjFPBCu9HUhpyXR+5Ou25bFn+o5u9cfY4Es5n4x
         gLrw==
X-Forwarded-Encrypted: i=1; AL+hErEwWtyNlEuVfZD3VuzDoaP7C/nDumbtTfFuRUsiDJ0BnWn5dl+P2lX9o9aFprfXqe+m8gOgSLE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/ue7OPs2nq064rnHK7gliib6S3tZaA836U+rUJuafhfT8iaJ7
	lyXiPJQ20fddBVxqsnUuLXByJbiX94spVyUDgb97A8zHNdV9kXEfhDuJMCfwbi7pTw==
X-Gm-Gg: AZFdTZdj4Ks79j5q7P84fWXwsmrN1OQEBJZwLcgwwNAD4XqeEvPnzTvPqSfMOJZiIzM
	qaS7ZlWZ9OjaeSJLKJbXdObZBDcTxK2a/afE4W2zbZ/CYisA6hoq8AKwBf37VdJABfeflLIGfqr
	TqQXqeyb923dyyEW61TWUvCgSqLm9WxKo2Hzaphemr9yh4xTENSewpkSYaZk6ryHI2znxdwgxeS
	w30RIxhBajGg/SMZCQmMNNsTpI6dgy6i37z3f0mLZL+E79oDce5Fs9ynfQkDZFauPmQW26SrdNH
	CGV9ZbYbzFBznynopTVzpqlErepdxj67BojGiB8BuRQrdSv1GuUunrofIjkDhZEkJxtfTHD8ihA
	roKA63PslFirD6qAhSeIaF+d+dXvg12ROqu2yVuegIIYEOME31uKBFZxlo8gGqYDp48Op8GATOc
	1VLXIl8RjT3vUTwDUrjEr6sW/JTYUGoRtH5ZbuUQyxUq5V+MVmJFSBqR8mjAI0fqEsKAK2AyOiH
	+Suvoxx873aJ8W5F3e9uFGXe1MHgNy3+mtxG11c98gwczgnc1C3tdcoBl0gVLqC6chncUdiFT7Z
	c2zgN0ivIpsT/+SXAeYNHUUIOH2Ez55XP7M=
X-Received: by 2002:a05:6000:983:b0:4a4:4229:c3a2 with SMTP id ffacd0b85a97d-4e924c51b2amr3746645f8f.11.1797336613620;
        Tue, 15 Dec 2026 04:10:13 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9636ce9cbsm3041792f8f.11.2026.12.15.04.10.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:10:13 -0800 (PST)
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
Date: Tue, 15 Dec 2026 13:10:11 +0100
Message-Id: <DNLANKE7UPIW.3CXCY57L3WKG4@9elements.com>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
 <marcello.bauer@9elements.com>, <linux@armlinux.org.uk>,
 <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v2 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261210-umac-v2-3-a046cb62323c@9elements.com>
 <179729471997.3136.2198034614285024440@kernel.org>
In-Reply-To: <179729471997.3136.2198034614285024440@kernel.org>

On Tue Dec 15, 2026 at 1:31 AM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential issu=
e(s) to consider.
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
> - [Medium] The binding sets up a dependency between the two UMACs but
>   never documents it, and the schema cannot describe every board that=E2=
=80=A6
>
> --
>
> dt-bindings: net: add HPE GXP UMAC Ethernet controller
>
> This adds a YAML binding for the HPE GXP UMAC Ethernet controller and its
> MDIO bus, which is the BMC NIC in HPE ProLiant Gen10 and Gen11 servers. O=
ne
> UMAC uses an external SGMII PHY through an internal SGMII PCS. The other
> UMAC uses NC-SI.
>
>> diff --git a/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml b/D=
ocumentation/devicetree/bindings/net/hpe,gxp-umac.yaml
>> new file mode 100644
>> index 0000000000000..9cde099faaea9
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
>> @@ -0,0 +1,156 @@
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
> [ ... ]
>
>> +  resets:
>> +    maxItems: 1
>> +    description:
>> +      Reset line of the UMAC block. The line also includes UMAC's MDIO =
controller.
>
> [Severity: Medium]
> Can this schema describe every board that the PCS layout in the example
> implies?
>
> In the example, the PHY-attached UMAC points at a PCS on the NC-SI UMAC's
> MDIO bus:
>
>     ethernet@c0004000 {
>         resets =3D <&gxp_rst 2>;
>         pcs-handle =3D <&int_pcs0>;
>         ...
>     ethernet@c0005000 {
>         resets =3D <&gxp_rst 7>;
>         use-ncsi;
>         mdio {
>             int_pcs0: ethernet-pcs@0 {
>
> The then branch sets pcs-handle: false, so the second UMAC never uses tha=
t
> PCS itself. It hosts the PCS MDIO bus for the first UMAC.
>
> The if/else only allows two shapes. A UMAC either has use-ncsi, or it has
> phy-mode, phy-handle and pcs-handle. How would a board without NC-SI wiri=
ng
> describe the second UMAC?

Hypothetical question, there are no boards that use GXP SoCs with PHY
UMAC only.

>
> The use-ncsi description says the property must not be set in that case.
> So the node would have to be disabled, or it would need placeholder
> phy-handle and pcs-handle values.
>
> If the node is disabled, its MDIO bus is never registered. Then
> umac_setup_phy() in the driver added later in this series ("net: ethernet=
:
> add HPE GXP UMAC driver") would defer forever on the first UMAC:
>
> 	umac->pcs_phy =3D of_mdio_find_device(pcs_np);
> 	of_node_put(pcs_np);
> 	if (!umac->pcs_phy)
> 		return -EPROBE_DEFER;
>
> Could the binding allow a UMAC that only hosts the MDIO bus, or describe
> the PCS in some other way?
>
> On resets, the description says the reset line also covers the MDIO
> controller. If so, the first UMAC's PCS access depends on gxp_rst 7. With
> maxItems: 1, the first UMAC has no way to reference that line.
>
> The driver asserts that line for 10-20ms in umac_drop_tx(). It is called
> from the NC-SI UMAC's open-failure, stop and TX-timeout paths:
>
> 	mutex_lock(&umac->reset_lock);
> 	ret =3D reset_control_assert(umac->rst);
> 	if (!ret) {
> 		usleep_range(10000, 20000);
> 		ret =3D reset_control_deassert(umac->rst);
> 	}
> 	mutex_unlock(&umac->reset_lock);
>
> So "ip link set <ncsi-if> down" would reset the MDIO controller that the
> other netdev uses to reach its PCS. Should the binding document this rese=
t
> coupling? It also doesn't say whether this reset clears the PCS registers=
.
>
> The ethernet-pcs pattern is also accepted under either UMAC's mdio node, =
so
> a DT that puts the PCS under the wrong bus still passes validation. Which
> bus actually reaches the PCS blocks? And how do PCS addresses 0 and 1 map
> to the UMAC instances? Nothing in the example references ethernet-pcs@1.
>
> The commit message only says:
>
>     The UMAC reaches an external SGMII PHY through an internal SGMII PCS,
>     accessed through a Clause 22 register on a UMAC MDIO bus.
>
> Could it say that this bus belongs to the other controller, and that the
> two controllers' resets are coupled?

It follows from what I wrote in the cover letter. I can mention it explicit=
ly
in the commit message though.

>
> The binding file is not changed by any later patch in the series.

