Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868558;
	b=dXnwGErNzkfvnnZvDlmAbjszlKz1ww4geSlF/1ebR0FeUliYmSfwZ9L9YCE6jZxV+gkn
	 fEeyzcxi/23+dXKJ0Qd3cnMeHuwlgTfGmwEchTacRBPh5Sdc4vEI+T76btPU7/4wiM01d
	 Aal4j0Bbo9l4jFGG4E0PJax5yBJwgWfBtJWHsOCfs/v/EVSYSftcs7BccSGK8Q1utCT8X
	 T/frq6/6jw9QKXieFXI4pbc+qewcbT1Y1xMZvXmL3Tdn+0t0QpeTU8mRLbKe5qpDqiZ17
	 3gPlU7eAq6pTUOshLUoFjYFNrfIOBmtIxJgmvZ3BnmOXY6llI9JLf24n0BC7ss8uS7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=BGF4ANtRd79Vu/xKrZN0kUAmjYqqccLFuTmh9JFsXkM=;
	b=qyRm8HPcm2j4XyG341pykmV/th7SJe7SeRishZ1tHTKt6L8FjB/bmMszBWi3iQ4ziOxC
	 BYjO0trZ9RHEQkZgsdN5dc6fonT0fJLEj3WF2LJ/T6Ks4RlD3CYH9Q+ll8as3EQlQEjjY
	 HxcYFSI54TFWi3zlyUcRDBgiwZ+Q55kQULftnQjIzNwpUvkDWz6vPPFjV+QZlWS/N8W61
	 YHE6xS/2tC2Qwx5SODn+CT5bfGm55qNoouZNHkA87ghcmGLek7xgIN7O0n+CKVMMCEjWn
	 DKCNutMFF76d7rEEbTtzIXfr2bWe0J1YohysuyYdvGxZIWyEqScGv4NaxOVXz6VrcLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W2VcSGSh;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B968606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B968606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W2VcSGSh
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923d292bcb1so8861086d6.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 18:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796868557; x=1797473357; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BGF4ANtRd79Vu/xKrZN0kUAmjYqqccLFuTmh9JFsXkM=;
        b=W2VcSGShf25zD+oHrFUhQYb9kSvyK0bb1GBj2CC2D9q5re5fc9noE2i1oOEwIJoSm7
         FTf+7m8NAThPLiy7lU5ROu4nktv0CNyzzRQRJuNcKSNVJOhHBjfX9sgzKTkVy/KBY56Q
         5kErL1dz3Smsc9XCXqoCPLjG2/zpe4bJj3PMyskiNoua1R7SANJkOyso9pMGdUUOCmNm
         73xeC7CGnx2Bx76DYZUKeVf+3JwHFMVWPlxECHkX2WodnLcwQoTWBItObYVsLki+Fi2E
         NvWVt2yTAfMzPvRrBU0GwqFkwcdVxMkBywYAto7rqAstcbypYzxu9XYcCjJ2aias2mCe
         Uujw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796868557; x=1797473357;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BGF4ANtRd79Vu/xKrZN0kUAmjYqqccLFuTmh9JFsXkM=;
        b=g4xZOVSM2Z9trqEKeryR4mk62LaN7ORpF5rXkAHWjhfQXZpfdQumTf2HkYny2elR/3
         2YHcflH6zkQRfRZo/gysV7Ap0ZmeUMDTg79mHOF0CkDqWQ/J0S6h3EfyTcsVhe3GB17F
         CHgRxFPyFWsh5V8JgOOL7dSUkhfzelstK59cj4fnm52gRKMlFDFZgotGzI0zl78VOrSW
         lyZVNMmZVvqXZPIpb7xd/+OhXNDXx+hVg8j9XjA1W0JEh4u79TpvZfNoWzvj5zTdWQ8I
         5j33SmCDZdPNoA4myiXA+7clztRu0lQQRkek68e1wM6rb8BfyXfbVR6TgGhHVePxVw3/
         F6Ig==
X-Forwarded-Encrypted: i=1; AL+hErH8WPMQmudwUd8VcDsoksrX+gk/njprq2hYYO8h2h/ZrsAyhD5CIq8j3gJYqVspgsVcmVNsyE0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFN8yLofVkaPLS0KMR9Ct2I64VU4Yg3Y8rRcav8/JKzGRD5j8HX
	XfLVFdT5jPX1AELZPouYem4gVDU21/ZFWDfdK0hE0YVhYm0khstRRBk7rePvvLpvkWd+E0BjgX4
	MeFo98NhIKg==
X-Received: from qvbgm15.prod.google.com ([2002:a05:6214:268f:b0:91f:312d:d5c6])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:1bca:b0:923:c21b:d3c8
 with SMTP id 6a1803df08f44-923d270b36emr22520626d6.12.1796868556959; Wed, 09
 Dec 2026 18:09:16 -0800 (PST)
