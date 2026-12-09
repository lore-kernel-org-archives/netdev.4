Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796849269;
	b=StevoWP97vJKdweh8DGzgM+qG6xsiVwynEoL9QZxejZsEENQSJjaUob1m38AkvX/zyVe
	 PK0iFodb5c2QNMGuCkkp8OoJVfga83awU0aTUhZfTuEWZTENQhg0QOJMc7q8Fv8FIjq6y
	 EOTKq1AFe6eejGgaelxiSbmR/iUlYZ0cwOD7zRARJMsFBsSKClNpi61xwzmAf+U5t9bLn
	 PKi7cx7WPJZFi2ZP0U3UqDB36AioXKEZSpyt1capKkwsepaiQ0nysLy8VHAuWtfTZf833
	 RPfWjPBcmtVbKwSSXabwlPx8/3oh/3sV3GMSKOkVG2dHxD4KBBVVBAePeBY+it2ZmcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PUCIPmGA7MCTiTf2HFI1/5zOlvF61rFQulwWd4siDjg=;
	b=IWYHSHIYq5zqG0gHMJ9p94yrKFutv5SBtO0yPPldRN5E+pYYA106kFnKmXI0pqxi441k
	 eGF8mQAiMVuFJyyBs3AH0vbyce8stMVutpXdFSBY7U4WV0Da8g24cgeSCt2RHErkByxvd
	 QCdefhZ9BkrRslMef+VJG+0E6UJwao/C0YXJr1dg3BShb/HVu7nMXAHSgB57aGxJahl0L
	 E6tzCSjJaISc+neGhcOk6HDDxP3XKr8hxH0ZaM4letZjPrLAZM/CF/F+lDpUG1ncePkGL
	 KK5q5u/OQ06OoINZ+VQ//1+kXlhFJyV4PZ7/DVyTrd43vwE2UDzHySwC8ycKS5LiytA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scH3KbOr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D84606A323
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 20:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7D84606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scH3KbOr
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c524ceb14ddso16283866b.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 12:47:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796849267; cv=none;
        d=google.com; s=arc-20260327;
        b=BIUvHst6miCCuKJEntvlrywaL/wB80pZWWff5QvXwwiPnHxT9SARpFT4RGeMLsdaC2
         /RIBorjgIMTdhGveat6IA9fIriRmOa74ksuPJ2ZfRNuqRHXO2g01oxP3FNqzDllgJIy9
         Vh9znMKw2sTA3AVXZHM0z1ieIkhwoMPC6g2dqaIfPF/sosMn10HQYwGHOpCXb6OSTRQ6
         YX1K3QO8YMAtiDhWQ0FmqwtT84QxnySgRj3VjY5s8lb5o/B7RHRDM+4d6rQ64mID7sJV
         LgHANErM9eEpEGWh2/BzwZXpFNTiWQfTs6ZoCT2LsZBv06Q8WMk9PTFBlPUzUA0TMdGn
         vCPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PUCIPmGA7MCTiTf2HFI1/5zOlvF61rFQulwWd4siDjg=;
        fh=xrJNErCARvov7m4qBn0mgLvYOygVDxAE2tHEwqjMiZw=;
        b=Ojz5JiHoriqVlFb9n3Z7uwOEUXHUyANSELtJIRGaaILrgHJkSBIkPaWWdD4LDYARWm
         xF1kAjJEGhs4xZiuGV9s5uhnKOwYe45LPO7LGER+gjAZo8LfXSzKViQ0gatbVy9PddQh
         V6BqJWU5fLrasLpO2sjjezSh5f1vBYT2Z5ktXmY3i57AjODLs8JTwsSAS1NPwRcvl85C
         9gh621e4x7dF14hRxlCYXIGon2yS1w8pBFFQCHXONBNrwcOC5KN4Yvxsiqt3AWGbIa3K
         tz2/ao7yPNRrGspK3caIagicwlHO9QH8h6AFIBkegcwqpgnPlZqOxBjFR8szkFenO5A2
         8Uuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849267; x=1797454067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PUCIPmGA7MCTiTf2HFI1/5zOlvF61rFQulwWd4siDjg=;
        b=scH3KbOrRb6a6pi7U75FLRTl+POvAfXoE6ioIBMmNPYomJqZcL3aTan1j65HnnuODR
         eNIuHivUF5JetFVjGyFBUxsn9hOLZoFi7ifiPuHAlvVwkODvZLrltoLI2dnHG+fFhLBz
         zHuAub6lZOXZh57veGUQ/pvcwiAylQLvkvs69ttU/g6xJUpid5Nav41VhVJQDoq6H9GN
         M04wmqQb0HLZSgJTceQN8cn8ujVBBAhyAqmer89950h3bjBOSzuKDH4ZTxy6y3KB3TFZ
         Q3Zk9Ed1vLz1zNdrtQvaAG8qLRaA/nZ7kr80Ej9MeKf9md+23ht+f0rMkhh9ylcRvmfH
         h0Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849267; x=1797454067;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PUCIPmGA7MCTiTf2HFI1/5zOlvF61rFQulwWd4siDjg=;
        b=k0nPgGdBu/5R/X0QsvWKZPb9yNyu9CR8DDb3v9SP1SwsAA7nvg6c3jLvg/TbhiVFUA
         0TwImjMdpK6/BgM81jo/XLIQlGAxCN36EyGHr204T1BInzrF4frZkUGEu6Mqizgw6wUM
         a1eTWnoIO01GRyqEuvJqzaU1UhbMP4eTop71LI7ZAI0gK2fkSQTZr1RuNglFa37Ptwxn
         yjtS955sHCPYArTXJjd299EDHynH7CjPbGI4XQnfsQfnogQgFXl99UMDVfLZFaQrFT1B
         8NpgHuVeug15ckiJ4JbdWQv6DIzfdHITvVklv9ILnumXDXMA1digGk9a30MHJQnMIIUQ
         G2cw==
