Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928015;
	b=04jBW4s2duA389RYulrN6WxbkC372Br1MwvPs1ocrD1nQqy0HHHm+C5sAzXuHqFHPxSl
	 t1gu0i9OOvQHrddxLbxt7Gki7dvBDtl3le780SStfST4Ncp38C1VzArlXlHERSlLKIT+4
	 yzLaA5TmNpEcO73HAj/UBx9wiVsU4PdqpwBHPDp5FZShviaFrhEpo0lI/GvMkZx65hc3Y
	 viK753WAP+swS404wroZ9oeyXmr/GG0DSqu08T9sO7dEDk2bITg4KNwkpahmcH03ySBFb
	 woi5Ug8gnrIRfet81V60YumLSrulewzbSZnQ7R8QCim5LoIMrqFz1V+MZZQZZy/rIPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=oXkrzDSFQTf1S6ifFt5LrJRPzPVR8kE3ukIs4jvwPG4=;
	b=QgJ9iPGmiZXFPBXjQi1kZG/YnqPN9j3hqnOVYNwb38vfF7zMhVOZSYOgaWq09qWGj2k+
	 DXkm9ggXu1OCz7KSONL8MIU07H8mmxdGfpWvzvZ9hGNVjU3yWn9IjT+vWfvyItUqxM+CO
	 ZE/TgR5355ZTPbQR1xIOsKr4wcr7ZDQJ83u+w1leWpgG48t0Sj8RMn8mwCRntb+/0bCrp
	 D8UHZjjBZKp6Pj1jZEHS9G/oXAiTsvud6sb3aCZPILoXnt+5u6XwTotueb4/COo64khYQ
	 1nJuyzgrLMHS2MuO0gJOZ4pBNWNY7J2W9n+1nhAydt1q+8z7aDW6gO1iHaSmIuGmdlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eddnmR6H;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA5BB606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA5BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eddnmR6H
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921de759a01so2447416d6.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796928014; x=1797532814; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oXkrzDSFQTf1S6ifFt5LrJRPzPVR8kE3ukIs4jvwPG4=;
        b=eddnmR6Hov0wQIsMeOyLU+6dFwXvPgQA19FnkVuBsuO+xVeFN9ineH6H5iFpOdxyqm
         ZYOUG0oLa1LuaJ5q9XW0qjuBcewnxJhTBFSY5dctLcvGPXSXXKvu0tS0RomRbr7qjcOf
         LTebgRTVd50kUu6uvkE4wE8QHHJkrlM0I2Km2htzhaKjfFcPzdulJu6L6yCpTbcicsFR
         kmgvFOmZ2020zOtvV8sKKnPimOgf8lEBxgOrexjABgsc0uPnZcSy9ci2DgkC0q4xXs+f
         ZaI62/cs+1vxccr1LlJk9uzJZpsTn5BltShgqzevA1/7gRoY8WLv5A1JBrXcUBk+3ISR
         wBPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928014; x=1797532814;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oXkrzDSFQTf1S6ifFt5LrJRPzPVR8kE3ukIs4jvwPG4=;
        b=qUL6nbo7eHPe5KKSSQvioik7Krw5cO8Iog7MYVmg+gSpm305FDmm4J5ezj2m9nus44
         OB8yC8XmfasXC0sHlvFcHvwEFQdYYYFqxABxmVKqGZI0ryYTr+LqRgh1bD3QR2FsDudu
         jl59XWmoo1YKyU5sw3b5+uGyG4v/EWex53ZTqAuXc3GlxSOFe8StINNG04d9uEhXyRTt
         cqQB7AG99TQbpazZq2CaVcfKaUS8/4dH1CYXtQ/PKTDpxW+amxEK/Q3tbOsseFa5RoT9
         SMgTboGFvt0SDLWdHsFdYh9qNslf0GcBE4cmnK93ujOq9w7Qaqn7PQ1pgjdpN7033b0h
         oeVw==
X-Forwarded-Encrypted: i=1; AL+hErEP2v2WATq3FOwQIMryCX2WZIt6K9Yzsoho86uzSQOuftK3oahe1l7/M+kqJzmWsgWJBSuOHF8=@vger.kernel.org
X-Gm-Message-State: AB4q+uENL3colZtJDriDMIiaHIvRkeB8MZk1hJNM0M4p9MxyYQR+YZN2
	SlGY91POzu0K1hLAiE1rYG2l3f/JPY89steLz+EZrGirbovxoxWw84YdddJalSRe04JrHehG4U5
	KMUdeIoJz+w==
X-Received: from qvoi3.prod.google.com ([2002:a0c:f943:0:b0:921:f124:1b49])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:2623:b0:923:e1fb:9557
 with SMTP id 6a1803df08f44-923e1fbb2a3mr11101436d6.40.1796928013608; Thu, 10
 Dec 2026 10:40:13 -0800 (PST)
Date: Thu, 10 Dec 2026 13:40:12 -0500
In-Reply-To: <CA+V-a8sNjJoROvDEaoQDuWZEiig6uJFYJ25ppz1KrGMFhJTH8w@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <willemb.17b39b0157e48@google.com> <CA+V-a8sNjJoROvDEaoQDuWZEiig6uJFYJ25ppz1KrGMFhJTH8w@mail.gmail.com>
Message-ID: <willemb.21ccac13286a6@google.com>
Subject: Re: [PATCH net-next v6 00/15] Add ETHSW support for Renesas RZ/T2H
 and RZ/N2H SoCs