Date: Wed, 09 Dec 2026 21:09:16 -0500
In-Reply-To: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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
Message-ID: <willemb.17b39b0157e48@google.com>
Subject: Re: [PATCH net-next v6 00/15] Add ETHSW support for Renesas RZ/T2H
 and RZ/N2H SoCs
From: Willem de Bruijn <willemb@google.com>
To: Prabhakar <prabhakar.csengg@gmail.com>, 
	"=?UTF-8?B?Q2zDqW1lbnQgTMOpZ2Vy?=" <clement.leger@linux.dev>, Andrew Lunn <andrew@lunn.ch>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Geert Uytterhoeven <geert+renesas@glider.be>, 
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, Prabhakar <prabhakar.csengg+renesas@gmail.com>, 
	Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="utf-8"

Prabhakar wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> 
> Hi all,
> 
> The RZ/T2H and RZ/N2H SoCs integrate an Ethernet switch derived from the
> RZ/N1 A5PSW, but with a different port topology, additional clock and
> reset resources, and different tag control-data semantics.
> 
> This series extends the existing A5PSW DSA driver to support the ETHSW
> variant while preserving RZ/N1 behavior. It adds a distinct DSA tag
> protocol for ETHSW, selects switch topology and tag protocol through
> SoC match data, handles the ETHSW clock and reset resources, and applies
> a management-port frame-length workaround for an ETHSW hardware issue.
> The binding and Kconfig entries are updated to describe and enable the
> new variants.
> 
> v5->v6:
> - Dropped the fixes patches which were part of v5 as they were posted
>   separately (and now are merged)
> - Patch #2 is newely added to fix module alias.
> - In patch #3
>   - Squashed the kconfig changes into this patch
>   - Updated commit message to reflect the Kconfig changes
> - In patch #4
>   - Updated the comment to clarify the SWCTRL port speed selection
>     mechanism
> -In patch #6
>   - Added reviewed-by tag
> - In patch #11
>   - Squashed patch #15 and #16 from v5 to limit the number of patches
>   - Updated the commit message
>   - Added reviewed-by tag
> - In patch #13
>   - Squashed patches #18, #19 and #20 from v5 to limit the number
>     of patches
>   - Updated the commit message
>   - Dropped reviewed-by tag as patches were squashed and patch #20 wasn't
>     reviewed
> - In patch #14
>   - Added comment about TX_ENA being kept set on RZ/T2H
>     of patches
>   - In a5psw_setup, explicitly set TX_ENA while disabling RX_ENA
> - In patch #15
>   - Squashed patches #21 and #24 to limit the number of patches in
>     the series
>   - Updated commit message
> 
> v4->v5: https://lore.kernel.org/all/20261120002549.1908299-1-prabhakar.mahadev-lad.rj@bp.renesas.com/
> - Rebased on next so DSA_TAG_PROTO_RZT2H_ETHSW_VALUE is updated
> - patch #4. #8, #9, #10, #11, #18, #19, #20, #21 and #22 are new
> - Added RB tag from Rob for patch #5
> - Updated patch #6
>   - Replaced the patternProperties expression
>   - Added maximum constraint for reg values
>   - Updated commit subject and description
> - Updated patch #7
>   - Rebased the patch due to previous changes in the binding
>   - Replaced the patternProperties expression for ethernet-ports
>   - Set the maximum constraint for reg values on ethernet-ports
>   - Restored the RB tag from Rob
> - Updated rzt2h_of_data to match the RZ/T2H hardware configuration
> 
> v3->v4: https://lore.kernel.org/all/20261104182105.1102555-1-prabhakar.mahadev-lad.rj@bp.renesas.com/
> - Added new patch to DT binding to restrict to use only ethernet ports
> - Added restriction to validate the reg property in ethernet ports
> - Restricted the reg property for ethernet-ports to maximum 3 for RZ/T2H
> - Added RB tag from Rob for the DT binding changes
> - Added return value check for of_device_get_match_data()
> 
> v2->v3: https://lore.kernel.org/all/20261014131906.990077-1-prabhakar.mahadev-lad.rj@bp.renesas.com/
> - Added new patch to restrict ports beyond port@4
> - Added a restriction to disallow port@4 on T2H SoC
> - Updated commit message for patch #5
> - Fixed typo in commit message: swicth -> switch
> - Marked of_data as const pointer to avoid build warning
> 
> v1->v2: https://lore.kernel.org/all/20261001154326.754314-1-prabhakar.mahadev-lad.rj@bp.renesas.com/
> - Added RB tag
> - Fixed review comments from Vladimir.
> - Added info about the IP issue and the workaround
> 
> v1: https://lore.kernel.org/all/20251121113553.2955854-1-prabhakar.mahadev-lad.rj@bp.renesas.com/
> 
> Cheers,
> Prabhakar

This fails to apply cleanly against current net-next in
include/net/dsa.h:63.

Please rebase onto latest net-next
and repost as v7 (preserving the existing Reviewed-by tags and including
testing details per the netdev-bot+sinfo query).

pw-bot: cr

