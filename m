Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796897155;
	b=PxWfW4kHS1/lTtEuiWk8ZnCY/8yMwYtlVMng1iqmTMQY2CdnKO1WAbF1F8/lzrIpc4Ub
	 RSXa3sFRRcQXsFOM8Pc+vSvx5OZb0pr0CHwCiL7KTDG0pGb2oQ0xaRdHUkE1BXPCK6Hz0
	 Rg9HJ1nJq/S/ZCOClZC3j05twRZ0+EW2E590jobqJa5/JdDjl1RqqsMUPwAqOgz/LRzyk
	 /nPHrNBWTmilNBedqsx+WGoYA/WCtv4Z71HVdOP6WsXGug7kXTJSINXs7tO/+7PsuzqWj
	 l1OK6oPHPAM3g8QwnytjcTGt7I4Y0xAkEEGZYXPbmWh5qfQqLG25GVkqCFjJMmE4psg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SeYN0SDVSRojonJZCH/1HQJTB28T8DlGpzoewiS4A0c=;
	b=439IHZdjxoKc87MWA76GOCP1hBzQSZ34q2procUWMcO5IlKZdKxeceH0R6S/+Y/Vzz8e
	 1NgXIDIBHJ/qQQp2MYAtYeQPSpUAvE63FHSz7+6SKqWpmXm9v8MYn+C4G+MZ4n/Ym/Qgt
	 1rR+7TI6dRh1x9oxY+Xb+vIgx8k3P/NkbuqlKdpVHx5+F+Ey9GVNudRGxAOlLbWj+t3Fp
	 bLfwC2BVJhrG59rqB3iJMP+XwnChT/cAZs2HF89GUF7bfSk1/B4mBpa1xSN/B2GuEyn0F
	 aL4WOgmw3JAEVk779p1hJq+vim4ckJTFpcpslU/+3j0CR8bnaIb4ShxN7WMF51+cXiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7QIOw9t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0367606A6AA
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0367606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7QIOw9t
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a9be758734so1553038f8f.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:05:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796897153; cv=none;
        d=google.com; s=arc-20260327;
        b=fuRBPxZE8KjkDd356LcwMshLfb6XbM84BsqMoFWA2pdfV+xS2zibys2YgBdzClfBcm
         sMVWCm8uP+ahTLu0vTv+idSmrvHik/xsyjSYeVW4g3G1ZbYkTMcZF7P4QAfecIueHA3c
         Wl7BFJmk6JnDzJ8j1dCNk6O40d537ZqtpZXz6v72r2w/S+ZW8Xz7ZUxVBjTKUGNGxKnk
         GV32V7jNAxcjtvZyF+ERlLa/QPwJmMGG25dXCx46UDvrBu/N/qhxBjUIty/JhMVLTb/B
         vnZ6pSY/bsy6CSGAVlh3kzapUzd7Ixk0Twyhuxy5S8TERCgaN3RTwFr5nUFYDdEn3HhI
         VNhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SeYN0SDVSRojonJZCH/1HQJTB28T8DlGpzoewiS4A0c=;
        fh=X9BU3SsLoq0ctDDgX3jHxzuY8BDD+n5LySf551wb8GE=;
        b=V6Qrmg4k3UcSsvLdG8R0+D8zAbYkigPo0B5sAewpajgA6H93P5+4rbkFo7lUNjNNm7
         qnaouL9tBpDWS0NDtN89/tyf72BdboC22r1vlGEobkfGCUx+4QjB0RrPe/o0P4jO7+Pz
         lWdm2JwPkAxYtA9Kr74NqrvXof62mAAebmw0TZU/908pa4oV/DFHlc2fq+3x/QM/R6sT
         1R/SbfuTErzJHuE1gvS9IYyMQcmp4bJL26tlNmgAxH3Dzh6NIkA05361QsbvaFGlIC28
         ZDTRrTz/kjcGLv5E2Uf4SN/J1Ce1PSqdV5EoER/TzqJmtU9axyU9/BTJTxfLd/XxPkYA
         VYgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897153; x=1797501953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SeYN0SDVSRojonJZCH/1HQJTB28T8DlGpzoewiS4A0c=;
        b=G7QIOw9tALmKNMuKJHxt9OQ3b+GOdkH52ASHHF0m9iEmq+hXzfWkj1gdY68ImukpqU
         da7TA9/h5TARa5tAv/gzVhDxbhN0cS4icn8kq1KIPZ6CUxy9OKHshNl33LIsov7ERNr7
         aJwm+2uu0BU3dtaXvMTGzV7JDU/Afdkc6VigNRtKpksqyVqUm8i7o3nfKCj1BvZjL41w
         sB+zh6MdlUb8lhnxAQ4rCO6b/RnlSrpGHJBVKCwd/9SGK3ZZkiJEWQ7zWDap1q5NpXRr
         B4j1DGkL8cMI7b68fNab6oCO+wHTOtvfyekHxC4x9X1sxtvNGSSVhFM05TzrgForAZ5z
         4d4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897153; x=1797501953;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SeYN0SDVSRojonJZCH/1HQJTB28T8DlGpzoewiS4A0c=;
        b=xkoY5MlnVdioGAwUklmtG3jW4CIA/KWcaDBMrGnM7cMxU66My5BHSAaU4X3Czptqvl
         JipWPmDOZpY8XzkQPz41KOatl0oh0ARr88J52JS7Z/GTkGe8do4jrsSkMiQBXrkFjoh7
         +tLPbCJOXU/YwRwpT6G5PfKWf5GlMrODypCHTGC/gjKOtvw5JblunEkZnye/CWQDPC3P
         cVI9FcNXmZ4wZj3O8BYWlAFs3zo14d+ay3J+2x8uGrBQ1wsfUOM9Odi4zsrPn7D+R6ZR
         B7sxCcfJQJtFVtTm9lV5tVzLylCCJx3dh4JvSgwoF554rYsvubutccU/0QCUMNnI6d3K
         59bg==
