Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798584925;
	b=Xm5jUBHs5NIpP5KdHqrO64SLpFo/a1QshYj9ubUzIBVgefjetCO8kAvPpA2Nc7QW6DJW
	 0/jd7Pmhtu0sRxSMKv6D3H+bJY2jslQiogrdjG5ZIc/MX67Qiwk6sYIoblgitC4Qk93ZG
	 xzItclXabf2BL9uyARPvgVgP/v2VO68b2xzOzJoSQKSb1KnZavvswUSn13uDWo9d47hJ/
	 RB0W2X1H/bbbWSXZz4CsaVVaU8OfQU/+8MjCi+evU8/yBxZ6sZPnJPeeuSSr5Y6yCRQ3s
	 8x678Fia6r3RCBddBaN8qSPSujHua+2OskMuZmj8F6lVaCPMFKSrInEcRL8AZ8+DfMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=iUJn8Km/o17z4c1Vc6k34TtCa8qwEL9esnbZGkg+iHY=;
	b=p7FqHSh+MXV2m+Qt9jQqM3uhvjwAKyTHsaAWGrZdw6yFBVeKuhhyXhNLXk7B1U51KCD/
	 Hi6Q2S/h3JamCepncqFHW+EdT83UoK+vTk6p/C0YibgkThLK6AGvtdxmGoGjTSWnRqsoZ
	 wNsU/vWM3gGpIYEKnhkTlF3Q9049tPjKfILGogwpw30gmS6cSRj49Re+Yv4Bo8OznLa4U
	 s6CCrQsvGQswxTO6B5TeAfx7/QIm35F7HH7nXACRg+BECHK6m1l16x5nGDngQMwXFEmgr
	 9feqm3B9G/PWgngin6adqVuhzHgEul+DY48WJlGjja76PpGHQiX4+N+khlZf/bpbYwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCEpSRyk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2438606A335
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 22:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2438606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCEpSRyk
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6da6da36764so4032808a12.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 14:55:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798584923; cv=none;
        d=google.com; s=arc-20260327;
        b=Md/JQAdd8a6nopXGI6h/M34s0772T+4jgDowpQsUlwVPABOxi6mEzL0PjJgBVD5NW3
         sBTgJB7FWKOX3XJnPVHpbsVOqbM5qsdn0XOZpZUp+5HKJDWRuDlRxW6DBszdxNrRryVU
         QMqhD+XiwkVY4dcV7lbXJDaibWN4D01yhwZS4ZOZ89BcHqr4KP/vWGcRqqglFCUAVt9O
         yqbbf5bQ9SwAT0wlV/vEZMP6WIgxNfjTzhSBL6DJ7NhXxc7SHqSongK7FwUtiPCVSMQD
         +3RE7t7gxf0k1zfLwfdXJavpcf/LWQq0K3yNza2Xo51mIL0YUWRN37FOA2L0x8VMBL0G
         KxcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=iUJn8Km/o17z4c1Vc6k34TtCa8qwEL9esnbZGkg+iHY=;
        fh=axwBAcSX+95O+d/M/wJT6TOO4CzTFooh+D75HzjyS+8=;
        b=VK1+nzjnNH+RLgSWDhnACoYLDzAnmayCoArO3E2I+epdn8WUM7sfnKBTYae9zn0ZQI
         l9oOVjtOnEKygJQrn3ee6hRXQyf6JppvonNDnI3EMhM9hNt066E7xECAmUbflNgHgERU
         ajSSAil5yl0qrDaanpyG2MjnhOrVPHcpq+pZeQkXHLrAs7PqLwZcP+st251LQh+w41qc
         yMGln1XIxJyZiJ1WS2/8pIVHTOI+cAv9/g14A0V0eCJQIpAzV8OAd9poB1POV/DwxIxp
         7JqkzHKLiAnDtocTctsN3moAoIF84hr1JtnZxy+eGDdb3b1vYP+NsDIWP/9ELWbQeCwO
         1jEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584923; x=1799189723; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iUJn8Km/o17z4c1Vc6k34TtCa8qwEL9esnbZGkg+iHY=;
        b=HCEpSRykyJCSY4Xue3JX4YbAtjlizqBp0VSeQN79DpOFg9laXeh683ATc2qk2Tsr57
         eZKhysS/Uacm7TigMsO5wyNqnDJRXfDCkPSMGwb/AAaXoz3De4NZFR1dNtZ2Ya4tbO6F
         p4iPEbeafDdDiY5IUZzENLhrhAk2dxe/QZ2X61JYt95dOIiE6VgWAwK1ZRUFyCbg4Jp9
         0j++bxP0psmtSZCPwEYq2YjifQzpiwIBNmNtG1TCR88vh+u1Ek6WiuROfGw0vaimRAar
         7FP1Ed9GmYNaMDUq3n08qlQqpMLRp2NZmHUrWiGXYEhxYSykOo+8KEjgH6kofPHX98Mh
         ExOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584923; x=1799189723;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iUJn8Km/o17z4c1Vc6k34TtCa8qwEL9esnbZGkg+iHY=;
        b=OR1gr85OxQR392AkwWZRSYToLBbJI7HoyS7SObX0T4v9YOd4ZsPg3oUsFFoSSlnBpX
         WKiZudO8BMZvDBmOFRnFCaxM77l/WNXiVJSd+bUZB57g7eBkY9/lQhfkdUAASv7q928h
         mZHd6hjc351hqOjEwHK8JkRK1cuzc/HFyQF7fWHjAuffEmPUB5PVIUtbjh1bmlEHWvzn
         q0Svy556MesExlrEBUHkXulzgc0ATAYLXANbVN7Gwjrc7+oeDWq3k4JYHyEgGLxc+mj6
         vySjP+djNslMVvcTXpOAKqG2lJ9VDClF7ktsyJH/YWzmgufgewaOKN98Q9xMJh9RbIqI
         rMKA==