From: Willem de Bruijn <willemb@google.com>
To: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>, Willem de Bruijn <willemb@google.com>
Cc: "=?UTF-8?B?Q2zDqW1lbnQgTMOpZ2Vy?=" <clement.leger@linux.dev>, Andrew Lunn <andrew@lunn.ch>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Simon Horman <horms@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	linux-renesas-soc@vger.kernel.org, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, Prabhakar <prabhakar.csengg+renesas@gmail.com>, 
	Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Lad, Prabhakar wrote:
> Hi Willem,
>=20
> On Thu, Dec 10, 2026 at 2:09=E2=80=AFAM Willem de Bruijn <willemb@google.=
com> wrote:
> >
> > Prabhakar wrote:
> > > From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> > >
> > > Hi all,
> > >
> > > The RZ/T2H and RZ/N2H SoCs integrate an Ethernet switch derived from =
the
> > > RZ/N1 A5PSW, but with a different port topology, additional clock and
> > > reset resources, and different tag control-data semantics.
> > >
> > > This series extends the existing A5PSW DSA driver to support the ETHS=
W
> > > variant while preserving RZ/N1 behavior. It adds a distinct DSA tag
> > > protocol for ETHSW, selects switch topology and tag protocol through
> > > SoC match data, handles the ETHSW clock and reset resources, and appl=
ies
> > > a management-port frame-length workaround for an ETHSW hardware issue=
.
> > > The binding and Kconfig entries are updated to describe and enable th=
e
> > > new variants.
> > >
> > > v5->v6:
> > > - Dropped the fixes patches which were part of v5 as they were posted
> > >   separately (and now are merged)
> > > - Patch #2 is newely added to fix module alias.
> > > - In patch #3
> > >   - Squashed the kconfig changes into this patch
> > >   - Updated commit message to reflect the Kconfig changes
> > > - In patch #4
> > >   - Updated the comment to clarify the SWCTRL port speed selection
> > >     mechanism
> > > -In patch #6
> > >   - Added reviewed-by tag
> > > - In patch #11
> > >   - Squashed patch #15 and #16 from v5 to limit the number of patches
> > >   - Updated the commit message
> > >   - Added reviewed-by tag
> > > - In patch #13
> > >   - Squashed patches #18, #19 and #20 from v5 to limit the number
> > >     of patches
> > >   - Updated the commit message
> > >   - Dropped reviewed-by tag as patches were squashed and patch #20 wa=
sn't
> > >     reviewed
> > > - In patch #14
> > >   - Added comment about TX_ENA being kept set on RZ/T2H
> > >     of patches
> > >   - In a5psw_setup, explicitly set TX_ENA while disabling RX_ENA
> > > - In patch #15
> > >   - Squashed patches #21 and #24 to limit the number of patches in
> > >     the series
> > >   - Updated commit message
> > >
> > > v4->v5: https://lore.kernel.org/all/20261120002549.1908299-1-prabhaka=
r.mahadev-lad.rj@bp.renesas.com/
> > > - Rebased on next so DSA_TAG_PROTO_RZT2H_ETHSW_VALUE is updated
> > > - patch #4. #8, #9, #10, #11, #18, #19, #20, #21 and #22 are new
> > > - Added RB tag from Rob for patch #5
> > > - Updated patch #6
> > >   - Replaced the patternProperties expression
> > >   - Added maximum constraint for reg values
> > >   - Updated commit subject and description
> > > - Updated patch #7
> > >   - Rebased the patch due to previous changes in the binding
> > >   - Replaced the patternProperties expression for ethernet-ports
> > >   - Set the maximum constraint for reg values on ethernet-ports
> > >   - Restored the RB tag from Rob
> > > - Updated rzt2h_of_data to match the RZ/T2H hardware configuration
> > >
> > > v3->v4: https://lore.kernel.org/all/20261104182105.1102555-1-prabhaka=
r.mahadev-lad.rj@bp.renesas.com/
> > > - Added new patch to DT binding to restrict to use only ethernet port=
s
> > > - Added restriction to validate the reg property in ethernet ports
> > > - Restricted the reg property for ethernet-ports to maximum 3 for RZ/=
T2H
> > > - Added RB tag from Rob for the DT binding changes
> > > - Added return value check for of_device_get_match_data()
> > >
> > > v2->v3: https://lore.kernel.org/all/20261014131906.990077-1-prabhakar=
.mahadev-lad.rj@bp.renesas.com/
> > > - Added new patch to restrict ports beyond port@4
> > > - Added a restriction to disallow port@4 on T2H SoC
> > > - Updated commit message for patch #5
> > > - Fixed typo in commit message: swicth -> switch
> > > - Marked of_data as const pointer to avoid build warning
> > >
> > > v1->v2: https://lore.kernel.org/all/20261001154326.754314-1-prabhakar=
.mahadev-lad.rj@bp.renesas.com/
> > > - Added RB tag
> > > - Fixed review comments from Vladimir.
> > > - Added info about the IP issue and the workaround
> > >
> > > v1: https://lore.kernel.org/all/20251121113553.2955854-1-prabhakar.ma=
hadev-lad.rj@bp.renesas.com/
> > >
> > > Cheers,
> > > Prabhakar
> >
> > This fails to apply cleanly against current net-next in
> > include/net/dsa.h:63.
> >
> > Please rebase onto latest net-next
> > and repost as v7 (preserving the existing Reviewed-by tags and includin=
g
> > testing details per the netdev-bot+sinfo query).
> >
> I checked against the current public net-next tip (9bdf19a2c247,
> "Merge branch 'seg6-add-end-x-psp-flavor-support-and-selftests'"), and
> the v6 series currently applies cleanly there without conflicts in
> include/net/dsa.h.
>=20
> Please let me know if I'm missing something.

Good point. The conflict reported on patchwork was with other patches
in the queue. Which may or may not be obsolete. I changed state back
to New and will take a look.