X-Forwarded-Encrypted: i=1; AL+hErGHGffwLprwx2ne83vQHXpJDgBtopKTHAcYFybUHJgKKZ6Mk8EaTYMYqQ8a0zEf7MIzdtTM8e0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4a1X5dRIEosrtzObqV8cAEYxtVZayDBA6pLtda8G/VgzmxZot
	nUBjhFvKzwaSF8q+aosUjrqjxZ+nOIlUY/Y9nNteJjO5qelH0tAkjrlB6WIDxjGMHM5f3RRP0qI
	+5dlBX3ULCZj8TemPfM+q6+4jnOlnceg=
X-Gm-Gg: AZFdTZd1d5E5/aTsd18+xSRW+aqUHfuGB3u6dKEmWsZN7hGs6ucLF39N4VWyHWwnuCS
	a0J2jnAZJqCcYmuTG6nNb7fgpd3ZPVfLWnsI8P8b+ffVhEJiTpF3hMNQdSpiioMV9EWBb5Q5Wd5
	gHO05SM1UkgVNw6J5gg+gXWk73wVllmNimva1NwPkBQIvaDZhi+X+1mTgx6PttwueoaNHn0HNqh
	EuY3qhRFSN1jwyvvsxgvET2z6ZaRRveIvbukcn/gQ4TSK+t4sGqtgKEw5asDmT1OyveqJjElpWL
	LFDFPVfob0/OjsHJb2ZTOLqwIuwR4F+81yYsfBoORcG5kdpwDl2DFjYKAnXA6tBFJVtwnoDDRNt
	QlbtDo0H8SQcQ2CU1sA048uX6bFmtBQauM0xDTGpFGZ2oGm/66GG//18aYaIRE77qLW8uW9oSsQ
	81sqZiuNDSbAqbu68xKCJ6LlLfaknPOdimyaMrIE8dCirX+xdT9es6YJOUPLyIvRGeEqCBqMAjN
	WiZQ7VHy+LWLpehPIVp
X-Received: by 2002:a05:6000:1789:b0:4a4:39bb:970d with SMTP id
 ffacd0b85a97d-4e040bf6df5mr9322200f8f.2.1796897152824; Thu, 10 Dec 2026
 02:05:52 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com> <willemb.17b39b0157e48@google.com>
In-Reply-To: <willemb.17b39b0157e48@google.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Thu, 10 Dec 2026 10:05:26 +0000
X-Gm-Features: Aa3M54pQRQtxKX1dm7F85TYiyZU8RAFtkHuFBAB8sNJUzK-Hq6OyuEhvEeQAOKg
Message-ID: <CA+V-a8sNjJoROvDEaoQDuWZEiig6uJFYJ25ppz1KrGMFhJTH8w@mail.gmail.com>
Subject: Re: [PATCH net-next v6 00/15] Add ETHSW support for Renesas RZ/T2H
 and RZ/N2H SoCs
To: Willem de Bruijn <willemb@google.com>
Cc: =?UTF-8?B?Q2zDqW1lbnQgTMOpZ2Vy?= <clement.leger@linux.dev>, 
	Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Simon Horman <horms@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	linux-renesas-soc@vger.kernel.org, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, Prabhakar <prabhakar.csengg+renesas@gmail.com>, 
	Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Willem,