X-Forwarded-Encrypted: i=1; AL+hErFxjqWchOPFoZBANKQD9dL7ByKEnnkihq+sW+PmCChaMTn2UnncmJ59y50wPVlDjpASU7jDt0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIcvb6kO6ISlRjMDrNQMQoSwU9+z3lUkEMv3uhQuyuO/W+p1CC
	713n3BIE70YtxBp5w9+zdu1dlVetsSQcyYhXQpO2t6J33ZSPXF0B6kBrWgmKwrHCur8oZY+Xb8Z
	P5xmGkU6Lq3jPKZqBh+oKvcpqUiPpzjw=
X-Gm-Gg: AZFdTZfKPisrR/ESNJAurNVcMTmSQniCHMGV9VoGlGPUcprHoBRI+Ed4bdUL5Ea25/W
	rruYLG7UMVnwczaek6DdWx0Er/chwhvSKmPXHdOAtXAyjFofXZ+mbVxl3KzQfEQl5af9gX4Of7X
	VNKdh3tpn+jwGOx7Uwzo+/F7nxMGn//vl7TXeoP8n46oPZ3gyEMnTlLTRxqyFq5ObzG68oP+fpK
	gANZ0LFnuN67TabpY/CeKCz+FExyRApypjzCHHvqV3mH2r6a3ekWSahxTvjhKpL91ElBRo2GFL4
	ZlWQL2LV9//n4oBHfFYsLDduSvtbUn/Iq9i9jrPID395qqm37Mtf7tSE4t2hjufSgUr1fK2usfV
	HwEBOYDYK53/qG22Pk4GbeZT/8NZFjCUtjp2jWwkgVvb2NDzI+gzdC2vUfJ0nRGbt+5bBA7wl9a
	9ffdMhC5DIccHrhms=
X-Received: by 2002:a05:6402:2113:b0:6d4:f050:51f5 with SMTP id
 4fb4d7f45d1cf-6d4f05f97a6mr10642900a12.33.1798584922794; Tue, 29 Dec 2026
 14:55:22 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com> <e84831c7-96a4-4410-956b-27012342bd7f@yahoo.com>