X-Forwarded-Encrypted: i=1; AL+hErFnZQd4bo9lkT7q0p+gK5+zNx9AWqPYUcEfvljLqEDHQDWhGEiEtyXKr/oE+sEUf42K/L4h8Qw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UFBycfaS/FgyBtSQpsiydo2Iu1Xz9Psk7MuZLojnXV7V3Arlv
	mUJ+3AkqCwYzaGcknqd/1XED8tcgEMfN+UWq/v0lSWo3BJ2DWOU2ck5C7gnQe/pKAXtl/iDZa9k
	I9v7b4mQdHexdUe0nyACqc5L66qsU9b/oenjn
X-Gm-Gg: AZFdTZfT9Xj9nERCTomcvUZiTqjfCEVGQNAm5oE5OWggno+1ap6BZf6DTzSHbNj17fC
	HpRQRNa+oBnDaUFV/6umP5xaoiXSWT0GA8IK6G0UlYBrWTDjCvosu4Fg8J4HJBGgInaPN4qjonh
	5/Vo1XRnRfTmcOrE+bsiAmkE19tVI4za/IcHbqSB3OuWQeRHFy7MJdm0AFcwNCaCC/9YK4Jknot
	92BgCF+UQf80n9fF3eZnipLLeU+yCbH5FF84B6SfQZTn2ugdGuEyxjoVYhzWt1/4+1CXTfC7byG
	n22IlLI6nXwRwatmoM9ViYowbclBB3l/2Q9QFLQAANGPQU79OwsHuD7zeG1+UfuPlfAaPGAO+09
	T9e+yvK2UjW6cUmlX1hPozrlHmm63if6tttENe7567GpHzj9D2L46fcIQmGtYHn2TmfjT3Egkgu
	DsRR+yssdUhbvHSG6A
X-Received: by 2002:a17:906:f856:b0:c55:71e9:cd85 with SMTP id
 a640c23a62f3a-c5596c632f4mr270280366b.1.1796849266854; Wed, 09 Dec 2026
 12:47:46 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260901-ti-davinci-emac-v3-1-db41e32f3f6d@gmail.com> <178967460728.3473947.18194028941421372719.robh@kernel.org>
In-Reply-To: <178967460728.3473947.18194028941421372719.robh@kernel.org>
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:17:30 +0530
X-Gm-Features: Aa3M54rjfUvSHbTOevDJa1c9Ve7DFi8xiG9gtQLNMN90xh3od2QBte5ij6oaKAY
Message-ID: <CAOWyW_49Sp3=BAr1o4-4b_RckPqvzs5w49ULsoRRFXduSzMucw@mail.gmail.com>
Subject: Re: [PATCH v3] dt-bindings: net: ti,davinci-emac: Convert to DT schema
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: simona.toaca@nxp.com, devicetree@vger.kernel.org, daniel.baluta@gmail.com, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Tony Lindgren <tony@atomide.com>, linux-kernel@vger.kernel.org, m-chawdhry@ti.com, 
	Eric Dumazet <edumazet@google.com>, netdev@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, goledhruva@gmail.com, Paolo Abeni <pabeni@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,
Gentle ping on this patch, it has received Reviewed-by from Rob, please let=
 me
know if this is good to merge or do i need to resend rebasing onto the late=
st
tree.

On Fri, Sep 18, 2026 at 1:20=E2=80=AFAM Rob Herring (Arm) <robh@kernel.org>=
 wrote:
>
>
> On Tue, 01 Sep 2026 05:45:50 +0530, Bhargav Joshi wrote:
> > Convert Texas Instruments DaVinci EMAC binding from text to DT schema.
> >
> > Changes from the original binding:
> > - Add clocks, clock-names, syscon, power-domains, and ti,hwmods
> >   properties that are used in existing DTS files but were undocumented.
> > - Disallow syscon and clock-names for ti,davinci-dm6467-emac since they
> >   are not applicable to that SoC.
> > - Allow 1-2 reg entries for DM816.
> > - Make clocks a required property as driver probe fails without it.
> > - Mark ti,hwmods as deprecated.
> >
> > Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
> > ---
> > Changes in v3:
> > - Rebase to latest mainline rc.
> > - Allow 2 regs for DM816x only.
> > - Link to v2: https://lore.kernel.org/r/20260818-ti-davinci-emac-v2-1-8=
05736d99e65@gmail.com
> >
> > Changes in v2:
> > - Remove original text binding that was left in v1
> > - Link to v1: https://lore.kernel.org/r/20260817-ti-davinci-emac-v1-1-0=
22678d966e9@gmail.com
> > ---
> >  .../devicetree/bindings/net/davinci_emac.txt       |  44 -------
> >  .../devicetree/bindings/net/ti,davinci-emac.yaml   | 127 +++++++++++++=
++++++++
> >  2 files changed, 127 insertions(+), 44 deletions(-)
> >
>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
>