On Thu, Dec 10, 2026 at 2:09=E2=80=AFAM Willem de Bruijn <willemb@google.co=
m> wrote:
>
> Prabhakar wrote:
> > From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> >
> > Hi all,
> >
> > The RZ/T2H and RZ/N2H SoCs integrate an Ethernet switch derived from th=
e
> > RZ/N1 A5PSW, but with a different port topology, additional clock and
> > reset resources, and different tag control-data semantics.
> >
> > This series extends the existing A5PSW DSA driver to support the ETHSW
> > variant while preserving RZ/N1 behavior. It adds a distinct DSA tag
> > protocol for ETHSW, selects switch topology and tag protocol through
> > SoC match data, handles the ETHSW clock and reset resources, and applie=
s
> > a management-port frame-length workaround for an ETHSW hardware issue.
> > The binding and Kconfig entries are updated to describe and enable the
> > new variants.
> >
> > v5->v6:
> > - Dropped the fixes patches which were part of v5 as they were posted
> >   separately (and now are merged)
> > - Patch #2 is newely added to fix module alias.
> > - In patch #3
> >   - Squashed the kconfig changes into this patch
> >   - Updated commit message to reflect the Kconfig changes
> > - In patch #4
> >   - Updated the comment to clarify the SWCTRL port speed selection
> >     mechanism
> > -In patch #6
> >   - Added reviewed-by tag
> > - In patch #11
> >   - Squashed patch #15 and #16 from v5 to limit the number of patches
> >   - Updated the commit message
> >   - Added reviewed-by tag
> > - In patch #13
> >   - Squashed patches #18, #19 and #20 from v5 to limit the number
> >     of patches
> >   - Updated the commit message
> >   - Dropped reviewed-by tag as patches were squashed and patch #20 wasn=
't
> >     reviewed
> > - In patch #14
> >   - Added comment about TX_ENA being kept set on RZ/T2H
> >     of patches
> >   - In a5psw_setup, explicitly set TX_ENA while disabling RX_ENA
> > - In patch #15
> >   - Squashed patches #21 and #24 to limit the number of patches in
> >     the series
> >   - Updated commit message
> >
> > v4->v5: https://lore.kernel.org/all/20261120002549.1908299-1-prabhakar.=
mahadev-lad.rj@bp.renesas.com/
> > - Rebased on next so DSA_TAG_PROTO_RZT2H_ETHSW_VALUE is updated
> > - patch #4. #8, #9, #10, #11, #18, #19, #20, #21 and #22 are new
> > - Added RB tag from Rob for patch #5
> > - Updated patch #6
> >   - Replaced the patternProperties expression
> >   - Added maximum constraint for reg values
> >   - Updated commit subject and description
> > - Updated patch #7
> >   - Rebased the patch due to previous changes in the binding
> >   - Replaced the patternProperties expression for ethernet-ports
> >   - Set the maximum constraint for reg values on ethernet-ports
> >   - Restored the RB tag from Rob
> > - Updated rzt2h_of_data to match the RZ/T2H hardware configuration
> >
> > v3->v4: https://lore.kernel.org/all/20261104182105.1102555-1-prabhakar.=
mahadev-lad.rj@bp.renesas.com/
> > - Added new patch to DT binding to restrict to use only ethernet ports
> > - Added restriction to validate the reg property in ethernet ports
> > - Restricted the reg property for ethernet-ports to maximum 3 for RZ/T2=
H
> > - Added RB tag from Rob for the DT binding changes
> > - Added return value check for of_device_get_match_data()
> >
> > v2->v3: https://lore.kernel.org/all/20261014131906.990077-1-prabhakar.m=
ahadev-lad.rj@bp.renesas.com/
> > - Added new patch to restrict ports beyond port@4
> > - Added a restriction to disallow port@4 on T2H SoC
> > - Updated commit message for patch #5
> > - Fixed typo in commit message: swicth -> switch
> > - Marked of_data as const pointer to avoid build warning
> >
> > v1->v2: https://lore.kernel.org/all/20261001154326.754314-1-prabhakar.m=
ahadev-lad.rj@bp.renesas.com/
> > - Added RB tag
> > - Fixed review comments from Vladimir.
> > - Added info about the IP issue and the workaround
> >
> > v1: https://lore.kernel.org/all/20251121113553.2955854-1-prabhakar.maha=
dev-lad.rj@bp.renesas.com/
> >
> > Cheers,
> > Prabhakar
>
> This fails to apply cleanly against current net-next in
> include/net/dsa.h:63.
>
> Please rebase onto latest net-next
> and repost as v7 (preserving the existing Reviewed-by tags and including
> testing details per the netdev-bot+sinfo query).
>
I checked against the current public net-next tip (9bdf19a2c247,
"Merge branch 'seg6-add-end-x-psp-flavor-support-and-selftests'"), and
the v6 series currently applies cleanly there without conflicts in
include/net/dsa.h.

Please let me know if I'm missing something.

Cheers,
Prabhakar