In-Reply-To: <e84831c7-96a4-4410-956b-27012342bd7f@yahoo.com>
From: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Date: Tue, 29 Dec 2026 19:55:09 -0300
X-Gm-Features: Aa3M54o7UBLr99__2Q840vOPBzcTMFgW8WFia41LaOsyLAPYQ8NiWj0A0sIdN88
Message-ID: <CAJq09z59_KSDGJ3eHGWvSMq9qBY33eSiJ72mbhJDcJYgdoJ=RA@mail.gmail.com>
Subject: Re: [PATCH net-next v25 02/15] net: dsa: realtek: rtl8365mb: add chip
 family infrastructure
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org, 
	davem@davemloft.net, edumazet@google.com, pabeni@redhat.com, 
	linux@armlinux.org.uk, maxime.chevallier@bootlin.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, alvin.sipraga@analog.com, gusfmora@gmail.com, 
	kuncy7@gmail.com, fabianotassotti@gmail.com, gabonpivovich@gmail.com, 
	contact@c127.dev, o.rempel@pengutronix.de
Content-Type: text/plain; charset="UTF-8"

> instance. rtl8365mb_get_family_info() and rtl8365mb_is_d() are declared
> in a new rtl8365mb.h so that the VLAN code can use them too.

It is not specific to the VLAN code; L2, table, and QoS use it later in
the series as well.

> diff --git a/drivers/net/dsa/realtek/rtl8365mb.h b/drivers/net/dsa/realtek/rtl8365mb.h
> new file mode 100644
> index 0000000..7b0c710
> --- /dev/null
> +++ b/drivers/net/dsa/realtek/rtl8365mb.h
> @@ -0,0 +1,28 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +#ifndef _RTL8365MB_H
> +#define _RTL8365MB_H

Use _REALTEK_RTL8365MB_H to match the other rtl8365mb_*.h headers.

> +
> +#include "realtek.h"
> +
> +enum rtl8365mb_family {
> +       RTL8365MB_FAMILY_C,
> +       RTL8365MB_FAMILY_D,
> +};
> +
> +struct rtl8365mb_jam_tbl_entry;
> +
> +struct rtl8365mb_family_info {
> +       enum rtl8365mb_family family;
> +       const struct rtl8365mb_jam_tbl_entry *jam_table;
> +       size_t jam_size;
> +};

Patch 13 adds the kernel-doc for this struct. Please introduce the
kernel-doc here with the initial fields and extend it as new members
are added across the series.

You can also drop the kdoc header signature as suggested by Jakub:
https://lore.kernel.org/all/20260527173610.5cd14e85@kernel.org/

> +
> +const struct rtl8365mb_family_info *
> +rtl8365mb_get_family_info(struct realtek_priv *priv);

Since this only reads static metadata, priv can be const struct realtek_priv *.

> +
> +static inline bool rtl8365mb_is_d(struct realtek_priv *priv)
> +{
> +       return rtl8365mb_get_family_info(priv)->family == RTL8365MB_FAMILY_D;
> +}

Please replace this with rtl8365mb_get_family(const struct realtek_priv *priv)
(introduced when first used in patch 5). Per-family boolean helpers do not
scale well when adding other families and encourage !is_d() checks that
implicitly assume family C, whereas returning the enum allows explicit
checks and compiler-checked switch statements.

[...]

> @@ -3059,30 +3064,22 @@ static int rtl8365mb_change_tag_protocol(struct dsa_switch *ds,
>  static int rtl8365mb_switch_init(struct realtek_priv *priv)
>  {
>         struct rtl8365mb *mb = priv->chip_data;
> -       const struct rtl8365mb_chip_info *ci;
> +       const struct rtl8365mb_family_info *fi;
>         int ret;
>         int i;
>
> -       ci = mb->chip_info;
> +       fi = mb->chip_info->family_info;

Use rtl8365mb_get_family_info(priv) here (and drop mb). That also
gives the helper a caller in the patch that introduces it.

Best regards,

Luiz
